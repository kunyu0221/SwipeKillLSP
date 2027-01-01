import java.lang.reflect.*; import java.util.*; import de.robv.android.xposed.*; import com.android.server.wm.*;
public class SwipeRegression {
 static int count=0; static void ok(boolean b,String s){if(!b)throw new AssertionError(s);count++;System.out.println("PASS "+s);}
 public static void main(String[] args)throws Throwable {
 Class<?> c; try{c=Class.forName("dev.whalekit.swipekill.ColorOS17Compat");}catch(ClassNotFoundException e){throw new AssertionError("Missing guard: protected packages still enter native task process cleanup");}
 c.getMethod("install",ClassLoader.class).invoke(null,SwipeRegression.class.getClassLoader());
 ok(XposedBridge.hooks.size()==5,"Android17 and ColorOS Athena cleanup signatures registered");
 Method before=XC_MethodHook.class.getDeclaredMethod("beforeHookedMethod",XC_MethodHook.MethodHookParam.class); before.setAccessible(true); Method after=XC_MethodHook.class.getDeclaredMethod("afterHookedMethod",XC_MethodHook.MethodHookParam.class);after.setAccessible(true);
 XSharedPreferences.data.put("config_ready",true); XSharedPreferences.data.put("apps",new HashSet<>(Arrays.asList("test.protected"))); XSharedPreferences.data.put("procs","");
 for(Map.Entry<Method,XC_MethodHook> e:XposedBridge.hooks.entrySet()){
  Method m=e.getKey(); if(m.getDeclaringClass().getName().contains("OplusAthena"))continue; XC_MethodHook.MethodHookParam p=new XC_MethodHook.MethodHookParam(); p.thisObject=new ActivityTaskSupervisor(); p.args=new Object[m.getParameterCount()]; Task t=new Task("test.protected");p.args[0]=t;
  if(p.args.length>1){p.args[1]=true;p.args[2]=true;} else { Method prep=ActivityTaskSupervisor.class.getDeclaredMethod("removeTask",Task.class,boolean.class,boolean.class,String.class);XC_MethodHook.MethodHookParam pp=new XC_MethodHook.MethodHookParam();pp.args=new Object[]{t,true,true,"test"};before.invoke(XposedBridge.hooks.get(prep),pp);after.invoke(XposedBridge.hooks.get(prep),pp); } before.invoke(e.getValue(),p);
  if(p.args.length>1){ok(Boolean.FALSE.equals(p.args[1])&&Boolean.TRUE.equals(p.args[2]),m.getName()+" preserves card removal, blocks kill");} else ok(!t.mKillProcessesOnDestroyed,m.getName()+" cancels deferred kill flag"); after.invoke(e.getValue(),p);
 }
 Method m=ActivityTaskSupervisor.class.getDeclaredMethod("removeTask",Task.class,boolean.class,boolean.class,String.class);XC_MethodHook hook=XposedBridge.hooks.get(m);
 XC_MethodHook.MethodHookParam p=new XC_MethodHook.MethodHookParam();p.args=new Object[]{new Task("test.normal"),true,true,"remove-by-pid#123"}; before.invoke(hook,p);ok(Boolean.TRUE.equals(p.args[1]),"non-whitelisted app still cleaned"); after.invoke(hook,p);
 XSharedPreferences.data.put("procs","test.normal::push");before.invoke(hook,p);ok(Boolean.FALSE.equals(p.args[1]),"process whitelist bypasses native package-wide kill"); after.invoke(hook,p);
 XSharedPreferences.data.put("procs","test.normal.extra::push");p.args[1]=true;before.invoke(hook,p);ok(Boolean.TRUE.equals(p.args[1]),"package prefix does not match whitelist"); after.invoke(hook,p);
 XSharedPreferences.data.put("apps",new HashSet<>(Arrays.asList("test.normal")));before.invoke(hook,p);ok(Boolean.FALSE.equals(p.args[1]),"changed whitelist reloaded without reboot"); after.invoke(hook,p);
 Class<?> h=Class.forName("dev.whalekit.swipekill.HookEntry");Method allowed=h.getDeclaredMethod("allowedProcess",String.class,String.class,String.class);allowed.setAccessible(true);
 ok((Boolean)allowed.invoke(null,"test.normal::push","test.normal","test.normal:push"),"short process name retained");ok(!(Boolean)allowed.invoke(null,"test.normal::push","test.normal","test.normal"),"main process not protected by push entry");
 Field ctx=c.getDeclaredField("removingProtectedTask");ctx.setAccessible(true);((ThreadLocal<?>)ctx.get(null)).remove();
 Method am=com.android.server.am.OplusAthenaAmManager.class.getDeclaredMethod("handleRemoveTaskById",int.class);XC_MethodHook ah=XposedBridge.hooks.get(am);
 before.invoke(hook,p);XC_MethodHook.MethodHookParam ap=new XC_MethodHook.MethodHookParam();ap.args=new Object[]{1};ap.result="untouched";before.invoke(ah,ap);ok(ap.result==null,"Athena blocked for current protected task");
 ap.args[0]=2;ap.result="untouched";before.invoke(ah,ap);ok("untouched".equals(ap.result),"Athena other task ID untouched");
 after.invoke(hook,p);ap.args[0]=1;ap.result="untouched";before.invoke(ah,ap);ok("untouched".equals(ap.result),"Athena context removed after callback");
 p.throwable=new IllegalStateException("test");before.invoke(hook,p);after.invoke(hook,p);ap.result="untouched";before.invoke(ah,ap);ok("untouched".equals(ap.result),"Athena context restored after failure");
 XSharedPreferences.data.clear();p.args[1]=true;before.invoke(hook,p);ok(Boolean.TRUE.equals(p.args[1]),"missing config does not rewrite native behavior");
 System.out.println("TOTAL "+count+" PASS"); }
}