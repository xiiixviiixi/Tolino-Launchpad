.class public Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "SleepScreenSelectionActivity.java"


# instance fields
.field private final ALLOWED_IMAGE_FORMATS:[Ljava/lang/String;

.field private final IMAGE_FILTER:Ljava/io/FilenameFilter;

.field private final NUMBER_OF_COLUMNS:I

.field private final SLEEP_SCREEN_DIRECTORY:Ljava/io/File;

.field private final SLEEP_SCREEN_IMAGE_DIRECTORY:Ljava/lang/String;

.field private sleepScreenSelected:Z

.field private sleepScreenSelectionRecyclerViewAdapter:Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 28
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const-string v0, "/sdcard/DCIM"

    .line 30
    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->SLEEP_SCREEN_IMAGE_DIRECTORY:Ljava/lang/String;

    .line 31
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->SLEEP_SCREEN_DIRECTORY:Ljava/io/File;

    const-string v0, "png"

    const-string v1, "bmp"

    .line 32
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->ALLOWED_IMAGE_FORMATS:[Ljava/lang/String;

    const/4 v0, 0x3

    .line 33
    iput v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->NUMBER_OF_COLUMNS:I

    .line 34
    new-instance v0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity$1;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->IMAGE_FILTER:Ljava/io/FilenameFilter;

    const/4 v0, 0x0

    .line 48
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->sleepScreenSelected:Z

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;)[Ljava/lang/String;
    .locals 0

    .line 28
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->ALLOWED_IMAGE_FORMATS:[Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;)Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;
    .locals 0

    .line 28
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->sleepScreenSelectionRecyclerViewAdapter:Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;

    return-object p0
.end method

.method static synthetic access$202(Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;Z)Z
    .locals 0

    .line 28
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->sleepScreenSelected:Z

    return p1
.end method

.method private initSleepScreenView()V
    .locals 4

    const v0, 0x7f080526

    .line 111
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    .line 112
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v1

    if-nez v1, :cond_0

    .line 114
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f05006b

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setBackgroundColor(I)V

    .line 116
    :cond_0
    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->IMAGE_FILTER:Ljava/io/FilenameFilter;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->SLEEP_SCREEN_DIRECTORY:Ljava/io/File;

    invoke-direct {v1, v2, v3}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;-><init>(Ljava/io/FilenameFilter;Ljava/io/File;)V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->sleepScreenSelectionRecyclerViewAdapter:Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;

    .line 117
    new-instance v2, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity$4;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity$4;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;Landroidx/recyclerview/widget/RecyclerView;)V

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 128
    new-instance v1, Landroidx/recyclerview/widget/GridLayoutManager;

    const/4 v2, 0x3

    invoke-direct {v1, p0, v2}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 129
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->sleepScreenSelectionRecyclerViewAdapter:Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    return-void
.end method

.method private initTitle()V
    .locals 2

    const v0, 0x7f0800b9

    .line 77
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f0e05a9

    .line 78
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    const v0, 0x7f0800ba

    .line 80
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f060108

    .line 81
    invoke-static {p0, v0, v1}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    .line 82
    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SleepScreenSelectionActivity$NzLYnFberf6dG87Ml7PDqCXPg14;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SleepScreenSelectionActivity$NzLYnFberf6dG87Ml7PDqCXPg14;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic lambda$null$0(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 69
    invoke-interface {p0}, Landroid/content/DialogInterface;->cancel()V

    return-void
.end method

.method private showNoPicturesDialog()V
    .locals 11

    const v0, 0x7f0e05a2

    .line 91
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v0, 0x7f0e05a6

    .line 92
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const v0, 0x7f0e01af

    .line 93
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity$2;

    invoke-direct {v7, p0}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity$2;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;)V

    new-instance v10, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity$3;

    invoke-direct {v10, p0}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity$3;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;)V

    const-string v4, ""

    const-string v5, ""

    const/4 v8, 0x1

    const/4 v9, 0x1

    move-object v1, p0

    .line 90
    invoke-static/range {v1 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    .line 107
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method


# virtual methods
.method public synthetic lambda$initTitle$2$SleepScreenSelectionActivity(Landroid/view/View;)V
    .locals 1

    .line 83
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const/4 v0, -0x1

    .line 84
    invoke-virtual {p0, v0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->setResult(ILandroid/content/Intent;)V

    .line 85
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->finish()V

    return-void
.end method

.method public synthetic lambda$onResume$1$SleepScreenSelectionActivity()V
    .locals 11

    const v0, 0x7f0e01af

    .line 68
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SleepScreenSelectionActivity$_SLoiXmYSzwnDJ8uHLCYeftE4PI;->INSTANCE:Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SleepScreenSelectionActivity$_SLoiXmYSzwnDJ8uHLCYeftE4PI;

    const-string v2, "Ups!"

    const-string v3, "Leider ist das von Ihnen ausgew\u00e4hlte Bild zu gro\u00df!"

    const-string v4, ""

    const-string v5, ""

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    .line 69
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 53
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ChromePage;->attachDeferred(Landroid/app/Activity;)V

    const p1, 0x7f0b0079

    .line 54
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->setContentView(I)V

    .line 55
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->initTitle()V

    .line 56
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->initSleepScreenView()V

    .line 57
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->SLEEP_SCREEN_DIRECTORY:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->SLEEP_SCREEN_DIRECTORY:Ljava/io/File;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->IMAGE_FILTER:Ljava/io/FilenameFilter;

    invoke-virtual {p1, v0}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object p1

    array-length p1, p1

    if-nez p1, :cond_1

    .line 58
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefSleepScreenSetting(I)V

    .line 59
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->showNoPicturesDialog()V

    :cond_1
    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 134
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->sleepScreenSelected:Z

    if-eqz v0, :cond_0

    .line 135
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefSleepScreenSetting(I)V

    :cond_0
    const/4 v0, 0x0

    .line 137
    sput-object v0, Lde/telekom/epub/ui/utils/SleepscreenUtil;->errorHandler:Lde/telekom/epub/ui/utils/SleepscreenUtil$SleepScreenErrorHandler;

    .line 138
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 65
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 66
    new-instance v0, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SleepScreenSelectionActivity$_2Q_52rA_IK7Vg2sPo4lRvuUkgs;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SleepScreenSelectionActivity$_2Q_52rA_IK7Vg2sPo4lRvuUkgs;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;)V

    sput-object v0, Lde/telekom/epub/ui/utils/SleepscreenUtil;->errorHandler:Lde/telekom/epub/ui/utils/SleepscreenUtil$SleepScreenErrorHandler;

    return-void
.end method
