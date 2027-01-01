package dev.whalekit.swipekill;

import android.content.ComponentName;
import android.content.Intent;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XSharedPreferences;
import de.robv.android.xposed.XposedBridge;
import de.robv.android.xposed.XposedHelpers;
import java.lang.reflect.Method;
import java.util.Collections;
import java.util.Map;
import java.util.WeakHashMap;
import java.util.concurrent.atomic.AtomicBoolean;

/** Protect whitelisted processes before the OS task-removal cleanup runs. */
public final class ColorOS17Compat {
    private ColorOS17Compat() {}
    private static final AtomicBoolean reportedReadFailure = new AtomicBoolean();
    private static final ThreadLocal<Object> removingProtectedTask = new ThreadLocal<>();
    private static final ThreadLocal<ConfigFrame> activeConfig = new ThreadLocal<>();
    private static final Map<Object, Boolean> protectedRecents = Collections.synchronizedMap(new WeakHashMap<>());
    private static final class ConfigFrame {
        final XSharedPreferences prefs;
        ConfigFrame(XSharedPreferences prefs) { this.prefs = prefs; }
    }

    public static XSharedPreferences readConfig() {
        ConfigFrame frame = activeConfig.get();
        return frame != null ? frame.prefs : loadConfig();
    }

    private static XSharedPreferences loadConfig() {
        try {
            // A fresh XSharedPreferences constructor already loads its snapshot.
            XSharedPreferences prefs = new XSharedPreferences("dev.whalekit.swipekill", "swipekill");
            Map<String, ?> all = prefs.getAll();
            // An unreadable file is returned as an empty map by XSharedPreferences.
            if (!all.containsKey("config_ready") && !all.containsKey("apps") && !all.containsKey("procs")) {
                if (reportedReadFailure.compareAndSet(false, true)) {
                    XposedBridge.log("SwipeKill: configuration unavailable; skip module cleanup. Open module settings once.");
                }
                return null;
            }
            reportedReadFailure.set(false);
            return prefs;
        } catch (Throwable error) {
            if (reportedReadFailure.compareAndSet(false, true)) {
                XposedBridge.log("SwipeKill: configuration read failed: " + error.getClass().getSimpleName());
            }
            return null;
        }
    }

    private static String packageOf(Object task) {
        try {
            Object real = XposedHelpers.getObjectField(task, "realActivity");
            if (real instanceof ComponentName) return ((ComponentName) real).getPackageName();
        } catch (Throwable ignored) {}
        try {
            Object base = XposedHelpers.callMethod(task, "getBaseIntent");
            if (base instanceof Intent && ((Intent) base).getComponent() != null)
                return ((Intent) base).getComponent().getPackageName();
        } catch (Throwable ignored) {}
        return null;
    }

    private static boolean protectedTask(Object task) {
        if (task == null) return false;
        String pkg = packageOf(task);
        if (pkg == null) return false;
        XSharedPreferences prefs = readConfig();
        if (prefs == null) return false;
        if (prefs.getStringSet("apps", Collections.emptySet()).contains(pkg)) return true;
        // Native removal can kill the whole package. Let the existing per-process
        // cleanup handle this package instead, so its process exceptions survive.
        String text = prefs.getString("procs", "");
        for (String line : text.split("\\r?\\n")) {
            int split = line.indexOf(':');
            if (split > 0 && line.substring(0, split).trim().equals(pkg)
                    && !line.substring(split + 1).trim().isEmpty()) return true;
        }
        return false;
    }

    public static void install(ClassLoader loader) {
        try {
            Class<?> supervisor = XposedHelpers.findClass("com.android.server.wm.ActivityTaskSupervisor", loader);
            int hooks = 0;
            for (Method method : supervisor.getDeclaredMethods()) {
                String name = method.getName();
                Class<?>[] types = method.getParameterTypes();
                boolean taskFirst = types.length > 0 && types[0].getName().equals("com.android.server.wm.Task");
                boolean flags = taskFirst && types.length >= 3 && types[1] == boolean.class && types[2] == boolean.class;
                if ((name.equals("removeTask") || name.equals("cleanUpRemovedTask")) && flags) {
                    final boolean removal = name.equals("removeTask");
                    XposedBridge.hookMethod(method, new XC_MethodHook() {
                        @Override protected void beforeHookedMethod(MethodHookParam param) {
                            boolean fromRecents = Boolean.TRUE.equals(param.args[2]);
                            ConfigFrame previousConfig = activeConfig.get();
                            boolean ownsConfig = previousConfig == null && fromRecents;
                            param.setObjectExtra("swipe17.previousConfig", ownsConfig ? Boolean.TRUE : Boolean.FALSE);
                            if (ownsConfig) activeConfig.set(new ConfigFrame(loadConfig()));
                            if (removal) param.setObjectExtra("swipe17.previousTask", removingProtectedTask.get());
                            try {
                                boolean protect = fromRecents && protectedTask(param.args[0]);
                                if (protect) {
                                    protectedRecents.put(param.args[0], Boolean.TRUE);
                                    param.args[1] = false;
                                    clearDeferredKill(param.args[0]);
                                    if (removal) removingProtectedTask.set(param.args[0]);
                                } else if (removal) {
                                    protectedRecents.remove(param.args[0]);
                                    removingProtectedTask.remove();
                                }
                            } catch (Throwable error) {
                                if (removal) removingProtectedTask.remove();
                                XposedBridge.log("SwipeKill: whitelist guard failed: " + error.getClass().getSimpleName());
                            }
                        }
                        @Override protected void afterHookedMethod(MethodHookParam param) {
                            if (Boolean.TRUE.equals(param.getObjectExtra("swipe17.previousConfig"))) activeConfig.remove();
                            if (removal) {
                                Object previous = param.getObjectExtra("swipe17.previousTask");
                                if (previous == null) removingProtectedTask.remove();
                                else removingProtectedTask.set(previous);
                            }
                        }
                    });
                    hooks++;
                } else if (name.equals("killTaskProcessesIfPossible") && taskFirst && types.length == 1) {
                    XposedBridge.hookMethod(method, new XC_MethodHook() {
                        @Override protected void beforeHookedMethod(MethodHookParam param) {
                            try {
                                if (protectedRecents.containsKey(param.args[0]) && protectedTask(param.args[0])) {
                                    clearDeferredKill(param.args[0]);
                                    param.setResult(null);
                                }
                            } catch (Throwable error) {
                                XposedBridge.log("SwipeKill: deferred whitelist guard failed: " + error.getClass().getSimpleName());
                            }
                        }
                    });
                    hooks++;
                }
            }
            try {
                Class<?> athena = XposedHelpers.findClass("com.android.server.am.OplusAthenaAmManager", loader);
                for (Method method : athena.getDeclaredMethods()) {
                    if (method.getName().equals("handleRemoveTaskById") && method.getParameterTypes().length == 1
                            && method.getParameterTypes()[0] == int.class) {
                        XposedBridge.hookMethod(method, new XC_MethodHook() {
                            @Override protected void beforeHookedMethod(MethodHookParam param) {
                                Object task = removingProtectedTask.get();
                                if (task == null) return;
                                try {
                                    if (XposedHelpers.getIntField(task, "mTaskId") == ((Integer) param.args[0]).intValue())
                                        param.setResult(null);
                                } catch (Throwable ignored) {}
                            }
                        });
                        hooks++;
                    }
                }
            } catch (Throwable ignored) { /* Not an OPlus device. */ }
            XposedBridge.log("SwipeKill: Android17 whitelist guards=" + hooks);
        } catch (Throwable error) {
            XposedBridge.log("SwipeKill: native whitelist guard unavailable: " + error.getClass().getSimpleName());
        }
    }

    private static void clearDeferredKill(Object task) {
        try { XposedHelpers.setBooleanField(task, "mKillProcessesOnDestroyed", false); }
        catch (Throwable ignored) { /* Field only exists on newer frameworks. */ }
    }
}
