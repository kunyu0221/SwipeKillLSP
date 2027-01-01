.class Ldev/whalekit/swipekill/ColorOS17Compat$1;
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


# instance fields
.field final synthetic val$removal:Z


# direct methods
.method constructor <init>(Z)V
    .locals 0

    .line 96
    iput-boolean p1, p0, Ldev/whalekit/swipekill/ColorOS17Compat$1;->val$removal:Z

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 2

    .line 121
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v1, "swipe17.previousConfig"

    invoke-virtual {p1, v1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->getObjectExtra(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-static {}, Ldev/whalekit/swipekill/ColorOS17Compat;->-$$Nest$sfgetactiveConfig()Ljava/lang/ThreadLocal;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    .line 122
    :cond_15
    iget-boolean v0, p0, Ldev/whalekit/swipekill/ColorOS17Compat$1;->val$removal:Z

    if-eqz v0, :cond_30

    .line 123
    const-string v0, "swipe17.previousTask"

    invoke-virtual {p1, v0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->getObjectExtra(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 124
    if-nez p1, :cond_29

    invoke-static {}, Ldev/whalekit/swipekill/ColorOS17Compat;->-$$Nest$sfgetremovingProtectedTask()Ljava/lang/ThreadLocal;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/ThreadLocal;->remove()V

    goto :goto_30

    .line 125
    :cond_29
    invoke-static {}, Ldev/whalekit/swipekill/ColorOS17Compat;->-$$Nest$sfgetremovingProtectedTask()Ljava/lang/ThreadLocal;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 127
    :cond_30
    :goto_30
    return-void
.end method

.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 6

    .line 98
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v2, 0x2

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 99
    invoke-static {}, Ldev/whalekit/swipekill/ColorOS17Compat;->-$$Nest$sfgetactiveConfig()Ljava/lang/ThreadLocal;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/whalekit/swipekill/ColorOS17Compat$ConfigFrame;

    .line 100
    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_1d

    if-eqz v0, :cond_1d

    move v1, v2

    goto :goto_1e

    :cond_1d
    move v1, v3

    .line 101
    :goto_1e
    if-eqz v1, :cond_23

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_25

    :cond_23
    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_25
    const-string v5, "swipe17.previousConfig"

    invoke-virtual {p1, v5, v4}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setObjectExtra(Ljava/lang/String;Ljava/lang/Object;)V

    .line 102
    if-eqz v1, :cond_3c

    invoke-static {}, Ldev/whalekit/swipekill/ColorOS17Compat;->-$$Nest$sfgetactiveConfig()Ljava/lang/ThreadLocal;

    move-result-object v1

    new-instance v4, Ldev/whalekit/swipekill/ColorOS17Compat$ConfigFrame;

    invoke-static {}, Ldev/whalekit/swipekill/ColorOS17Compat;->-$$Nest$smloadConfig()Lde/robv/android/xposed/XSharedPreferences;

    move-result-object v5

    invoke-direct {v4, v5}, Ldev/whalekit/swipekill/ColorOS17Compat$ConfigFrame;-><init>(Lde/robv/android/xposed/XSharedPreferences;)V

    invoke-virtual {v1, v4}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 103
    :cond_3c
    iget-boolean v1, p0, Ldev/whalekit/swipekill/ColorOS17Compat$1;->val$removal:Z

    if-eqz v1, :cond_4d

    invoke-static {}, Ldev/whalekit/swipekill/ColorOS17Compat;->-$$Nest$sfgetremovingProtectedTask()Ljava/lang/ThreadLocal;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    const-string v4, "swipe17.previousTask"

    invoke-virtual {p1, v4, v1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setObjectExtra(Ljava/lang/String;Ljava/lang/Object;)V

    .line 105
    :cond_4d
    if-eqz v0, :cond_5d

    :try_start_4f
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v0, v0, v3

    invoke-static {v0}, Ldev/whalekit/swipekill/ColorOS17Compat;->-$$Nest$smprotectedTask(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5d

    move v0, v2

    goto :goto_5e

    .line 115
    :catchall_5b
    move-exception p1

    goto :goto_a3

    .line 105
    :cond_5d
    move v0, v3

    .line 106
    :goto_5e
    if-eqz v0, :cond_8c

    .line 107
    invoke-static {}, Ldev/whalekit/swipekill/ColorOS17Compat;->-$$Nest$sfgetprotectedRecents()Ljava/util/Map;

    move-result-object v0

    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v1, v1, v3

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    aput-object v1, v0, v2

    .line 109
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v0, v0, v3

    invoke-static {v0}, Ldev/whalekit/swipekill/ColorOS17Compat;->-$$Nest$smclearDeferredKill(Ljava/lang/Object;)V

    .line 110
    iget-boolean v0, p0, Ldev/whalekit/swipekill/ColorOS17Compat$1;->val$removal:Z

    if-eqz v0, :cond_a2

    invoke-static {}, Ldev/whalekit/swipekill/ColorOS17Compat;->-$$Nest$sfgetremovingProtectedTask()Ljava/lang/ThreadLocal;

    move-result-object v0

    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object p1, p1, v3

    invoke-virtual {v0, p1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    goto :goto_a2

    .line 111
    :cond_8c
    iget-boolean v0, p0, Ldev/whalekit/swipekill/ColorOS17Compat$1;->val$removal:Z

    if-eqz v0, :cond_a2

    .line 112
    invoke-static {}, Ldev/whalekit/swipekill/ColorOS17Compat;->-$$Nest$sfgetprotectedRecents()Ljava/util/Map;

    move-result-object v0

    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object p1, p1, v3

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 113
    invoke-static {}, Ldev/whalekit/swipekill/ColorOS17Compat;->-$$Nest$sfgetremovingProtectedTask()Ljava/lang/ThreadLocal;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/ThreadLocal;->remove()V
    :try_end_a2
    .catchall {:try_start_4f .. :try_end_a2} :catchall_5b

    .line 118
    :cond_a2
    :goto_a2
    goto :goto_cc

    .line 116
    :goto_a3
    iget-boolean v0, p0, Ldev/whalekit/swipekill/ColorOS17Compat$1;->val$removal:Z

    if-eqz v0, :cond_ae

    invoke-static {}, Ldev/whalekit/swipekill/ColorOS17Compat;->-$$Nest$sfgetremovingProtectedTask()Ljava/lang/ThreadLocal;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    .line 117
    :cond_ae
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SwipeKill: whitelist guard failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 119
    :goto_cc
    return-void
.end method
