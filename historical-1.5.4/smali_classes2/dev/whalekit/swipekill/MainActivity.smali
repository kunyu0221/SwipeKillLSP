.class public Ldev/whalekit/swipekill/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# static fields
.field static final APPS:Ljava/lang/String; = "apps"

.field static final BG:I = -0xd0904

.field static final BLUE:I = -0xe98201

.field static final CYAN:I = -0xc72601

.field static final DIAG:Ljava/lang/String; = "diagnostics"

.field static final INK:I = -0xe8dac6

.field static final LINE:I = -0x18120b

.field static final MUTED:I = -0x8c7c66

.field static final NAVY:I = -0xf7e5cd

.field static final PREF:Ljava/lang/String; = "swipekill"

.field static final PROCS:Ljava/lang/String; = "procs"


# instance fields
.field appList:Landroid/widget/LinearLayout;

.field final apps:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/content/pm/PackageInfo;",
            ">;"
        }
    .end annotation
.end field

.field diagnostics:Landroid/widget/CheckBox;

.field emptyLabel:Landroid/widget/TextView;

.field p:Landroid/content/SharedPreferences;

.field proc:Landroid/widget/EditText;

.field protectedOnly:Landroid/widget/CheckBox;

.field rendering:Z

.field root:Landroid/widget/LinearLayout;

.field saveButton:Landroid/widget/Button;

.field search:Landroid/widget/EditText;

.field final selected:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field selectedLabel:Landroid/widget/TextView;

.field sortSpinner:Landroid/widget/Spinner;

.field statusLabel:Landroid/widget/TextView;

.field totalLabel:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 5
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 7
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/whalekit/swipekill/MainActivity;->apps:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Ldev/whalekit/swipekill/MainActivity;->selected:Ljava/util/HashSet;

    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/whalekit/swipekill/MainActivity;->rendering:Z

    return-void
.end method

.method static synthetic lambda$renderApps$4(Landroid/content/pm/PackageInfo;Landroid/content/pm/PackageInfo;)I
    .locals 2
    .param p0, "a"    # Landroid/content/pm/PackageInfo;
    .param p1, "b"    # Landroid/content/pm/PackageInfo;

    .line 21
    iget-object v0, p0, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    iget-object v1, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method static synthetic lambda$renderApps$5(Landroid/content/pm/PackageManager;Landroid/content/pm/PackageInfo;Landroid/content/pm/PackageInfo;)I
    .locals 2
    .param p0, "pm"    # Landroid/content/pm/PackageManager;
    .param p1, "a"    # Landroid/content/pm/PackageInfo;
    .param p2, "b"    # Landroid/content/pm/PackageInfo;

    .line 21
    iget-object v0, p1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v0, p0}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p2, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v1, p0}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method static synthetic lambda$renderApps$7(Landroid/widget/CheckBox;Landroid/view/View;)V
    .locals 1
    .param p0, "cb"    # Landroid/widget/CheckBox;
    .param p1, "v"    # Landroid/view/View;

    .line 22
    invoke-virtual {p0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-void
.end method


# virtual methods
.method applyLightSystemBars()V
    .locals 2

    .line 9
    invoke-virtual {p0}, Ldev/whalekit/swipekill/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/high16 v1, 0xc000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    invoke-virtual {p0}, Ldev/whalekit/swipekill/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/high16 v1, -0x80000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    invoke-virtual {p0}, Ldev/whalekit/swipekill/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, -0xd0904

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    invoke-virtual {p0}, Ldev/whalekit/swipekill/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    const/16 v0, 0x2010

    .local v0, "flags":I
    invoke-virtual {p0}, Ldev/whalekit/swipekill/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method btn(Ljava/lang/String;Z)Landroid/widget/Button;
    .locals 4
    .param p1, "s"    # Ljava/lang/String;
    .param p2, "primary"    # Z

    .line 29
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .local v0, "b":Landroid/widget/Button;
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;I)V

    const/4 v1, -0x1

    const v2, -0xe98201    # -2.000384E38f

    if-eqz p2, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    invoke-virtual {v0, v3}, Landroid/widget/Button;->setTextColor(I)V

    if-eqz p2, :cond_1

    move v1, v2

    :cond_1
    const/16 v2, 0xc

    invoke-virtual {p0, v1, v2}, Ldev/whalekit/swipekill/MainActivity;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method buildUi()V
    .locals 17

    .line 10
    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Ldev/whalekit/swipekill/MainActivity;->applyLightSystemBars()V

    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .local v1, "sc":Landroid/widget/ScrollView;
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    const v3, -0xd0904

    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Ldev/whalekit/swipekill/MainActivity;->root:Landroid/widget/LinearLayout;

    iget-object v3, v0, Ldev/whalekit/swipekill/MainActivity;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v3, v0, Ldev/whalekit/swipekill/MainActivity;->root:Landroid/widget/LinearLayout;

    const/high16 v4, 0x41900000    # 18.0f

    invoke-virtual {v0, v4}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v5

    const/high16 v6, 0x41600000    # 14.0f

    invoke-virtual {v0, v6}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v7

    invoke-virtual {v0, v4}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v8

    const/high16 v9, 0x41f00000    # 30.0f

    invoke-virtual {v0, v9}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v9

    invoke-virtual {v3, v5, v7, v8, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v3, v0, Ldev/whalekit/swipekill/MainActivity;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Ldev/whalekit/swipekill/MainActivity;->setContentView(Landroid/view/View;)V

    .line 11
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .local v3, "hero":Landroid/widget/LinearLayout;
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-virtual {v0, v5}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v7

    invoke-virtual {v0, v5}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v8

    invoke-virtual {v0, v5}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v5

    invoke-virtual {v0, v4}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v4

    invoke-virtual {v3, v7, v8, v5, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v4, -0x170c01

    const/16 v5, 0x16

    invoke-virtual {v0, v4, v5}, Ldev/whalekit/swipekill/MainActivity;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v4, v0, Ldev/whalekit/swipekill/MainActivity;->root:Landroid/widget/LinearLayout;

    const/4 v5, -0x1

    const/4 v7, -0x2

    invoke-virtual {v0, v5, v7}, Ldev/whalekit/swipekill/MainActivity;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v4, v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v4, "SWIPE  /  CLEAN"

    const/16 v8, 0xc

    const v9, -0xe98201    # -2.000384E38f

    invoke-virtual {v0, v4, v8, v9, v2}, Ldev/whalekit/swipekill/MainActivity;->txt(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v4, "\u5212\u6389\u6e05\u7406"

    const/16 v10, 0x1c

    const v11, -0xe8dac6

    invoke-virtual {v0, v4, v10, v11, v2}, Ldev/whalekit/swipekill/MainActivity;->txt(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v4

    .local v4, "h":Landroid/widget/TextView;
    const/16 v10, 0x8

    invoke-virtual {v0, v3, v4, v10}, Ldev/whalekit/swipekill/MainActivity;->marg(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    const-string v12, "\u79fb\u9664\u6700\u8fd1\u4efb\u52a1\u5361\u7247\u540e\u7ed3\u675f\u8be5\u5e94\u7528\u5f53\u524d\u8fdb\u7a0b\n\u4e0d\u6267\u884c\u5f3a\u884c\u505c\u6b62\uff1b\u7cfb\u7edf\u5e94\u7528\u9ed8\u8ba4\u8df3\u8fc7\u3002"

    const/16 v13, 0xe

    const v14, -0x8c7c66

    const/4 v15, 0x0

    invoke-virtual {v0, v12, v13, v14, v15}, Ldev/whalekit/swipekill/MainActivity;->txt(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v12

    invoke-virtual {v3, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .local v12, "state":Landroid/widget/LinearLayout;
    const/16 v10, 0x10

    invoke-virtual {v12, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v11, 0x41300000    # 11.0f

    invoke-virtual {v0, v11}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v6

    const/high16 v14, 0x41100000    # 9.0f

    invoke-virtual {v0, v14}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v15

    invoke-virtual {v0, v11}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v11

    invoke-virtual {v0, v14}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v14

    invoke-virtual {v12, v6, v15, v11, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-virtual {v0, v5, v8}, Ldev/whalekit/swipekill/MainActivity;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v12, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, v3, v12, v13}, Ldev/whalekit/swipekill/MainActivity;->marg(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    invoke-virtual {v3, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v6, -0xc72601

    const-string v11, "\u25cf"

    const/16 v14, 0xd

    invoke-virtual {v0, v11, v14, v6, v2}, Ldev/whalekit/swipekill/MainActivity;->txt(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v12, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v6, "\u529f\u80fd\u72b6\u6001\u9700\u5728 LSPosed \u65e5\u5fd7\u4e2d\u786e\u8ba4"

    invoke-virtual {v0, v6, v8, v5, v2}, Ldev/whalekit/swipekill/MainActivity;->txt(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v0, Ldev/whalekit/swipekill/MainActivity;->statusLabel:Landroid/widget/TextView;

    invoke-virtual {v0, v7, v7}, Ldev/whalekit/swipekill/MainActivity;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    .local v6, "sl":Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v11, 0x41000000    # 8.0f

    invoke-virtual {v0, v11}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v15

    iput v15, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iget-object v15, v0, Ldev/whalekit/swipekill/MainActivity;->statusLabel:Landroid/widget/TextView;

    invoke-virtual {v12, v15, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 12
    const-string v15, "\u5e94\u7528\u767d\u540d\u5355"

    const-string v11, "\u52fe\u9009\u540e\uff0c\u5212\u6389\u4efb\u52a1\u65f6\u4fdd\u7559\u8be5\u5e94\u7528\u8fdb\u7a0b"

    invoke-virtual {v0, v15, v11}, Ldev/whalekit/swipekill/MainActivity;->header(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .local v11, "row":Landroid/widget/LinearLayout;
    invoke-virtual {v11, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v15, v0, Ldev/whalekit/swipekill/MainActivity;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v15, v11, v8}, Ldev/whalekit/swipekill/MainActivity;->marg(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    iget-object v15, v0, Ldev/whalekit/swipekill/MainActivity;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v15, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v15, "\u4fdd\u62a4 0 \u4e2a"

    invoke-virtual {v0, v15, v13, v9, v2}, Ldev/whalekit/swipekill/MainActivity;->txt(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v9

    iput-object v9, v0, Ldev/whalekit/swipekill/MainActivity;->selectedLabel:Landroid/widget/TextView;

    iget-object v9, v0, Ldev/whalekit/swipekill/MainActivity;->selectedLabel:Landroid/widget/TextView;

    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    invoke-direct {v15, v10, v7, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v9, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v9, "\u6e05\u7a7a"

    invoke-virtual {v0, v9, v10}, Ldev/whalekit/swipekill/MainActivity;->btn(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v9

    .local v9, "clear":Landroid/widget/Button;
    const/16 v15, 0x28

    invoke-virtual {v0, v7, v15}, Ldev/whalekit/swipekill/MainActivity;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v11, v9, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v13, Ldev/whalekit/swipekill/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {v13, v0}, Ldev/whalekit/swipekill/MainActivity$$ExternalSyntheticLambda5;-><init>(Ldev/whalekit/swipekill/MainActivity;)V

    invoke-virtual {v9, v13}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v13, ""

    const v7, -0x8c7c66

    invoke-virtual {v0, v13, v8, v7, v10}, Ldev/whalekit/swipekill/MainActivity;->txt(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v13

    iput-object v13, v0, Ldev/whalekit/swipekill/MainActivity;->totalLabel:Landroid/widget/TextView;

    iget-object v7, v0, Ldev/whalekit/swipekill/MainActivity;->root:Landroid/widget/LinearLayout;

    iget-object v10, v0, Ldev/whalekit/swipekill/MainActivity;->totalLabel:Landroid/widget/TextView;

    const/4 v13, 0x4

    invoke-virtual {v0, v7, v10, v13}, Ldev/whalekit/swipekill/MainActivity;->marg(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    iget-object v7, v0, Ldev/whalekit/swipekill/MainActivity;->root:Landroid/widget/LinearLayout;

    iget-object v10, v0, Ldev/whalekit/swipekill/MainActivity;->totalLabel:Landroid/widget/TextView;

    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 13
    new-instance v7, Landroid/widget/EditText;

    invoke-direct {v7, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v7, v0, Ldev/whalekit/swipekill/MainActivity;->search:Landroid/widget/EditText;

    iget-object v7, v0, Ldev/whalekit/swipekill/MainActivity;->search:Landroid/widget/EditText;

    invoke-virtual {v7, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    iget-object v7, v0, Ldev/whalekit/swipekill/MainActivity;->search:Landroid/widget/EditText;

    const/high16 v10, 0x41600000    # 14.0f

    invoke-virtual {v7, v10}, Landroid/widget/EditText;->setTextSize(F)V

    iget-object v7, v0, Ldev/whalekit/swipekill/MainActivity;->search:Landroid/widget/EditText;

    const v13, -0xe8dac6

    invoke-virtual {v7, v13}, Landroid/widget/EditText;->setTextColor(I)V

    iget-object v7, v0, Ldev/whalekit/swipekill/MainActivity;->search:Landroid/widget/EditText;

    const v13, -0x8c7c66

    invoke-virtual {v7, v13}, Landroid/widget/EditText;->setHintTextColor(I)V

    iget-object v7, v0, Ldev/whalekit/swipekill/MainActivity;->search:Landroid/widget/EditText;

    const-string v13, "\u2315  \u641c\u7d22\u5e94\u7528\u540d\u79f0\u6216\u5305\u540d"

    invoke-virtual {v7, v13}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    iget-object v7, v0, Ldev/whalekit/swipekill/MainActivity;->search:Landroid/widget/EditText;

    invoke-virtual {v0, v10}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v13

    invoke-virtual {v0, v10}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v8

    const/4 v10, 0x0

    invoke-virtual {v7, v13, v10, v8, v10}, Landroid/widget/EditText;->setPadding(IIII)V

    iget-object v7, v0, Ldev/whalekit/swipekill/MainActivity;->search:Landroid/widget/EditText;

    invoke-virtual {v0, v5, v14}, Ldev/whalekit/swipekill/MainActivity;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v7, v0, Ldev/whalekit/swipekill/MainActivity;->root:Landroid/widget/LinearLayout;

    iget-object v8, v0, Ldev/whalekit/swipekill/MainActivity;->search:Landroid/widget/EditText;

    const/16 v10, 0xa

    invoke-virtual {v0, v7, v8, v10}, Ldev/whalekit/swipekill/MainActivity;->marg(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    iget-object v7, v0, Ldev/whalekit/swipekill/MainActivity;->root:Landroid/widget/LinearLayout;

    iget-object v8, v0, Ldev/whalekit/swipekill/MainActivity;->search:Landroid/widget/EditText;

    const/16 v13, 0x30

    invoke-virtual {v0, v5, v13}, Ldev/whalekit/swipekill/MainActivity;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v7, v8, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v7, v0, Ldev/whalekit/swipekill/MainActivity;->search:Landroid/widget/EditText;

    new-instance v8, Ldev/whalekit/swipekill/MainActivity$1;

    invoke-direct {v8, v0}, Ldev/whalekit/swipekill/MainActivity$1;-><init>(Ldev/whalekit/swipekill/MainActivity;)V

    invoke-virtual {v7, v8}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 14
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v8, 0x10

    .local v7, "filters":Landroid/widget/LinearLayout;
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v8, v0, Ldev/whalekit/swipekill/MainActivity;->root:Landroid/widget/LinearLayout;

    const/16 v13, 0x8

    invoke-virtual {v0, v8, v7, v13}, Ldev/whalekit/swipekill/MainActivity;->marg(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    iget-object v8, v0, Ldev/whalekit/swipekill/MainActivity;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v8, Landroid/widget/CheckBox;

    invoke-direct {v8, v0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    iput-object v8, v0, Ldev/whalekit/swipekill/MainActivity;->protectedOnly:Landroid/widget/CheckBox;

    iget-object v8, v0, Ldev/whalekit/swipekill/MainActivity;->protectedOnly:Landroid/widget/CheckBox;

    const-string v13, "\u53ea\u770b\u5df2\u4fdd\u62a4"

    invoke-virtual {v8, v13}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    iget-object v8, v0, Ldev/whalekit/swipekill/MainActivity;->protectedOnly:Landroid/widget/CheckBox;

    const/high16 v13, 0x41400000    # 12.0f

    invoke-virtual {v8, v13}, Landroid/widget/CheckBox;->setTextSize(F)V

    iget-object v8, v0, Ldev/whalekit/swipekill/MainActivity;->protectedOnly:Landroid/widget/CheckBox;

    const v14, -0xe8dac6

    invoke-virtual {v8, v14}, Landroid/widget/CheckBox;->setTextColor(I)V

    iget-object v8, v0, Ldev/whalekit/swipekill/MainActivity;->protectedOnly:Landroid/widget/CheckBox;

    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x42280000    # 42.0f

    invoke-virtual {v0, v13}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v13

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v15, 0x0

    invoke-direct {v14, v15, v13, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v8, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v5, v0, Ldev/whalekit/swipekill/MainActivity;->protectedOnly:Landroid/widget/CheckBox;

    new-instance v8, Ldev/whalekit/swipekill/MainActivity$$ExternalSyntheticLambda6;

    invoke-direct {v8, v0}, Ldev/whalekit/swipekill/MainActivity$$ExternalSyntheticLambda6;-><init>(Ldev/whalekit/swipekill/MainActivity;)V

    invoke-virtual {v5, v8}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    new-instance v5, Landroid/widget/Spinner;

    invoke-direct {v5, v0}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Ldev/whalekit/swipekill/MainActivity;->sortSpinner:Landroid/widget/Spinner;

    new-instance v5, Landroid/widget/ArrayAdapter;

    const/4 v8, 0x2

    new-array v8, v8, [Ljava/lang/String;

    const-string v13, "\u540d\u79f0\u6392\u5e8f"

    const/4 v14, 0x0

    aput-object v13, v8, v14

    const-string v13, "\u5305\u540d\u6392\u5e8f"

    aput-object v13, v8, v2

    const v13, 0x1090009

    invoke-direct {v5, v0, v13, v8}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .local v5, "adapter":Landroid/widget/ArrayAdapter;, "Landroid/widget/ArrayAdapter<Ljava/lang/String;>;"
    iget-object v8, v0, Ldev/whalekit/swipekill/MainActivity;->sortSpinner:Landroid/widget/Spinner;

    invoke-virtual {v8, v5}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    iget-object v8, v0, Ldev/whalekit/swipekill/MainActivity;->sortSpinner:Landroid/widget/Spinner;

    const/4 v13, -0x1

    invoke-virtual {v0, v13, v10}, Ldev/whalekit/swipekill/MainActivity;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v14

    invoke-virtual {v8, v14}, Landroid/widget/Spinner;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v8, v0, Ldev/whalekit/swipekill/MainActivity;->sortSpinner:Landroid/widget/Spinner;

    const/16 v13, 0x82

    const/16 v14, 0x28

    invoke-virtual {v0, v13, v14}, Ldev/whalekit/swipekill/MainActivity;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v7, v8, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v8, v0, Ldev/whalekit/swipekill/MainActivity;->sortSpinner:Landroid/widget/Spinner;

    new-instance v13, Ldev/whalekit/swipekill/MainActivity$2;

    invoke-direct {v13, v0}, Ldev/whalekit/swipekill/MainActivity$2;-><init>(Ldev/whalekit/swipekill/MainActivity;)V

    invoke-virtual {v8, v13}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 15
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .local v8, "card":Landroid/widget/LinearLayout;
    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v13, 0x40e00000    # 7.0f

    invoke-virtual {v0, v13}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v13

    const/high16 v14, 0x40400000    # 3.0f

    invoke-virtual {v0, v14}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v14

    const/high16 v15, 0x40e00000    # 7.0f

    invoke-virtual {v0, v15}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v15

    const/high16 v10, 0x40400000    # 3.0f

    invoke-virtual {v0, v10}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v10

    invoke-virtual {v8, v13, v14, v15, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v10, -0x1

    const/16 v13, 0x10

    invoke-virtual {v0, v10, v13}, Ldev/whalekit/swipekill/MainActivity;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v13

    invoke-virtual {v8, v13}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v10, v0, Ldev/whalekit/swipekill/MainActivity;->root:Landroid/widget/LinearLayout;

    const/4 v13, 0x7

    invoke-virtual {v0, v10, v8, v13}, Ldev/whalekit/swipekill/MainActivity;->marg(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    iget-object v10, v0, Ldev/whalekit/swipekill/MainActivity;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v10, v0, Ldev/whalekit/swipekill/MainActivity;->appList:Landroid/widget/LinearLayout;

    iget-object v10, v0, Ldev/whalekit/swipekill/MainActivity;->appList:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v10, v0, Ldev/whalekit/swipekill/MainActivity;->appList:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v10, "\u6ca1\u6709\u5339\u914d\u7684\u5e94\u7528"

    const/16 v13, 0xe

    const v14, -0x8c7c66

    const/4 v15, 0x0

    invoke-virtual {v0, v10, v13, v14, v15}, Ldev/whalekit/swipekill/MainActivity;->txt(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v10

    iput-object v10, v0, Ldev/whalekit/swipekill/MainActivity;->emptyLabel:Landroid/widget/TextView;

    iget-object v10, v0, Ldev/whalekit/swipekill/MainActivity;->emptyLabel:Landroid/widget/TextView;

    const/16 v13, 0x11

    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v10, v0, Ldev/whalekit/swipekill/MainActivity;->emptyLabel:Landroid/widget/TextView;

    const/high16 v13, 0x41000000    # 8.0f

    invoke-virtual {v0, v13}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v14

    const/high16 v15, 0x41b00000    # 22.0f

    invoke-virtual {v0, v15}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v15

    invoke-virtual {v0, v13}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v13

    const/high16 v2, 0x41b00000    # 22.0f

    invoke-virtual {v0, v2}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v2

    invoke-virtual {v10, v14, v15, v13, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 16
    const-string v2, "\u8fdb\u7a0b\u767d\u540d\u5355"

    const-string v10, "\u6bcf\u884c\u4e00\u6761\uff1a\u5305\u540d:\u8fdb\u7a0b\u540d\uff1b\u4ec5\u5bf9\u6307\u5b9a\u5e94\u7528\u751f\u6548"

    invoke-virtual {v0, v2, v10}, Ldev/whalekit/swipekill/MainActivity;->header(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Ldev/whalekit/swipekill/MainActivity;->proc:Landroid/widget/EditText;

    iget-object v2, v0, Ldev/whalekit/swipekill/MainActivity;->proc:Landroid/widget/EditText;

    const/high16 v10, 0x41600000    # 14.0f

    invoke-virtual {v2, v10}, Landroid/widget/EditText;->setTextSize(F)V

    iget-object v2, v0, Ldev/whalekit/swipekill/MainActivity;->proc:Landroid/widget/EditText;

    const v13, -0xe8dac6

    invoke-virtual {v2, v13}, Landroid/widget/EditText;->setTextColor(I)V

    iget-object v2, v0, Ldev/whalekit/swipekill/MainActivity;->proc:Landroid/widget/EditText;

    const v13, 0x800033

    invoke-virtual {v2, v13}, Landroid/widget/EditText;->setGravity(I)V

    iget-object v2, v0, Ldev/whalekit/swipekill/MainActivity;->proc:Landroid/widget/EditText;

    invoke-virtual {v0, v10}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v13

    const/high16 v14, 0x41400000    # 12.0f

    invoke-virtual {v0, v14}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v15

    move-object/from16 v16, v1

    .end local v1    # "sc":Landroid/widget/ScrollView;
    .local v16, "sc":Landroid/widget/ScrollView;
    invoke-virtual {v0, v10}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v1

    invoke-virtual {v0, v14}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v10

    invoke-virtual {v2, v13, v15, v1, v10}, Landroid/widget/EditText;->setPadding(IIII)V

    iget-object v1, v0, Ldev/whalekit/swipekill/MainActivity;->proc:Landroid/widget/EditText;

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setMinLines(I)V

    iget-object v1, v0, Ldev/whalekit/swipekill/MainActivity;->proc:Landroid/widget/EditText;

    const/4 v2, 0x7

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setMaxLines(I)V

    iget-object v1, v0, Ldev/whalekit/swipekill/MainActivity;->proc:Landroid/widget/EditText;

    const-string v2, "\u4f8b\u5982\uff1acom.example.app:worker"

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    iget-object v1, v0, Ldev/whalekit/swipekill/MainActivity;->proc:Landroid/widget/EditText;

    const v2, -0x8c7c66

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    iget-object v1, v0, Ldev/whalekit/swipekill/MainActivity;->proc:Landroid/widget/EditText;

    iget-object v2, v0, Ldev/whalekit/swipekill/MainActivity;->p:Landroid/content/SharedPreferences;

    const-string v10, "procs"

    const-string v13, ""

    invoke-interface {v2, v10, v13}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, v0, Ldev/whalekit/swipekill/MainActivity;->proc:Landroid/widget/EditText;

    const/4 v2, -0x1

    const/16 v10, 0xe

    invoke-virtual {v0, v2, v10}, Ldev/whalekit/swipekill/MainActivity;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v1, v10}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v1, v0, Ldev/whalekit/swipekill/MainActivity;->root:Landroid/widget/LinearLayout;

    iget-object v10, v0, Ldev/whalekit/swipekill/MainActivity;->proc:Landroid/widget/EditText;

    const/16 v13, 0xa

    invoke-virtual {v0, v1, v10, v13}, Ldev/whalekit/swipekill/MainActivity;->marg(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    iget-object v1, v0, Ldev/whalekit/swipekill/MainActivity;->root:Landroid/widget/LinearLayout;

    iget-object v10, v0, Ldev/whalekit/swipekill/MainActivity;->proc:Landroid/widget/EditText;

    const/4 v14, -0x2

    invoke-virtual {v0, v2, v14}, Ldev/whalekit/swipekill/MainActivity;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v1, v10, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v1, "\u4fdd\u5b58\u8fdb\u7a0b\u767d\u540d\u5355"

    const/4 v10, 0x1

    invoke-virtual {v0, v1, v10}, Ldev/whalekit/swipekill/MainActivity;->btn(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v1

    iput-object v1, v0, Ldev/whalekit/swipekill/MainActivity;->saveButton:Landroid/widget/Button;

    iget-object v1, v0, Ldev/whalekit/swipekill/MainActivity;->root:Landroid/widget/LinearLayout;

    iget-object v10, v0, Ldev/whalekit/swipekill/MainActivity;->saveButton:Landroid/widget/Button;

    invoke-virtual {v0, v1, v10, v13}, Ldev/whalekit/swipekill/MainActivity;->marg(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    iget-object v1, v0, Ldev/whalekit/swipekill/MainActivity;->root:Landroid/widget/LinearLayout;

    iget-object v10, v0, Ldev/whalekit/swipekill/MainActivity;->saveButton:Landroid/widget/Button;

    const/16 v13, 0x30

    invoke-virtual {v0, v2, v13}, Ldev/whalekit/swipekill/MainActivity;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, v0, Ldev/whalekit/swipekill/MainActivity;->saveButton:Landroid/widget/Button;

    new-instance v2, Ldev/whalekit/swipekill/MainActivity$$ExternalSyntheticLambda7;

    invoke-direct {v2, v0}, Ldev/whalekit/swipekill/MainActivity$$ExternalSyntheticLambda7;-><init>(Ldev/whalekit/swipekill/MainActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 17
    const-string v1, "\u8bca\u65ad"

    const-string v2, "\u9ed8\u8ba4\u5173\u95ed\uff1b\u5f00\u542f\u540e\u4ec5\u8f93\u51fa\u5230 LSPosed \u6a21\u5757\u65e5\u5fd7"

    invoke-virtual {v0, v1, v2}, Ldev/whalekit/swipekill/MainActivity;->header(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Landroid/widget/CheckBox;

    invoke-direct {v1, v0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Ldev/whalekit/swipekill/MainActivity;->diagnostics:Landroid/widget/CheckBox;

    iget-object v1, v0, Ldev/whalekit/swipekill/MainActivity;->diagnostics:Landroid/widget/CheckBox;

    const-string v2, "\u542f\u7528\u53ef\u9009\u8bca\u65ad\u65e5\u5fd7"

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, v0, Ldev/whalekit/swipekill/MainActivity;->diagnostics:Landroid/widget/CheckBox;

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setTextSize(F)V

    iget-object v1, v0, Ldev/whalekit/swipekill/MainActivity;->diagnostics:Landroid/widget/CheckBox;

    const v2, -0xe8dac6

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setTextColor(I)V

    iget-object v1, v0, Ldev/whalekit/swipekill/MainActivity;->diagnostics:Landroid/widget/CheckBox;

    iget-object v2, v0, Ldev/whalekit/swipekill/MainActivity;->p:Landroid/content/SharedPreferences;

    const-string v10, "diagnostics"

    const/4 v13, 0x0

    invoke-interface {v2, v10, v13}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    iget-object v1, v0, Ldev/whalekit/swipekill/MainActivity;->root:Landroid/widget/LinearLayout;

    iget-object v2, v0, Ldev/whalekit/swipekill/MainActivity;->diagnostics:Landroid/widget/CheckBox;

    const/16 v10, 0x8

    invoke-virtual {v0, v1, v2, v10}, Ldev/whalekit/swipekill/MainActivity;->marg(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    iget-object v1, v0, Ldev/whalekit/swipekill/MainActivity;->root:Landroid/widget/LinearLayout;

    iget-object v2, v0, Ldev/whalekit/swipekill/MainActivity;->diagnostics:Landroid/widget/CheckBox;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v1, v0, Ldev/whalekit/swipekill/MainActivity;->diagnostics:Landroid/widget/CheckBox;

    new-instance v2, Ldev/whalekit/swipekill/MainActivity$$ExternalSyntheticLambda8;

    invoke-direct {v2, v0}, Ldev/whalekit/swipekill/MainActivity$$ExternalSyntheticLambda8;-><init>(Ldev/whalekit/swipekill/MainActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const-string v1, "Hook \u662f\u5426\u52a0\u8f7d\u65e0\u6cd5\u4ec5\u51ed\u6b64\u9875\u9762\u786e\u8ba4\u3002\u8bf7\u5728 LSPosed \u2192 \u65e5\u5fd7\u4e2d\u641c\u7d22 SwipeKill\u3002\u4fee\u6539\u914d\u7f6e\u65e0\u9700\u91cd\u542f\uff1b\u66f4\u65b0 Hook \u4ee3\u7801\u9700\u91cd\u65b0\u52a0\u8f7d\u6a21\u5757\u3002"

    const/16 v2, 0xc

    const v13, -0x8c7c66

    const/4 v14, 0x0

    invoke-virtual {v0, v1, v2, v13, v14}, Ldev/whalekit/swipekill/MainActivity;->txt(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    .local v1, "note":Landroid/widget/TextView;
    iget-object v2, v0, Ldev/whalekit/swipekill/MainActivity;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2, v1, v10}, Ldev/whalekit/swipekill/MainActivity;->marg(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    iget-object v2, v0, Ldev/whalekit/swipekill/MainActivity;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 18
    return-void
.end method

.method confirmClear()V
    .locals 3

    .line 25
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u6e05\u7a7a\u5e94\u7528\u767d\u540d\u5355\uff1f"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u6e05\u7a7a\u540e\uff0c\u5212\u6389\u975e\u7cfb\u7edf\u5e94\u7528\u4efb\u52a1\u65f6\u4f1a\u6309\u89c4\u5219\u7ed3\u675f\u5176\u8fdb\u7a0b\u3002\u6b64\u64cd\u4f5c\u4e0d\u4f1a\u6e05\u9664\u8fdb\u7a0b\u767d\u540d\u5355\u3002"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ldev/whalekit/swipekill/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Ldev/whalekit/swipekill/MainActivity$$ExternalSyntheticLambda1;-><init>(Ldev/whalekit/swipekill/MainActivity;)V

    const-string v2, "\u6e05\u7a7a"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method dp(F)I
    .locals 2
    .param p1, "x"    # F

    .line 29
    invoke-virtual {p0}, Ldev/whalekit/swipekill/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, p1

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method header(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "sub"    # Ljava/lang/String;

    .line 19
    const v0, -0xe8dac6

    const/4 v1, 0x1

    const/16 v2, 0x14

    invoke-virtual {p0, p1, v2, v0, v1}, Ldev/whalekit/swipekill/MainActivity;->txt(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    .local v0, "t":Landroid/widget/TextView;
    iget-object v1, p0, Ldev/whalekit/swipekill/MainActivity;->root:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v1, v0, v2}, Ldev/whalekit/swipekill/MainActivity;->marg(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    iget-object v1, p0, Ldev/whalekit/swipekill/MainActivity;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v1, -0x8c7c66

    const/4 v2, 0x0

    const/16 v3, 0xd

    invoke-virtual {p0, p2, v3, v1, v2}, Ldev/whalekit/swipekill/MainActivity;->txt(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    .local v1, "s":Landroid/widget/TextView;
    iget-object v2, p0, Ldev/whalekit/swipekill/MainActivity;->root:Landroid/widget/LinearLayout;

    const/4 v3, 0x4

    invoke-virtual {p0, v2, v1, v3}, Ldev/whalekit/swipekill/MainActivity;->marg(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    iget-object v2, p0, Ldev/whalekit/swipekill/MainActivity;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$buildUi$0$dev-whalekit-swipekill-MainActivity(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 12
    invoke-virtual {p0}, Ldev/whalekit/swipekill/MainActivity;->confirmClear()V

    return-void
.end method

.method synthetic lambda$buildUi$1$dev-whalekit-swipekill-MainActivity(Landroid/widget/CompoundButton;Z)V
    .locals 0
    .param p1, "v"    # Landroid/widget/CompoundButton;
    .param p2, "on"    # Z

    .line 14
    invoke-virtual {p0}, Ldev/whalekit/swipekill/MainActivity;->renderApps()V

    return-void
.end method

.method synthetic lambda$buildUi$2$dev-whalekit-swipekill-MainActivity(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 16
    invoke-virtual {p0}, Ldev/whalekit/swipekill/MainActivity;->savePrefs()V

    return-void
.end method

.method synthetic lambda$buildUi$3$dev-whalekit-swipekill-MainActivity(Landroid/widget/CompoundButton;Z)V
    .locals 2
    .param p1, "v"    # Landroid/widget/CompoundButton;
    .param p2, "on"    # Z

    .line 17
    iget-object v0, p0, Ldev/whalekit/swipekill/MainActivity;->p:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "diagnostics"

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    invoke-virtual {p0}, Ldev/whalekit/swipekill/MainActivity;->readableLater()V

    if-eqz p2, :cond_0

    const-string v0, "\u8bca\u65ad\u5df2\u5f00\u542f\uff1a\u4fe1\u606f\u4f1a\u5199\u5165 LSPosed \u65e5\u5fd7"

    goto :goto_0

    :cond_0
    const-string v0, "\u8bca\u65ad\u5df2\u5173\u95ed"

    :goto_0
    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$confirmClear$8$dev-whalekit-swipekill-MainActivity(Landroid/content/DialogInterface;I)V
    .locals 1
    .param p1, "d"    # Landroid/content/DialogInterface;
    .param p2, "w"    # I

    .line 25
    iget-object v0, p0, Ldev/whalekit/swipekill/MainActivity;->selected:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    invoke-virtual {p0}, Ldev/whalekit/swipekill/MainActivity;->persistApps()V

    invoke-virtual {p0}, Ldev/whalekit/swipekill/MainActivity;->renderApps()V

    return-void
.end method

.method synthetic lambda$renderApps$6$dev-whalekit-swipekill-MainActivity(Ljava/lang/String;Landroid/widget/CompoundButton;Z)V
    .locals 1
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "button"    # Landroid/widget/CompoundButton;
    .param p3, "on"    # Z

    .line 22
    iget-object v0, p0, Ldev/whalekit/swipekill/MainActivity;->selected:Ljava/util/HashSet;

    if-eqz p3, :cond_0

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    :goto_0
    invoke-virtual {p0}, Ldev/whalekit/swipekill/MainActivity;->persistApps()V

    invoke-virtual {p0}, Ldev/whalekit/swipekill/MainActivity;->updateSelected()V

    return-void
.end method

.method synthetic lambda$savePrefs$9$dev-whalekit-swipekill-MainActivity()V
    .locals 2

    .line 26
    iget-object v0, p0, Ldev/whalekit/swipekill/MainActivity;->saveButton:Landroid/widget/Button;

    const-string v1, "\u4fdd\u5b58\u8fdb\u7a0b\u767d\u540d\u5355"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method loadApps()V
    .locals 6

    .line 20
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Ldev/whalekit/swipekill/MainActivity;->apps:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {p0}, Ldev/whalekit/swipekill/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .local v1, "pm":Landroid/content/pm/PackageManager;
    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManager;->getInstalledPackages(I)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/PackageInfo;

    .local v3, "pi":Landroid/content/pm/PackageInfo;
    iget-object v4, v3, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .local v4, "ai":Landroid/content/pm/ApplicationInfo;
    if-eqz v4, :cond_0

    iget v5, v4, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit16 v5, v5, 0x81

    if-nez v5, :cond_0

    iget-object v5, p0, Ldev/whalekit/swipekill/MainActivity;->apps:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .end local v3    # "pi":Landroid/content/pm/PackageInfo;
    .end local v4    # "ai":Landroid/content/pm/ApplicationInfo;
    :cond_1
    iget-object v2, p0, Ldev/whalekit/swipekill/MainActivity;->totalLabel:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5df2\u5b89\u88c5\u7684\u975e\u7cfb\u7edf\u5e94\u7528\uff1a"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Ldev/whalekit/swipekill/MainActivity;->apps:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Ldev/whalekit/swipekill/MainActivity;->renderApps()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local v1    # "pm":Landroid/content/pm/PackageManager;
    goto :goto_1

    :catchall_0
    move-exception v1

    .local v1, "t":Ljava/lang/Throwable;
    iget-object v2, p0, Ldev/whalekit/swipekill/MainActivity;->appList:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    iget-object v2, p0, Ldev/whalekit/swipekill/MainActivity;->appList:Landroid/widget/LinearLayout;

    const/16 v3, 0xe

    const v4, -0x8c7c66

    const-string v5, "\u8bfb\u53d6\u5e94\u7528\u5217\u8868\u5931\u8d25"

    invoke-virtual {p0, v5, v3, v4, v0}, Ldev/whalekit/swipekill/MainActivity;->txt(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .end local v1    # "t":Ljava/lang/Throwable;
    :goto_1
    return-void
.end method

.method lp(II)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3
    .param p1, "w"    # I
    .param p2, "h"    # I

    .line 29
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    if-gez p1, :cond_0

    move v1, p1

    goto :goto_0

    :cond_0
    int-to-float v1, p1

    invoke-virtual {p0, v1}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v1

    :goto_0
    if-gez p2, :cond_1

    move v2, p2

    goto :goto_1

    :cond_1
    int-to-float v2, p2

    invoke-virtual {p0, v2}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v2

    :goto_1
    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method makePrefsReadable()V
    .locals 5

    .line 28
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Ldev/whalekit/swipekill/MainActivity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .local v0, "d":Ljava/io/File;
    new-instance v1, Ljava/io/File;

    const-string v2, "shared_prefs"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .local v1, "dir":Ljava/io/File;
    new-instance v2, Ljava/io/File;

    const-string v3, "swipekill.xml"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .local v2, "f":Ljava/io/File;
    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-virtual {v0, v4, v3}, Ljava/io/File;->setExecutable(ZZ)Z

    invoke-virtual {v1, v4, v3}, Ljava/io/File;->setExecutable(ZZ)Z

    invoke-virtual {v2, v4, v3}, Ljava/io/File;->setReadable(ZZ)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .end local v0    # "d":Ljava/io/File;
    .end local v1    # "dir":Ljava/io/File;
    .end local v2    # "f":Ljava/io/File;
    :catchall_0
    move-exception v0

    :goto_0
    return-void
.end method

.method marg(Landroid/widget/LinearLayout;Landroid/view/View;I)V
    .locals 2
    .param p1, "parent"    # Landroid/widget/LinearLayout;
    .param p2, "v"    # Landroid/view/View;
    .param p3, "top"    # I

    .line 29
    const/4 v0, -0x1

    const/4 v1, -0x2

    invoke-virtual {p0, v0, v1}, Ldev/whalekit/swipekill/MainActivity;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    .local v0, "x":Landroid/widget/LinearLayout$LayoutParams;
    int-to-float v1, p3

    invoke-virtual {p0, v1}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {p2, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 4
    .param p1, "b"    # Landroid/os/Bundle;

    .line 8
    const-string v0, "swipekill"

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Ldev/whalekit/swipekill/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    const v2, -0xd0904

    invoke-virtual {v1, v2}, Landroid/view/Window;->setStatusBarColor(I)V

    invoke-virtual {p0}, Ldev/whalekit/swipekill/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/Window;->setNavigationBarColor(I)V

    invoke-virtual {p0}, Ldev/whalekit/swipekill/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x2010

    invoke-virtual {v1, v2}, Landroid/view/View;->setSystemUiVisibility(I)V

    const/4 v1, 0x1

    :try_start_0
    invoke-virtual {p0, v0, v1}, Ldev/whalekit/swipekill/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, p0, Ldev/whalekit/swipekill/MainActivity;->p:Landroid/content/SharedPreferences;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .local v1, "t":Ljava/lang/Throwable;
    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2}, Ldev/whalekit/swipekill/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Ldev/whalekit/swipekill/MainActivity;->p:Landroid/content/SharedPreferences;

    .end local v1    # "t":Ljava/lang/Throwable;
    :goto_0
    iget-object v0, p0, Ldev/whalekit/swipekill/MainActivity;->p:Landroid/content/SharedPreferences;
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "config_ready"
    const/4 v2, 0x1
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    invoke-virtual {p0}, Ldev/whalekit/swipekill/MainActivity;->readableLater()V
    iget-object v0, p0, Ldev/whalekit/swipekill/MainActivity;->selected:Ljava/util/HashSet;

    iget-object v1, p0, Ldev/whalekit/swipekill/MainActivity;->p:Landroid/content/SharedPreferences;

    const-string v2, "apps"

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {p0}, Ldev/whalekit/swipekill/MainActivity;->buildUi()V

    invoke-virtual {p0}, Ldev/whalekit/swipekill/MainActivity;->applyLightSystemBars()V

    invoke-virtual {p0}, Ldev/whalekit/swipekill/MainActivity;->loadApps()V

    return-void
.end method

.method persistApps()V
    .locals 3

    .line 24
    iget-object v0, p0, Ldev/whalekit/swipekill/MainActivity;->p:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/util/HashSet;

    iget-object v2, p0, Ldev/whalekit/swipekill/MainActivity;->selected:Ljava/util/HashSet;

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    const-string v2, "apps"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    invoke-virtual {p0}, Ldev/whalekit/swipekill/MainActivity;->readableLater()V

    return-void
.end method

.method readableLater()V
    .locals 4

    .line 28
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Ldev/whalekit/swipekill/MainActivity$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0}, Ldev/whalekit/swipekill/MainActivity$$ExternalSyntheticLambda10;-><init>(Ldev/whalekit/swipekill/MainActivity;)V

    const-wide/16 v2, 0x15e

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method renderApps()V
    .locals 16

    .line 21
    move-object/from16 v1, p0

    iget-object v0, v1, Ldev/whalekit/swipekill/MainActivity;->appList:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_a

    iget-object v0, v1, Ldev/whalekit/swipekill/MainActivity;->apps:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    goto/16 :goto_8

    :cond_0
    iget-object v0, v1, Ldev/whalekit/swipekill/MainActivity;->appList:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    invoke-virtual/range {p0 .. p0}, Ldev/whalekit/swipekill/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .local v2, "pm":Landroid/content/pm/PackageManager;
    iget-object v0, v1, Ldev/whalekit/swipekill/MainActivity;->search:Landroid/widget/EditText;

    if-nez v0, :cond_1

    const-string v0, ""

    goto :goto_0

    :cond_1
    iget-object v0, v1, Ldev/whalekit/swipekill/MainActivity;->search:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    move-object v3, v0

    .local v3, "q":Ljava/lang/String;
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v4, v0

    .local v4, "view":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    iget-object v0, v1, Ldev/whalekit/swipekill/MainActivity;->apps:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/PackageInfo;

    .local v5, "pi":Landroid/content/pm/PackageInfo;
    iget-object v6, v5, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .local v6, "pkg":Ljava/lang/String;
    iget-object v7, v5, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v7, v2}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .local v7, "name":Ljava/lang/String;
    iget-object v8, v1, Ldev/whalekit/swipekill/MainActivity;->protectedOnly:Landroid/widget/CheckBox;

    if-eqz v8, :cond_2

    iget-object v8, v1, Ldev/whalekit/swipekill/MainActivity;->protectedOnly:Landroid/widget/CheckBox;

    invoke-virtual {v8}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v8

    if-eqz v8, :cond_2

    iget-object v8, v1, Ldev/whalekit/swipekill/MainActivity;->selected:Ljava/util/HashSet;

    invoke-virtual {v8, v6}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_2

    :goto_2
    goto :goto_1

    :cond_2
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_3

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_3

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .end local v5    # "pi":Landroid/content/pm/PackageInfo;
    .end local v6    # "pkg":Ljava/lang/String;
    .end local v7    # "name":Ljava/lang/String;
    :cond_4
    iget-object v0, v1, Ldev/whalekit/swipekill/MainActivity;->sortSpinner:Landroid/widget/Spinner;

    const/4 v5, 0x1

    if-eqz v0, :cond_5

    iget-object v0, v1, Ldev/whalekit/swipekill/MainActivity;->sortSpinner:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    if-ne v0, v5, :cond_5

    new-instance v0, Ldev/whalekit/swipekill/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Ldev/whalekit/swipekill/MainActivity$$ExternalSyntheticLambda0;-><init>()V

    goto :goto_3

    :cond_5
    new-instance v0, Ldev/whalekit/swipekill/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, v2}, Ldev/whalekit/swipekill/MainActivity$$ExternalSyntheticLambda2;-><init>(Landroid/content/pm/PackageManager;)V

    :goto_3
    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    .line 22
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, v1, Ldev/whalekit/swipekill/MainActivity;->appList:Landroid/widget/LinearLayout;

    iget-object v5, v1, Ldev/whalekit/swipekill/MainActivity;->emptyLabel:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :goto_4
    invoke-virtual/range {p0 .. p0}, Ldev/whalekit/swipekill/MainActivity;->updateSelected()V

    return-void

    :cond_6
    const/4 v0, 0x0

    move v6, v0

    .local v6, "i":I
    :goto_5
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v6, v0, :cond_9

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Landroid/content/pm/PackageInfo;

    .local v7, "pi":Landroid/content/pm/PackageInfo;
    iget-object v8, v7, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .local v8, "pkg":Ljava/lang/String;
    iget-object v0, v7, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v0, v2}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    .local v9, "name":Ljava/lang/String;
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v10, v0

    .local v10, "r":Landroid/widget/LinearLayout;
    const/16 v11, 0x10

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v0, 0x41000000    # 8.0f

    invoke-virtual {v1, v0}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v12

    const/high16 v13, 0x40400000    # 3.0f

    invoke-virtual {v1, v13}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v14

    invoke-virtual {v1, v0}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v0

    invoke-virtual {v1, v13}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v13

    invoke-virtual {v10, v12, v14, v0, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v0, Landroid/widget/CheckBox;

    invoke-direct {v0, v1}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    move-object v12, v0

    .local v12, "cb":Landroid/widget/CheckBox;
    iget-object v0, v1, Ldev/whalekit/swipekill/MainActivity;->selected:Ljava/util/HashSet;

    invoke-virtual {v0, v8}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const v0, -0xe98201    # -2.000384E38f

    goto :goto_6

    :cond_7
    const v0, -0x8c7c66

    :goto_6
    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/widget/CheckBox;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    iget-object v0, v1, Ldev/whalekit/swipekill/MainActivity;->selected:Ljava/util/HashSet;

    invoke-virtual {v0, v8}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {v12, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    const/16 v0, 0x2a

    const/16 v14, 0x30

    invoke-virtual {v1, v0, v14}, Ldev/whalekit/swipekill/MainActivity;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v10, v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :try_start_0
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .local v0, "icon":Landroid/widget/ImageView;
    iget-object v14, v7, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v14, v2}, Landroid/content/pm/ApplicationInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v14

    invoke-virtual {v0, v14}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const/16 v14, 0x24

    invoke-virtual {v1, v14, v14}, Ldev/whalekit/swipekill/MainActivity;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    .local v14, "ip":Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v15, 0x41200000    # 10.0f

    invoke-virtual {v1, v15}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v15

    iput v15, v14, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v10, v0, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local v0    # "icon":Landroid/widget/ImageView;
    .end local v14    # "ip":Landroid/widget/LinearLayout$LayoutParams;
    goto :goto_7

    :catchall_0
    move-exception v0

    :goto_7
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .local v0, "names":Landroid/widget/LinearLayout;
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x42580000    # 54.0f

    invoke-virtual {v1, v14}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v14

    const/high16 v15, 0x3f800000    # 1.0f

    const/4 v13, 0x0

    invoke-direct {v11, v13, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v0, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v11, 0xe

    const v14, -0xe8dac6

    invoke-virtual {v1, v9, v11, v14, v5}, Ldev/whalekit/swipekill/MainActivity;->txt(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v11

    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v11, 0xb

    const v14, -0x8c7c66

    invoke-virtual {v1, v8, v11, v14, v13}, Ldev/whalekit/swipekill/MainActivity;->txt(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v11

    .local v11, "pkgText":Landroid/widget/TextView;
    invoke-virtual {v11, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v13, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v13, v1, Ldev/whalekit/swipekill/MainActivity;->appList:Landroid/widget/LinearLayout;

    invoke-virtual {v13, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v13

    sub-int/2addr v13, v5

    if-ge v6, v13, :cond_8

    new-instance v13, Landroid/view/View;

    invoke-direct {v13, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .local v13, "d":Landroid/view/View;
    const v14, -0x18120b

    invoke-virtual {v13, v14}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object v14, v1, Ldev/whalekit/swipekill/MainActivity;->appList:Landroid/widget/LinearLayout;

    const/4 v15, -0x1

    invoke-virtual {v1, v15, v5}, Ldev/whalekit/swipekill/MainActivity;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v15

    invoke-virtual {v14, v13, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .end local v13    # "d":Landroid/view/View;
    :cond_8
    new-instance v13, Ldev/whalekit/swipekill/MainActivity$$ExternalSyntheticLambda3;

    invoke-direct {v13, v1, v8}, Ldev/whalekit/swipekill/MainActivity$$ExternalSyntheticLambda3;-><init>(Ldev/whalekit/swipekill/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v12, v13}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    new-instance v13, Ldev/whalekit/swipekill/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {v13, v12}, Ldev/whalekit/swipekill/MainActivity$$ExternalSyntheticLambda4;-><init>(Landroid/widget/CheckBox;)V

    invoke-virtual {v10, v13}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .end local v0    # "names":Landroid/widget/LinearLayout;
    .end local v7    # "pi":Landroid/content/pm/PackageInfo;
    .end local v8    # "pkg":Ljava/lang/String;
    .end local v9    # "name":Ljava/lang/String;
    .end local v10    # "r":Landroid/widget/LinearLayout;
    .end local v11    # "pkgText":Landroid/widget/TextView;
    .end local v12    # "cb":Landroid/widget/CheckBox;
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_5

    .end local v6    # "i":I
    :cond_9
    goto/16 :goto_4

    .line 21
    .end local v2    # "pm":Landroid/content/pm/PackageManager;
    .end local v3    # "q":Ljava/lang/String;
    .end local v4    # "view":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    :cond_a
    :goto_8
    return-void
.end method

.method round(II)Landroid/graphics/drawable/GradientDrawable;
    .locals 2
    .param p1, "c"    # I
    .param p2, "r"    # I

    .line 29
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .local v0, "d":Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float v1, p2

    invoke-virtual {p0, v1}, Ldev/whalekit/swipekill/MainActivity;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method savePrefs()V
    .locals 10

    .line 26
    iget-object v0, p0, Ldev/whalekit/swipekill/MainActivity;->proc:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .local v0, "raw":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .local v1, "cleaned":Ljava/lang/StringBuilder;
    const-string v2, "\\r?\\n"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .local v2, "lines":[Ljava/lang/String;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    array-length v4, v2

    const/4 v5, 0x0

    if-ge v3, v4, :cond_4

    aget-object v4, v2, v3

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .local v4, "line":Ljava/lang/String;
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_0

    goto :goto_1

    :cond_0
    const-string v6, ":"

    const/4 v7, 0x2

    invoke-virtual {v4, v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v6

    .local v6, "pair":[Ljava/lang/String;
    array-length v8, v6

    if-ne v8, v7, :cond_3

    aget-object v7, v6, v5

    invoke-virtual {p0, v7}, Ldev/whalekit/swipekill/MainActivity;->validPackage(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    aget-object v7, v6, v5

    const/4 v8, 0x1

    aget-object v9, v6, v8

    invoke-virtual {p0, v7, v9}, Ldev/whalekit/swipekill/MainActivity;->validProcess(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_1

    goto :goto_2

    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    if-lez v7, :cond_2

    const/16 v7, 0xa

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_2
    aget-object v5, v6, v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v7, 0x3a

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    aget-object v7, v6, v8

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .end local v4    # "line":Ljava/lang/String;
    .end local v6    # "pair":[Ljava/lang/String;
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .restart local v4    # "line":Ljava/lang/String;
    .restart local v6    # "pair":[Ljava/lang/String;
    :cond_3
    :goto_2
    iget-object v5, p0, Ldev/whalekit/swipekill/MainActivity;->proc:Landroid/widget/EditText;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u7b2c "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    add-int/lit8 v8, v3, 0x1

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " \u884c\u683c\u5f0f\u9519\u8bef\u3002\u793a\u4f8b\uff1acom.example.app:worker"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    iget-object v5, p0, Ldev/whalekit/swipekill/MainActivity;->proc:Landroid/widget/EditText;

    invoke-virtual {v5}, Landroid/widget/EditText;->requestFocus()Z

    return-void

    .end local v3    # "i":I
    .end local v4    # "line":Ljava/lang/String;
    .end local v6    # "pair":[Ljava/lang/String;
    :cond_4
    iget-object v3, p0, Ldev/whalekit/swipekill/MainActivity;->p:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "procs"

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v3, v4, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    iget-object v4, p0, Ldev/whalekit/swipekill/MainActivity;->diagnostics:Landroid/widget/CheckBox;

    invoke-virtual {v4}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v4

    const-string v6, "diagnostics"

    invoke-interface {v3, v6, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    invoke-virtual {p0}, Ldev/whalekit/swipekill/MainActivity;->readableLater()V

    const-string v3, "input_method"

    invoke-virtual {p0, v3}, Ldev/whalekit/swipekill/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/inputmethod/InputMethodManager;

    iget-object v4, p0, Ldev/whalekit/swipekill/MainActivity;->proc:Landroid/widget/EditText;

    invoke-virtual {v4}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v4

    invoke-virtual {v3, v4, v5}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    iget-object v3, p0, Ldev/whalekit/swipekill/MainActivity;->saveButton:Landroid/widget/Button;

    const-string v4, "\u5df2\u4fdd\u5b58 \u2713"

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    new-instance v3, Landroid/os/Handler;

    invoke-direct {v3}, Landroid/os/Handler;-><init>()V

    new-instance v4, Ldev/whalekit/swipekill/MainActivity$$ExternalSyntheticLambda9;

    invoke-direct {v4, p0}, Ldev/whalekit/swipekill/MainActivity$$ExternalSyntheticLambda9;-><init>(Ldev/whalekit/swipekill/MainActivity;)V

    const-wide/16 v5, 0x578

    invoke-virtual {v3, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method txt(Ljava/lang/String;IIZ)Landroid/widget/TextView;
    .locals 3
    .param p1, "s"    # Ljava/lang/String;
    .param p2, "size"    # I
    .param p3, "color"    # I
    .param p4, "bold"    # Z

    .line 29
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .local v0, "t":Landroid/widget/TextView;
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float v1, p2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p4, :cond_0

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    :cond_0
    return-object v0
.end method

.method updateSelected()V
    .locals 3

    .line 23
    iget-object v0, p0, Ldev/whalekit/swipekill/MainActivity;->selectedLabel:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldev/whalekit/swipekill/MainActivity;->selectedLabel:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u4fdd\u62a4 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Ldev/whalekit/swipekill/MainActivity;->selected:Ljava/util/HashSet;

    invoke-virtual {v2}, Ljava/util/HashSet;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u4e2a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method validPackage(Ljava/lang/String;)Z
    .locals 1
    .param p1, "s"    # Ljava/lang/String;

    .line 27
    const-string v0, "[A-Za-z_][A-Za-z0-9_]*(\\.[A-Za-z_][A-Za-z0-9_]*)+"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method validProcess(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 4
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "s"    # Ljava/lang/String;

    .line 27
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    const-string v0, " "

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "/"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ":"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v3, v2

    if-le v0, v3, :cond_2

    :cond_1
    move v1, v2

    :cond_2
    :goto_0
    return v1
.end method
