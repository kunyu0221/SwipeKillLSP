.class public final Ldev/whalekit/swipekill/ColorOS17Compat;
.super Ljava/lang/Object;
.source "ColorOS17Compat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/whalekit/swipekill/ColorOS17Compat$ConfigFrame;
    }
.end annotation


# static fields
.field private static final activeConfig:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ldev/whalekit/swipekill/ColorOS17Compat$ConfigFrame;",
            ">;"
        }
    .end annotation
.end field

.field private static final protectedRecents:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final removingProtectedTask:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static final reportedReadFailure:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method static bridge synthetic -$$Nest$sfgetactiveConfig()Ljava/lang/ThreadLocal;
    .locals 1

    sget-object v0, Ldev/whalekit/swipekill/ColorOS17Compat;->activeConfig:Ljava/lang/ThreadLocal;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetprotectedRecents()Ljava/util/Map;
    .locals 1

    sget-object v0, Ldev/whalekit/swipekill/ColorOS17Compat;->protectedRecents:Ljava/util/Map;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetremovingProtectedTask()Ljava/lang/ThreadLocal;
    .locals 1

    sget-object v0, Ldev/whalekit/swipekill/ColorOS17Compat;->removingProtectedTask:Ljava/lang/ThreadLocal;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smclearDeferredKill(Ljava/lang/Object;)V
    .locals 0

    invoke-static {p0}, Ldev/whalekit/swipekill/ColorOS17Compat;->clearDeferredKill(Ljava/lang/Object;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smloadConfig()Lde/robv/android/xposed/XSharedPreferences;
    .locals 1

    invoke-static {}, Ldev/whalekit/swipekill/ColorOS17Compat;->loadConfig()Lde/robv/android/xposed/XSharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smprotectedTask(Ljava/lang/Object;)Z
    .locals 0

    invoke-static {p0}, Ldev/whalekit/swipekill/ColorOS17Compat;->protectedTask(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 18
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sput-object v0, Ldev/whalekit/swipekill/ColorOS17Compat;->reportedReadFailure:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 19
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Ldev/whalekit/swipekill/ColorOS17Compat;->removingProtectedTask:Ljava/lang/ThreadLocal;

    .line 20
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Ldev/whalekit/swipekill/ColorOS17Compat;->activeConfig:Ljava/lang/ThreadLocal;

    .line 21
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Ldev/whalekit/swipekill/ColorOS17Compat;->protectedRecents:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static clearDeferredKill(Ljava/lang/Object;)V
    .locals 2

    .line 172
    :try_start_0
    const-string v0, "mKillProcessesOnDestroyed"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lde/robv/android/xposed/XposedHelpers;->setBooleanField(Ljava/lang/Object;Ljava/lang/String;Z)V
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    goto :goto_8

    .line 173
    :catchall_7
    move-exception p0

    :goto_8
    nop

    .line 174
    return-void
.end method

.method public static install(Ljava/lang/ClassLoader;)V
    .locals 13

    .line 87
    const-string v0, "removeTask"

    :try_start_2
    const-string v1, "com.android.server.wm.ActivityTaskSupervisor"

    invoke-static {v1, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 88
    nop

    .line 89
    invoke-virtual {v1}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_11
    const/4 v6, 0x1

    if-ge v4, v2, :cond_81

    aget-object v7, v1, v4

    .line 90
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v8

    .line 91
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v9

    .line 92
    array-length v10, v9

    if-lez v10, :cond_31

    aget-object v10, v9, v3

    invoke-virtual {v10}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "com.android.server.wm.Task"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_31

    move v10, v6

    goto :goto_32

    :cond_31
    move v10, v3

    .line 93
    :goto_32
    if-eqz v10, :cond_47

    array-length v11, v9

    const/4 v12, 0x3

    if-lt v11, v12, :cond_47

    aget-object v11, v9, v6

    sget-object v12, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v11, v12, :cond_47

    const/4 v11, 0x2

    aget-object v11, v9, v11

    sget-object v12, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v11, v12, :cond_47

    move v11, v6

    goto :goto_48

    :cond_47
    move v11, v3

    .line 94
    :goto_48
    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_56

    const-string v12, "cleanUpRemovedTask"

    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_67

    :cond_56
    if-eqz v11, :cond_67

    .line 95
    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    .line 96
    new-instance v8, Ldev/whalekit/swipekill/ColorOS17Compat$1;

    invoke-direct {v8, v6}, Ldev/whalekit/swipekill/ColorOS17Compat$1;-><init>(Z)V

    invoke-static {v7, v8}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 129
    add-int/lit8 v5, v5, 0x1

    .line 130
    :cond_66
    goto :goto_7e

    :cond_67
    const-string v11, "killTaskProcessesIfPossible"

    invoke-virtual {v8, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_66

    if-eqz v10, :cond_66

    array-length v8, v9

    if-ne v8, v6, :cond_66

    .line 131
    new-instance v6, Ldev/whalekit/swipekill/ColorOS17Compat$2;

    invoke-direct {v6}, Ldev/whalekit/swipekill/ColorOS17Compat$2;-><init>()V

    invoke-static {v7, v6}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_7c
    .catchall {:try_start_2 .. :try_end_7c} :catchall_d4

    .line 143
    add-int/lit8 v5, v5, 0x1

    .line 89
    :goto_7e
    add-int/lit8 v4, v4, 0x1

    goto :goto_11

    .line 147
    :cond_81
    :try_start_81
    const-string v0, "com.android.server.am.OplusAthenaAmManager"

    invoke-static {v0, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 148
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object p0

    array-length v0, p0

    move v1, v3

    :goto_8d
    if-ge v1, v0, :cond_bc

    aget-object v2, p0, v1

    .line 149
    invoke-virtual {v2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v7, "handleRemoveTaskById"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b8

    invoke-virtual {v2}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v4

    array-length v4, v4

    if-ne v4, v6, :cond_b8

    .line 150
    invoke-virtual {v2}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v4

    aget-object v4, v4, v3

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v4, v7, :cond_b8

    .line 151
    new-instance v4, Ldev/whalekit/swipekill/ColorOS17Compat$3;

    invoke-direct {v4}, Ldev/whalekit/swipekill/ColorOS17Compat$3;-><init>()V

    invoke-static {v2, v4}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_b6
    .catchall {:try_start_81 .. :try_end_b6} :catchall_bb

    .line 161
    add-int/lit8 v5, v5, 0x1

    .line 148
    :cond_b8
    add-int/lit8 v1, v1, 0x1

    goto :goto_8d

    .line 164
    :catchall_bb
    move-exception p0

    :cond_bc
    nop

    .line 165
    :try_start_bd
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "SwipeKill: Android17 whitelist guards="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_d3
    .catchall {:try_start_bd .. :try_end_d3} :catchall_d4

    .line 168
    goto :goto_f3

    .line 166
    :catchall_d4
    move-exception p0

    .line 167
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SwipeKill: native whitelist guard unavailable: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 169
    :goto_f3
    return-void
.end method

.method private static loadConfig()Lde/robv/android/xposed/XSharedPreferences;
    .locals 6

    .line 35
    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_3
    new-instance v3, Lde/robv/android/xposed/XSharedPreferences;

    const-string v4, "dev.whalekit.swipekill"

    const-string v5, "swipekill"

    invoke-direct {v3, v4, v5}, Lde/robv/android/xposed/XSharedPreferences;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    invoke-virtual {v3}, Lde/robv/android/xposed/XSharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v4

    .line 38
    const-string v5, "config_ready"

    invoke-interface {v4, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_36

    const-string v5, "apps"

    invoke-interface {v4, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_36

    const-string v5, "procs"

    invoke-interface {v4, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_36

    .line 39
    sget-object v3, Ldev/whalekit/swipekill/ColorOS17Compat;->reportedReadFailure:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v3

    if-eqz v3, :cond_35

    .line 40
    const-string v3, "SwipeKill: configuration unavailable; skip module cleanup. Open module settings once."

    invoke-static {v3}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 42
    :cond_35
    return-object v0

    .line 44
    :cond_36
    sget-object v4, Ldev/whalekit/swipekill/ColorOS17Compat;->reportedReadFailure:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v4, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V
    :try_end_3b
    .catchall {:try_start_3 .. :try_end_3b} :catchall_3c

    .line 45
    return-object v3

    .line 46
    :catchall_3c
    move-exception v3

    .line 47
    sget-object v4, Ldev/whalekit/swipekill/ColorOS17Compat;->reportedReadFailure:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v4, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1

    if-eqz v1, :cond_63

    .line 48
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SwipeKill: configuration read failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 50
    :cond_63
    return-object v0
.end method

.method private static packageOf(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    .line 56
    :try_start_0
    const-string v0, "realActivity"

    invoke-static {p0, v0}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 57
    instance-of v1, v0, Landroid/content/ComponentName;

    if-eqz v1, :cond_12

    check-cast v0, Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p0
    :try_end_10
    .catchall {:try_start_0 .. :try_end_10} :catchall_11

    return-object p0

    .line 58
    :catchall_11
    move-exception v0

    :cond_12
    nop

    .line 60
    :try_start_13
    const-string v0, "getBaseIntent"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 61
    instance-of v0, p0, Landroid/content/Intent;

    if-eqz v0, :cond_35

    move-object v0, p0

    check-cast v0, Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    if-eqz v0, :cond_35

    .line 62
    check-cast p0, Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p0
    :try_end_33
    .catchall {:try_start_13 .. :try_end_33} :catchall_34

    return-object p0

    .line 63
    :catchall_34
    move-exception p0

    :cond_35
    nop

    .line 64
    const/4 p0, 0x0

    return-object p0
.end method

.method private static protectedTask(Ljava/lang/Object;)Z
    .locals 8

    .line 68
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 69
    :cond_4
    invoke-static {p0}, Ldev/whalekit/swipekill/ColorOS17Compat;->packageOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 70
    if-nez p0, :cond_b

    return v0

    .line 71
    :cond_b
    invoke-static {}, Ldev/whalekit/swipekill/ColorOS17Compat;->readConfig()Lde/robv/android/xposed/XSharedPreferences;

    move-result-object v1

    .line 72
    if-nez v1, :cond_12

    return v0

    .line 73
    :cond_12
    const-string v2, "apps"

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lde/robv/android/xposed/XSharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_24

    return v3

    .line 76
    :cond_24
    const-string v2, "procs"

    const-string v4, ""

    invoke-virtual {v1, v2, v4}, Lde/robv/android/xposed/XSharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 77
    const-string v2, "\\r?\\n"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    move v4, v0

    :goto_34
    if-ge v4, v2, :cond_62

    aget-object v5, v1, v4

    .line 78
    const/16 v6, 0x3a

    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    .line 79
    if-lez v6, :cond_5f

    invoke-virtual {v5, v0, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5f

    add-int/lit8 v6, v6, 0x1

    .line 80
    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_5f

    return v3

    .line 77
    :cond_5f
    add-int/lit8 v4, v4, 0x1

    goto :goto_34

    .line 82
    :cond_62
    return v0
.end method

.method public static readConfig()Lde/robv/android/xposed/XSharedPreferences;
    .locals 1

    .line 28
    sget-object v0, Ldev/whalekit/swipekill/ColorOS17Compat;->activeConfig:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/whalekit/swipekill/ColorOS17Compat$ConfigFrame;

    .line 29
    if-eqz v0, :cond_d

    iget-object v0, v0, Ldev/whalekit/swipekill/ColorOS17Compat$ConfigFrame;->prefs:Lde/robv/android/xposed/XSharedPreferences;

    goto :goto_11

    :cond_d
    invoke-static {}, Ldev/whalekit/swipekill/ColorOS17Compat;->loadConfig()Lde/robv/android/xposed/XSharedPreferences;

    move-result-object v0

    :goto_11
    return-object v0
.end method
