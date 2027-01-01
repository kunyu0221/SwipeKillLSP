.class public final synthetic Ldev/whalekit/swipekill/MainActivity$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic f$0:Landroid/content/pm/PackageManager;


# direct methods
.method public synthetic constructor <init>(Landroid/content/pm/PackageManager;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/whalekit/swipekill/MainActivity$$ExternalSyntheticLambda2;->f$0:Landroid/content/pm/PackageManager;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .line 0
    iget-object v0, p0, Ldev/whalekit/swipekill/MainActivity$$ExternalSyntheticLambda2;->f$0:Landroid/content/pm/PackageManager;

    check-cast p1, Landroid/content/pm/PackageInfo;

    check-cast p2, Landroid/content/pm/PackageInfo;

    invoke-static {v0, p1, p2}, Ldev/whalekit/swipekill/MainActivity;->lambda$renderApps$5(Landroid/content/pm/PackageManager;Landroid/content/pm/PackageInfo;Landroid/content/pm/PackageInfo;)I

    move-result p1

    return p1
.end method
