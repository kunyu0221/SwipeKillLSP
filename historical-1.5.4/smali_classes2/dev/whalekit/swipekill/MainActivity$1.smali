.class Ldev/whalekit/swipekill/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/whalekit/swipekill/MainActivity;->buildUi()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/whalekit/swipekill/MainActivity;


# direct methods
.method constructor <init>(Ldev/whalekit/swipekill/MainActivity;)V
    .locals 0
    .param p1, "this$0"    # Ldev/whalekit/swipekill/MainActivity;

    .line 13
    iput-object p1, p0, Ldev/whalekit/swipekill/MainActivity$1;->this$0:Ldev/whalekit/swipekill/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0
    .param p1, "e"    # Landroid/text/Editable;

    .line 13
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "st"    # I
    .param p3, "c"    # I
    .param p4, "a"    # I

    .line 13
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 1
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "st"    # I
    .param p3, "before"    # I
    .param p4, "count"    # I

    .line 13
    iget-object v0, p0, Ldev/whalekit/swipekill/MainActivity$1;->this$0:Ldev/whalekit/swipekill/MainActivity;

    invoke-virtual {v0}, Ldev/whalekit/swipekill/MainActivity;->renderApps()V

    return-void
.end method
