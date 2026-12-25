.class final Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;
.super Ljava/lang/Object;
.source "HardcoverSettingsDialog.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "TOLINO_HARDCOVER"


# instance fields
.field private final activity:Landroid/app/Activity;

.field private autoSyncButton:Landroid/widget/TextView;

.field private busy:Z

.field private dialog:Landroid/app/Dialog;

.field private privacyButton:Landroid/widget/TextView;

.field private rootView:Landroid/view/View;

.field private syncDesc:Landroid/widget/TextView;

.field private syncNowButton:Landroid/widget/TextView;

.field private unreadButton:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Landroid/app/Activity;)V
    .registers 3

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    const/4 v0, 0x0

    iput-boolean v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->busy:Z

    .line 35
    iput-object p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->activity:Landroid/app/Activity;

    .line 36
    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;)V
    .registers 1

    .line 21
    invoke-direct {p0}, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->dismiss()V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;)Landroid/app/Activity;
    .registers 1

    .line 21
    iget-object p0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;)V
    .registers 1

    .line 21
    invoke-direct {p0}, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->updateUi()V

    return-void
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;)V
    .registers 1

    .line 21
    invoke-direct {p0}, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->startSync()V

    return-void
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;)Landroid/view/View;
    .registers 1

    .line 21
    iget-object p0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->rootView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$402(Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;Landroid/view/View;)Landroid/view/View;
    .registers 2

    .line 21
    iput-object p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->rootView:Landroid/view/View;

    return-object p1
.end method

.method static synthetic access$502(Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;Z)Z
    .registers 2

    .line 21
    iput-boolean p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->busy:Z

    return p1
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;)Landroid/widget/TextView;
    .registers 1

    .line 21
    iget-object p0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->syncNowButton:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;)Landroid/widget/TextView;
    .registers 1

    .line 21
    iget-object p0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->syncDesc:Landroid/widget/TextView;

    return-object p0
.end method

.method private dismiss()V
    .registers 2

    .line 209
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->dialog:Landroid/app/Dialog;

    if-eqz v0, :cond_9

    .line 211
    :try_start_4
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_8

    .line 213
    goto :goto_9

    .line 212
    :catchall_8
    move-exception v0

    .line 215
    :cond_9
    :goto_9
    return-void
.end method

.method private open()V
    .registers 5

    .line 44
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->activity:Landroid/app/Activity;

    const-string v1, "dialog_hardcover_settings"

    const-string v2, "layout"

    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/hardcover/HardcoverUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 45
    if-nez v0, :cond_d

    return-void

    .line 46
    :cond_d
    iget-object v1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->activity:Landroid/app/Activity;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->rootView:Landroid/view/View;

    .line 47
    iget-object v1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->activity:Landroid/app/Activity;

    .line 48
    const-string v2, "hardcover_settings_account"

    invoke-static {v1, v2}, Lde/telekom/epub/ui/hardcover/HardcoverUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    .line 47
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 49
    iget-object v1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->rootView:Landroid/view/View;

    iget-object v2, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->activity:Landroid/app/Activity;

    .line 50
    const-string v3, "hardcover_settings_auto_sync"

    invoke-static {v2, v3}, Lde/telekom/epub/ui/hardcover/HardcoverUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    .line 49
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->autoSyncButton:Landroid/widget/TextView;

    .line 51
    iget-object v1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->rootView:Landroid/view/View;

    iget-object v2, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->activity:Landroid/app/Activity;

    .line 52
    const-string v3, "hardcover_settings_unread"

    invoke-static {v2, v3}, Lde/telekom/epub/ui/hardcover/HardcoverUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    .line 51
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->unreadButton:Landroid/widget/TextView;

    .line 53
    iget-object v1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->rootView:Landroid/view/View;

    iget-object v2, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->activity:Landroid/app/Activity;

    .line 54
    const-string v3, "hardcover_settings_privacy"

    invoke-static {v2, v3}, Lde/telekom/epub/ui/hardcover/HardcoverUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    .line 53
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->privacyButton:Landroid/widget/TextView;

    .line 55
    iget-object v1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->rootView:Landroid/view/View;

    iget-object v2, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->activity:Landroid/app/Activity;

    .line 56
    const-string v3, "hardcover_settings_sync_desc"

    invoke-static {v2, v3}, Lde/telekom/epub/ui/hardcover/HardcoverUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    .line 55
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->syncDesc:Landroid/widget/TextView;

    .line 57
    iget-object v1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->rootView:Landroid/view/View;

    iget-object v2, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->activity:Landroid/app/Activity;

    .line 58
    const-string v3, "hardcover_settings_sync_now"

    invoke-static {v2, v3}, Lde/telekom/epub/ui/hardcover/HardcoverUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    .line 57
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->syncNowButton:Landroid/widget/TextView;

    .line 60
    iget-object v1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->activity:Landroid/app/Activity;

    invoke-static {v1}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->username(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 61
    if-eqz v0, :cond_a9

    .line 62
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Signed in as "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 63
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_9c

    goto :goto_9e

    :cond_9c
    const-string v1, "Hardcover account"

    :goto_9e
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 62
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 65
    :cond_a9
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->rootView:Landroid/view/View;

    iget-object v1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->activity:Landroid/app/Activity;

    const-string v2, "hardcover_settings_close"

    invoke-static {v1, v2}, Lde/telekom/epub/ui/hardcover/HardcoverUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 66
    if-eqz v0, :cond_c1

    .line 67
    new-instance v1, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$1;-><init>(Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 74
    :cond_c1
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->autoSyncButton:Landroid/widget/TextView;

    if-eqz v0, :cond_cd

    .line 75
    new-instance v1, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$2;-><init>(Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 83
    :cond_cd
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->unreadButton:Landroid/widget/TextView;

    if-eqz v0, :cond_d9

    .line 84
    new-instance v1, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$3;-><init>(Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 92
    :cond_d9
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->privacyButton:Landroid/widget/TextView;

    if-eqz v0, :cond_e5

    .line 93
    new-instance v1, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$4;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$4;-><init>(Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 103
    :cond_e5
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->syncNowButton:Landroid/widget/TextView;

    if-eqz v0, :cond_f1

    .line 104
    new-instance v1, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$5;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$5;-><init>(Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 112
    :cond_f1
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->activity:Landroid/app/Activity;

    const v2, 0x1030073

    invoke-direct {v0, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->dialog:Landroid/app/Dialog;

    .line 113
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 114
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->dialog:Landroid/app/Dialog;

    iget-object v2, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->rootView:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 115
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 116
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->dialog:Landroid/app/Dialog;

    new-instance v1, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$6;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$6;-><init>(Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 123
    :try_start_117
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 124
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 125
    if-eqz v0, :cond_132

    .line 126
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 127
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/view/Window;->setGravity(I)V

    .line 129
    :cond_132
    invoke-direct {p0}, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->relayout()V
    :try_end_135
    .catchall {:try_start_117 .. :try_end_135} :catchall_136

    .line 132
    goto :goto_14f

    .line 130
    :catchall_136
    move-exception v0

    .line 131
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "settings dialog failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_HARDCOVER"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 133
    :goto_14f
    invoke-direct {p0}, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->updateUi()V

    .line 134
    return-void
.end method

.method private relayout()V
    .registers 6

    .line 137
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->dialog:Landroid/app/Dialog;

    if-nez v0, :cond_5

    return-void

    .line 138
    :cond_5
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 139
    if-nez v0, :cond_c

    return-void

    .line 140
    :cond_c
    iget-object v1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iget-object v2, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->activity:Landroid/app/Activity;

    .line 141
    const/high16 v3, 0x42200000    # 40.0f

    invoke-static {v2, v3}, Lde/telekom/epub/ui/hardcover/HardcoverUi;->px(Landroid/content/Context;F)I

    move-result v2

    sub-int/2addr v1, v2

    .line 142
    iget-object v2, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->activity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 144
    :try_start_2d
    new-instance v3, Landroid/util/DisplayMetrics;

    invoke-direct {v3}, Landroid/util/DisplayMetrics;-><init>()V

    .line 145
    iget-object v4, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->activity:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v4

    invoke-interface {v4}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 146
    iget v4, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    if-le v4, v2, :cond_45

    iget v2, v3, Landroid/util/DisplayMetrics;->heightPixels:I
    :try_end_45
    .catchall {:try_start_2d .. :try_end_45} :catchall_46

    .line 148
    :cond_45
    goto :goto_47

    .line 147
    :catchall_46
    move-exception v3

    .line 149
    :goto_47
    int-to-float v2, v2

    const v3, 0x3f4ccccd    # 0.8f

    mul-float v2, v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/view/Window;->setLayout(II)V

    .line 150
    return-void
.end method

.method static show(Landroid/app/Activity;)V
    .registers 2

    .line 39
    if-eqz p0, :cond_12

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_12

    .line 40
    :cond_9
    new-instance v0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;-><init>(Landroid/app/Activity;)V

    invoke-direct {v0}, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->open()V

    .line 41
    return-void

    .line 39
    :cond_12
    :goto_12
    return-void
.end method

.method private startSync()V
    .registers 4

    .line 183
    iget-boolean v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->busy:Z

    if-nez v0, :cond_4c

    invoke-static {}, Lde/telekom/epub/ui/hardcover/HardcoverSync;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_4c

    .line 184
    :cond_b
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->isLoggedIn(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1d

    .line 185
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->syncDesc:Landroid/widget/TextView;

    if-eqz v0, :cond_1c

    const-string v1, "Not signed in."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 186
    :cond_1c
    return-void

    .line 188
    :cond_1d
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->busy:Z

    .line 189
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->syncNowButton:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/hardcover/HardcoverUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 190
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->syncNowButton:Landroid/widget/TextView;

    if-eqz v0, :cond_2f

    const-string v2, "SYNCING..."

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 191
    :cond_2f
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->syncDesc:Landroid/widget/TextView;

    if-eqz v0, :cond_38

    const-string v2, "Syncing with Hardcover..."

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 192
    :cond_38
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->rootView:Landroid/view/View;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/hardcover/HardcoverUi;->fullRefresh(Landroid/view/View;Z)V

    .line 193
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$7;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog$7;-><init>(Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;)V

    invoke-static {v0, v1}, Lde/telekom/epub/ui/hardcover/HardcoverSync;->runAsync(Landroid/content/Context;Lde/telekom/epub/ui/hardcover/HardcoverSync$Listener;)V

    .line 206
    return-void

    .line 183
    :cond_4c
    :goto_4c
    return-void
.end method

.method private updateUi()V
    .registers 7

    .line 153
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->autoSync(Landroid/content/Context;)Z

    move-result v0

    .line 154
    iget-object v1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->activity:Landroid/app/Activity;

    invoke-static {v1}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->syncUnread(Landroid/content/Context;)Z

    move-result v1

    .line 155
    iget-object v2, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->autoSyncButton:Landroid/widget/TextView;

    const-string v3, "ON"

    const-string v4, "OFF"

    if-eqz v2, :cond_1c

    if-eqz v0, :cond_18

    move-object v0, v3

    goto :goto_19

    :cond_18
    move-object v0, v4

    :goto_19
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 156
    :cond_1c
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->unreadButton:Landroid/widget/TextView;

    if-eqz v0, :cond_27

    if-eqz v1, :cond_23

    goto :goto_24

    :cond_23
    move-object v3, v4

    :goto_24
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 157
    :cond_27
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->privacyButton:Landroid/widget/TextView;

    if-eqz v0, :cond_38

    .line 158
    iget-object v2, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->activity:Landroid/app/Activity;

    invoke-static {v2}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->privacy(Landroid/content/Context;)I

    move-result v2

    invoke-static {v2}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->privacyLabel(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 160
    :cond_38
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->syncDesc:Landroid/widget/TextView;

    if-eqz v0, :cond_a5

    invoke-static {}, Lde/telekom/epub/ui/hardcover/HardcoverSync;->isRunning()Z

    move-result v0

    if-nez v0, :cond_a5

    .line 161
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 162
    if-eqz v1, :cond_4f

    .line 163
    const-string v1, "Unread books are added as Want to Read. "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_54

    .line 165
    :cond_4f
    const-string v1, "Only started and finished books are synced. "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 167
    :goto_54
    iget-object v1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->activity:Landroid/app/Activity;

    invoke-static {v1}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->lastSync(Landroid/content/Context;)J

    move-result-wide v1

    .line 168
    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-lez v5, :cond_97

    .line 169
    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string v4, "MMM d, HH:mm"

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v3, v4, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v4, Ljava/util/Date;

    invoke-direct {v4, v1, v2}, Ljava/util/Date;-><init>(J)V

    .line 170
    invoke-virtual {v3, v4}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    .line 171
    const-string v2, "Last sync: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 172
    iget-object v1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->activity:Landroid/app/Activity;

    invoke-static {v1}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->lastResult(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 173
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_96

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 174
    :cond_96
    goto :goto_9c

    .line 175
    :cond_97
    const-string v1, "Not synced yet."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 177
    :goto_9c
    iget-object v1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->syncDesc:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 179
    :cond_a5
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSettingsDialog;->rootView:Landroid/view/View;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/hardcover/HardcoverUi;->fullRefresh(Landroid/view/View;Z)V

    .line 180
    return-void
.end method
