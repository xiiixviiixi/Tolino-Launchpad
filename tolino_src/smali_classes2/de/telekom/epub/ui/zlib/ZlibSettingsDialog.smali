.class final Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;
.super Ljava/lang/Object;
.source "ZlibSettingsDialog.java"


# static fields
.field private static final POINTER_RIGHT_PX:I = 0x11

.field private static final POINTER_WIDTH_PX:I = 0x1b

.field private static final POPUP_WIDTH_PX:I = 0x118

.field private static final TAG:Ljava/lang/String; = "TOLINO_ZLIB"


# instance fields
.field private final activity:Landroid/app/Activity;

.field private final onChanged:Ljava/lang/Runnable;

.field private popup:Landroid/widget/PopupWindow;

.field private rootView:Landroid/view/View;


# direct methods
.method private constructor <init>(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .registers 3

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->activity:Landroid/app/Activity;

    .line 33
    iput-object p2, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->onChanged:Ljava/lang/Runnable;

    .line 34
    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;)Landroid/app/Activity;
    .registers 1

    .line 20
    iget-object p0, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;)V
    .registers 1

    .line 20
    invoke-direct {p0}, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->dismiss()V

    return-void
.end method

.method static synthetic access$202(Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;Landroid/view/View;)Landroid/view/View;
    .registers 2

    .line 20
    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->rootView:Landroid/view/View;

    return-object p1
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;)Ljava/lang/Runnable;
    .registers 1

    .line 20
    iget-object p0, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->onChanged:Ljava/lang/Runnable;

    return-object p0
.end method

.method private dismiss()V
    .registers 2

    .line 123
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->popup:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_9

    .line 125
    :try_start_4
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_8

    .line 126
    return-void

    .line 127
    :catchall_8
    move-exception v0

    .line 130
    :cond_9
    return-void
.end method

.method private open()V
    .registers 10

    .line 42
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->activity:Landroid/app/Activity;

    const-string v1, "dialog_zlib_settings"

    const-string v2, "layout"

    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/zlib/ZlibUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 43
    if-nez v0, :cond_d

    return-void

    .line 44
    :cond_d
    iget-object v1, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->activity:Landroid/app/Activity;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    new-instance v2, Landroid/widget/FrameLayout;

    iget-object v3, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->activity:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->rootView:Landroid/view/View;

    .line 46
    iget-object v1, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->activity:Landroid/app/Activity;

    .line 47
    const-string v2, "zlib_settings_email"

    invoke-static {v1, v2}, Lde/telekom/epub/ui/zlib/ZlibUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    .line 46
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 48
    iget-object v1, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->rootView:Landroid/view/View;

    iget-object v2, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->activity:Landroid/app/Activity;

    .line 49
    const-string v4, "zlib_settings_signout"

    invoke-static {v2, v4}, Lde/telekom/epub/ui/zlib/ZlibUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    .line 48
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 51
    iget-object v2, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->activity:Landroid/app/Activity;

    invoke-static {v2}, Lde/telekom/epub/ui/zlib/ZlibPrefs;->isSignedIn(Landroid/content/Context;)Z

    move-result v2

    .line 52
    iget-object v4, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->activity:Landroid/app/Activity;

    invoke-static {v4}, Lde/telekom/epub/ui/zlib/ZlibPrefs;->email(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    .line 53
    if-eqz v0, :cond_5e

    .line 54
    if-eqz v2, :cond_59

    .line 55
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_56

    goto :goto_5b

    :cond_56
    const-string v4, "Signed in"

    goto :goto_5b

    .line 56
    :cond_59
    const-string v4, "Not signed in"

    .line 54
    :goto_5b
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 58
    :cond_5e
    const/16 v0, 0x8

    if-eqz v1, :cond_73

    .line 59
    if-eqz v2, :cond_66

    const/4 v4, 0x0

    goto :goto_68

    :cond_66
    const/16 v4, 0x8

    :goto_68
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 60
    new-instance v4, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog$1;

    invoke-direct {v4, p0}, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog$1;-><init>(Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;)V

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 68
    :cond_73
    if-nez v2, :cond_7a

    .line 70
    if-eqz v1, :cond_7a

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 73
    :cond_7a
    new-instance v1, Landroid/widget/PopupWindow;

    iget-object v2, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->rootView:Landroid/view/View;

    const/4 v4, -0x2

    const/16 v5, 0x118

    const/4 v6, 0x1

    invoke-direct {v1, v2, v5, v4, v6}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;IIZ)V

    iput-object v1, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->popup:Landroid/widget/PopupWindow;

    .line 76
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 77
    iget-object v1, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->popup:Landroid/widget/PopupWindow;

    invoke-virtual {v1, v6}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 78
    iget-object v1, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->popup:Landroid/widget/PopupWindow;

    invoke-virtual {v1, v6}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    .line 79
    iget-object v1, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->popup:Landroid/widget/PopupWindow;

    new-instance v2, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog$2;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog$2;-><init>(Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;)V

    invoke-virtual {v1, v2}, Landroid/widget/PopupWindow;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    .line 95
    iget-object v1, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->activity:Landroid/app/Activity;

    const-string v2, "zlib_settings"

    invoke-static {v1, v2}, Lde/telekom/epub/ui/zlib/ZlibUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 98
    if-eqz v1, :cond_e3

    .line 99
    const/4 v2, 0x2

    new-array v4, v2, [I

    .line 100
    invoke-virtual {v1, v4}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 101
    aget v7, v4, v3

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v8

    div-int/2addr v8, v2

    add-int/2addr v7, v8

    .line 102
    nop

    .line 104
    add-int/lit16 v7, v7, -0xfa

    .line 105
    aget v2, v4, v6

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    add-int/2addr v2, v1

    add-int/lit8 v2, v2, -0xc

    .line 106
    iget-object v1, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 107
    add-int/lit16 v4, v7, 0x118

    sub-int/2addr v1, v0

    if-le v4, v1, :cond_de

    add-int/lit16 v7, v1, -0x118

    .line 108
    :cond_de
    if-ge v7, v0, :cond_e1

    goto :goto_e2

    :cond_e1
    move v0, v7

    .line 109
    :goto_e2
    goto :goto_e6

    .line 110
    :cond_e3
    nop

    .line 111
    const/4 v0, 0x0

    const/4 v2, 0x0

    .line 114
    :goto_e6
    :try_start_e6
    iget-object v1, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->popup:Landroid/widget/PopupWindow;

    iget-object v4, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->activity:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v4

    const/16 v5, 0x33

    invoke-virtual {v1, v4, v5, v0, v2}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    .line 116
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->rootView:Landroid/view/View;

    if-eqz v0, :cond_fe

    invoke-static {v0, v3}, Lde/telekom/epub/ui/zlib/ZlibUi;->fullRefresh(Landroid/view/View;Z)V
    :try_end_fe
    .catchall {:try_start_e6 .. :try_end_fe} :catchall_ff

    .line 119
    :cond_fe
    goto :goto_118

    .line 117
    :catchall_ff
    move-exception v0

    .line 118
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "profile dropdown failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_ZLIB"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    :goto_118
    return-void
.end method

.method static show(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .registers 3

    .line 37
    if-eqz p0, :cond_12

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_12

    .line 38
    :cond_9
    new-instance v0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;)V

    invoke-direct {v0}, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog;->open()V

    .line 39
    return-void

    .line 37
    :cond_12
    :goto_12
    return-void
.end method
