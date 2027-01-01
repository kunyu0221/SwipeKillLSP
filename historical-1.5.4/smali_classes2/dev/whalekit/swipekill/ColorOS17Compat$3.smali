.class Ldev/whalekit/swipekill/ColorOS17Compat$3;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "ColorOS17Compat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/whalekit/swipekill/ColorOS17Compat;->install(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 151
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 3

    .line 153
    invoke-static {}, Ldev/whalekit/swipekill/ColorOS17Compat;->-$$Nest$sfgetremovingProtectedTask()Ljava/lang/ThreadLocal;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    .line 154
    if-nez v0, :cond_b

    return-void

    .line 156
    :cond_b
    :try_start_b
    const-string v1, "mTaskId"

    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedHelpers;->getIntField(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v0

    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v0, v1, :cond_24

    .line 157
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V
    :try_end_22
    .catchall {:try_start_b .. :try_end_22} :catchall_23

    goto :goto_24

    .line 158
    :catchall_23
    move-exception p1

    :cond_24
    :goto_24
    nop

    .line 159
    return-void
.end method
