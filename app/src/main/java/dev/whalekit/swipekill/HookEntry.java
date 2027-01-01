package dev.whalekit.swipekill;

import android.app.ActivityManager;
import android.content.*;
import android.content.pm.ApplicationInfo;
import android.os.*;
import de.robv.android.xposed.*;
import de.robv.android.xposed.callbacks.XC_LoadPackage;
import java.lang.reflect.*;
import java.util.*;

public class HookEntry implements IXposedHookLoadPackage {
 private static boolean diagnostics(){try{XSharedPreferences p=new XSharedPreferences("dev.whalekit.swipekill","swipekill");p.reload();return p.getBoolean("diagnostics",false);}catch(Throwable ignored){return false;}}
 private static void diag(String message){if(diagnostics())XposedBridge.log("SwipeKill: "+message);}
 @Override public void handleLoadPackage(XC_LoadPackage.LoadPackageParam lp) {
  if (!"android".equals(lp.packageName)) return;
  try {
   Class<?> c=XposedHelpers.findClass("com.android.server.wm.ActivityTaskManagerService",lp.classLoader);
   for(Method m:c.getDeclaredMethods()) if(m.getName().equals("removeTask")&&m.getParameterTypes().length==1&&m.getParameterTypes()[0]==int.class){
    XposedBridge.hookMethod(m,new XC_MethodHook(){
     protected void beforeHookedMethod(MethodHookParam p){try{
      int taskId=(Integer)p.args[0];Object root=XposedHelpers.getObjectField(p.thisObject,"mRootWindowContainer");Object task=XposedHelpers.callMethod(root,"anyTaskForId",taskId,3);if(task==null)return;
      ComponentName real=(ComponentName)XposedHelpers.getObjectField(task,"realActivity");int uid=XposedHelpers.getIntField(task,"effectiveUid");if(real!=null){p.setObjectExtra("pkg",real.getPackageName());p.setObjectExtra("uid",uid);diag("removeTask pkg="+real.getPackageName());}
     }catch(Throwable ignored){}}
     protected void afterHookedMethod(MethodHookParam p){Object o=p.getObjectExtra("pkg");if(o instanceof String&&!Boolean.FALSE.equals(p.getResult())){Object u=p.getObjectExtra("uid");int uid=u instanceof Integer?(Integer)u:-1;String pkg=(String)o;new Handler(Looper.getMainLooper()).postDelayed(()->killProcesses(pkg,uid),500);}}
    });
   }
  }catch(Throwable ignored){}
 }
 private static void killProcesses(String pkg,int taskUid){
  try{
   Object at=XposedHelpers.callStaticMethod(XposedHelpers.findClass("android.app.ActivityThread",null),"currentActivityThread");Context sys=(Context)XposedHelpers.getObjectField(at,"mSystemContext");
   XSharedPreferences cfg=new XSharedPreferences("dev.whalekit.swipekill","swipekill");cfg.reload();if(!cfg.getFile().exists()||!cfg.getFile().canRead()){diag("config unreadable");return;}
   Set<String> allowed=cfg.getStringSet("apps",Collections.emptySet());if(allowed.contains(pkg))return;
   ApplicationInfo info=sys.getPackageManager().getApplicationInfo(pkg,0);if((info.flags&(ApplicationInfo.FLAG_SYSTEM|ApplicationInfo.FLAG_UPDATED_SYSTEM_APP))!=0)return;
   int uid=taskUid>=0?taskUid:info.uid;String whitelist=cfg.getString("procs","");ActivityManager am=(ActivityManager)sys.getSystemService(Context.ACTIVITY_SERVICE);List<ActivityManager.RunningAppProcessInfo> running=am.getRunningAppProcesses();if(running==null)return;
   Object iam=XposedHelpers.callStaticMethod(XposedHelpers.findClass("android.app.ActivityManager",null),"getService");
   for(ActivityManager.RunningAppProcessInfo pi:running){String name=pi.processName;if(pi.uid!=uid||name==null||!(name.equals(pkg)||name.startsWith(pkg+":"))||allowedProcess(whitelist,pkg,name))continue;try{XposedHelpers.callMethod(iam,"killApplicationProcess",name,pi.uid);}catch(Throwable ignored){}}
  }catch(Throwable ignored){}
 }
 private static boolean allowedProcess(String text,String pkg,String process){if(text==null)return false;for(String line:text.split("\\n")){String[] a=line.trim().split(":",2);if(a.length==2&&a[0].equals(pkg)&&(a[1].equals(process)||a[1].equals(process.substring(pkg.length()))))return true;}return false;}
}
