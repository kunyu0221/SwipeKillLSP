import java.lang.reflect.*;
import java.util.*;
import de.robv.android.xposed.*;
import com.android.server.wm.*;
public class OptimizationRegression {
 static int good=0,bad=0;
 static Method before,after;
 static Class<?> compat;
 static void check(boolean b,String s){System.out.println((b?"PASS ":"FAIL ")+s);if(b)good++;else bad++;}
 static XC_MethodHook.MethodHookParam param(Task t,boolean recent){XC_MethodHook.MethodHookParam p=new XC_MethodHook.MethodHookParam();p.args=new Object[]{t,true,recent,"test"};return p;}
 static void run(XC_MethodHook h,XC_MethodHook.MethodHookParam p,boolean pre)throws Exception{(pre?before:after).invoke(h,p);}
 public static void main(String[] a)throws Exception{
 compat=Class.forName("dev.whalekit.swipekill.ColorOS17Compat");compat.getMethod("install",ClassLoader.class).invoke(null,OptimizationRegression.class.getClassLoader());
 before=XC_MethodHook.class.getDeclaredMethod("beforeHookedMethod",XC_MethodHook.MethodHookParam.class);after=XC_MethodHook.class.getDeclaredMethod("afterHookedMethod",XC_MethodHook.MethodHookParam.class);before.setAccessible(true);after.setAccessible(true);
 Method rm=ActivityTaskSupervisor.class.getDeclaredMethod("removeTask",Task.class,boolean.class,boolean.class,String.class);XC_MethodHook h=XposedBridge.hooks.get(rm);
 Method cm=ActivityTaskSupervisor.class.getDeclaredMethod("cleanUpRemovedTask",Task.class,boolean.class,boolean.class);XC_MethodHook ch=XposedBridge.hooks.get(cm);
 Method km=ActivityTaskSupervisor.class.getDeclaredMethod("killTaskProcessesIfPossible",Task.class);XC_MethodHook kh=XposedBridge.hooks.get(km);
 Method am=com.android.server.am.OplusAthenaAmManager.class.getDeclaredMethod("handleRemoveTaskById",int.class);XC_MethodHook ah=XposedBridge.hooks.get(am);
 XSharedPreferences.data.put("config_ready",true);XSharedPreferences.data.put("apps",new HashSet<>(Arrays.asList("test.protected")));XSharedPreferences.data.put("procs","");
 Task task=new Task("test.protected");XC_MethodHook.MethodHookParam outer=param(task,true),inner=param(task,true);
 XSharedPreferences.created=0;XSharedPreferences.reloads=0;
 run(h,outer,true);run(h,inner,true);
 XC_MethodHook.MethodHookParam clean=param(task,true);clean.args=Arrays.copyOf(clean.args,3);run(ch,clean,true);run(ch,clean,false);
 check(XSharedPreferences.created==1,"nested removal and cleanup share one configuration read");check(XSharedPreferences.reloads==0,"fresh constructor does not immediately re-stat file");
 XSharedPreferences.data.put("apps",Collections.emptySet());run(h,inner,false);
 XC_MethodHook.MethodHookParam ap=new XC_MethodHook.MethodHookParam();ap.args=new Object[]{1};ap.result="original";run(ah,ap,true);check(ap.result==null,"nested callback restores outer Athena protection");
 Task other=new Task("test.normal");XC_MethodHook.MethodHookParam nested=param(other,true);run(h,nested,true);ap.result="original";run(ah,ap,true);check("original".equals(ap.result),"nested non-whitelist task cannot inherit outer Athena protection");run(h,nested,false);ap.result="original";run(ah,ap,true);check(ap.result==null,"outer protection restored after nested ordinary task");
 run(h,outer,false);ap.result="original";run(ah,ap,true);check("original".equals(ap.result),"outer exit releases Athena protection");
 XC_MethodHook.MethodHookParam next=param(new Task("test.protected"),true);run(h,next,true);check(Boolean.TRUE.equals(next.args[1]),"next removal immediately sees changed whitelist");run(h,next,false);
 XSharedPreferences.data.put("apps",new HashSet<>(Arrays.asList("test.protected")));
 XC_MethodHook.MethodHookParam nonRecent=param(new Task("test.protected"),false);int readsBeforeNonRecent=XSharedPreferences.created;run(h,nonRecent,true);check(XSharedPreferences.created==readsBeforeNonRecent,"non-recents task removal skips preference I/O");check(Boolean.TRUE.equals(nonRecent.args[1]),"non-recents task removal keeps native kill flag");ap.result="original";run(ah,ap,true);check("original".equals(ap.result),"non-recents task removal keeps Athena notification");run(h,nonRecent,false);
 XC_MethodHook.MethodHookParam deferred=new XC_MethodHook.MethodHookParam();deferred.args=new Object[]{nonRecent.args[0]};deferred.result="original";run(kh,deferred,true);check("original".equals(deferred.result),"unrelated native deferred cleanup remains effective");
 Task protectedTask=new Task("test.protected");XC_MethodHook.MethodHookParam mark=param(protectedTask,true);run(h,mark,true);run(h,mark,false);deferred.args[0]=protectedTask;run(kh,deferred,true);check(deferred.result==null,"delayed cleanup of protected recents task blocked");
 XSharedPreferences.data.clear();XC_MethodHook.MethodHookParam empty=param(task,true);run(h,empty,true);check(Boolean.TRUE.equals(empty.args[1]),"unavailable config leaves OS behavior unchanged");run(h,empty,false);
 System.out.println("RESULT "+good+" PASS "+bad+" FAIL");if(bad>0)throw new AssertionError("optimization regression failures="+bad);
 }
}
