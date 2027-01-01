import java.lang.reflect.*;
import de.robv.android.xposed.*;
import com.android.server.wm.*;
public class RemovalRegression {
 public static void main(String[] a)throws Exception {
 Class<?> c=Class.forName("dev.whalekit.swipekill.HookEntry$1");Constructor<?> ctor=c.getDeclaredConstructors()[0];ctor.setAccessible(true);Object cb=ctor.newInstance(new Object[]{null});
 Method after=c.getDeclaredMethod("afterHookedMethod",XC_MethodHook.MethodHookParam.class);after.setAccessible(true);
 XC_MethodHook.MethodHookParam failed=new XC_MethodHook.MethodHookParam();failed.setObjectExtra("pkg","test.normal");failed.setObjectExtra("uid",10001);failed.throwable=new SecurityException("system denied task removal");
 try { after.invoke(cb,failed);System.out.println("PASS failed system removal schedules no cleanup"); } catch(InvocationTargetException e){System.out.println("FAIL failed system removal entered cleanup scheduling path: "+e.getCause());System.exit(1);}
 Method before=c.getDeclaredMethod("beforeHookedMethod",XC_MethodHook.MethodHookParam.class);before.setAccessible(true);XC_MethodHook.MethodHookParam p=new XC_MethodHook.MethodHookParam();p.thisObject=new ActivityTaskManagerService();p.args=new Object[]{1};before.invoke(cb,p);
 if(ActivityTaskManagerService.lastMode!=1)throw new AssertionError("task lookup must avoid restore mode; got "+ActivityTaskManagerService.lastMode);
 System.out.println("PASS task capture uses lookup-only recents mode");
 }
}
