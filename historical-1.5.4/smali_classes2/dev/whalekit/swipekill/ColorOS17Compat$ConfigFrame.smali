.class final Ldev/whalekit/swipekill/ColorOS17Compat$ConfigFrame;
.super Ljava/lang/Object;
.source "ColorOS17Compat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/whalekit/swipekill/ColorOS17Compat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ConfigFrame"
.end annotation


# instance fields
.field final prefs:Lde/robv/android/xposed/XSharedPreferences;


# direct methods
.method constructor <init>(Lde/robv/android/xposed/XSharedPreferences;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/whalekit/swipekill/ColorOS17Compat$ConfigFrame;->prefs:Lde/robv/android/xposed/XSharedPreferences;

    return-void
.end method
