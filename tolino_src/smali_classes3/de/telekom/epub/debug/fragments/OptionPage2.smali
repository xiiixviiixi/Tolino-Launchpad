.class public Lde/telekom/epub/debug/fragments/OptionPage2;
.super Landroidx/fragment/app/Fragment;
.source "OptionPage2.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/debug/fragments/OptionPage2;Ljava/lang/String;)V
    .locals 0

    .line 22
    invoke-direct {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage2;->installAndStartEpubApk(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/debug/fragments/OptionPage2;Landroid/widget/Button;Landroid/widget/TextView;)Landroid/view/View$OnClickListener;
    .locals 0

    .line 22
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/debug/fragments/OptionPage2;->onClickInstallApk(Landroid/widget/Button;Landroid/widget/TextView;)Landroid/view/View$OnClickListener;

    move-result-object p0

    return-object p0
.end method

.method private init(Landroid/view/ViewGroup;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage2;->initInstallApk(Landroid/view/ViewGroup;)V

    .line 35
    invoke-direct {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage2;->initTriggerCrashButton(Landroid/view/ViewGroup;)V

    return-void
.end method

.method private initInstallApk(Landroid/view/ViewGroup;)V
    .locals 10

    const v0, 0x7f0801f8

    .line 71
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    const v1, 0x7f08020e

    .line 72
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    const v2, 0x7f0801e7

    .line 73
    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    const v3, 0x7f080207

    .line 74
    invoke-virtual {p1, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 75
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 77
    new-instance v4, Lde/telekom/epub/debug/fragments/OptionPage2$2;

    invoke-direct {v4, p0, v1}, Lde/telekom/epub/debug/fragments/OptionPage2$2;-><init>(Lde/telekom/epub/debug/fragments/OptionPage2;Landroid/widget/Button;)V

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 88
    new-instance v1, Ljava/io/File;

    invoke-static {}, Lde/telekom/epub/application/SDCardHelper;->getPathSdcardRoot()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    array-length v4, v1

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v4, :cond_1

    aget-object v7, v1, v6

    .line 89
    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v9, ".apk"

    invoke-virtual {v8, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 90
    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 93
    :cond_1
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_2

    .line 94
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 95
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/debug/fragments/OptionPage2;->onClickInstallApk(Landroid/widget/Button;Landroid/widget/TextView;)Landroid/view/View$OnClickListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 96
    new-instance v0, Lde/telekom/epub/debug/fragments/OptionPage2$3;

    invoke-direct {v0, p0, v3, p1}, Lde/telekom/epub/debug/fragments/OptionPage2$3;-><init>(Lde/telekom/epub/debug/fragments/OptionPage2;Ljava/util/ArrayList;Landroid/widget/TextView;)V

    invoke-virtual {v2, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_2
    return-void
.end method

.method private initTriggerCrashButton(Landroid/view/ViewGroup;)V
    .locals 1

    const v0, 0x7f080216

    .line 39
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 40
    new-instance v0, Lde/telekom/epub/debug/fragments/OptionPage2$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/debug/fragments/OptionPage2$1;-><init>(Lde/telekom/epub/debug/fragments/OptionPage2;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private installAndStartEpubApk(Ljava/lang/String;)V
    .locals 8

    .line 136
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 138
    :try_start_0
    new-instance v0, Ljava/lang/ProcessBuilder;

    const/4 v1, 0x7

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "pm"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "install"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "-t"

    aput-object v3, v1, v2

    const/4 v2, 0x3

    const-string v3, "-r"

    aput-object v3, v1, v2

    const/4 v2, 0x4

    const-string v3, "-i"

    aput-object v3, v1, v2

    const/4 v2, 0x5

    invoke-virtual {p0}, Lde/telekom/epub/debug/fragments/OptionPage2;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x6

    aput-object p1, v1, v2

    invoke-direct {v0, v1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    .line 139
    new-instance p1, Ljava/lang/ProcessBuilder;

    const-string v0, "am"

    const-string v1, "start"

    const-string v2, "-n"

    const-string v3, "\"de.telekom.epub/de.telekom.epub.ui.activities.HomeActivity\""

    const-string v4, "-a"

    const-string v5, "android.intent.action.MAIN"

    const-string v6, "-c"

    const-string v7, "android.intent.category.LAUNCHER"

    filled-new-array/range {v0 .. v7}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 141
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method private onClickInstallApk(Landroid/widget/Button;Landroid/widget/TextView;)Landroid/view/View$OnClickListener;
    .locals 1

    .line 115
    new-instance v0, Lde/telekom/epub/debug/fragments/OptionPage2$4;

    invoke-direct {v0, p0, p1, p2}, Lde/telekom/epub/debug/fragments/OptionPage2$4;-><init>(Lde/telekom/epub/debug/fragments/OptionPage2;Landroid/widget/Button;Landroid/widget/TextView;)V

    return-object v0
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0b0058

    const/4 v0, 0x0

    .line 27
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    .line 28
    invoke-direct {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage2;->init(Landroid/view/ViewGroup;)V

    return-object p1
.end method
