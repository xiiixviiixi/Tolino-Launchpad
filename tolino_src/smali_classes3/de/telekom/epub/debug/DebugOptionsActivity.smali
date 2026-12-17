.class public Lde/telekom/epub/debug/DebugOptionsActivity;
.super Landroidx/fragment/app/FragmentActivity;
.source "DebugOptionsActivity.java"


# static fields
.field public static final DEBUG_OPTIONS:Ljava/lang/String; = "debug options"

.field private static final HASH_SALT:Ljava/lang/String; = "CbqSbfnk9YC%"

.field public static final PASS_CODE_FULL:Ljava/lang/String; = "d820afedd912b83340429595ad855b893815bb85661b2b50e0892f7b3d720e6c8ebad365623f8896ba946957c1ff70a3fcf51a2127041804fb17c46c671c37c0"

.field public static final PASS_CODE_MINIMAL:Ljava/lang/String; = "d93b0fb26c52927f543103ab6cf2270947c55c6ed00995018eab313f57393c7c0a1dc4cc4bcb3c114ed0b0c469b1973ddebc4c55002eaf10145ddb626e2595a"


# instance fields
.field private pager:Landroidx/viewpager/widget/ViewPager;

.field private pagerAdapter:Landroidx/viewpager/widget/PagerAdapter;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Landroidx/fragment/app/FragmentActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/debug/DebugOptionsActivity;)Landroidx/viewpager/widget/ViewPager;
    .locals 0

    .line 29
    iget-object p0, p0, Lde/telekom/epub/debug/DebugOptionsActivity;->pager:Landroidx/viewpager/widget/ViewPager;

    return-object p0
.end method

.method public static checkOpenDebugCode(Ljava/lang/String;)I
    .locals 5

    const-string v0, "d93b0fb26c52927f543103ab6cf2270947c55c6ed00995018eab313f57393c7c0a1dc4cc4bcb3c114ed0b0c469b1973ddebc4c55002eaf10145ddb626e2595a"

    const-string v1, "d820afedd912b83340429595ad855b893815bb85661b2b50e0892f7b3d720e6c8ebad365623f8896ba946957c1ff70a3fcf51a2127041804fb17c46c671c37c0"

    :try_start_0
    const-string v2, "CbqSbfnk9YC%"

    .line 101
    invoke-virtual {p0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v2, "SHA-512"

    .line 102
    invoke-static {v2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v2

    .line 103
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 104
    new-instance v2, Ljava/math/BigInteger;

    const/4 v3, 0x1

    invoke-direct {v2, v3, p0}, Ljava/math/BigInteger;-><init>(I[B)V

    const/16 p0, 0x10

    .line 105
    invoke-virtual {v2, p0}, Ljava/math/BigInteger;->toString(I)Ljava/lang/String;

    move-result-object p0

    .line 107
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v4, 0x20

    if-ge v2, v4, :cond_0

    .line 108
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "0"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 110
    :cond_0
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 111
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p0

    invoke-virtual {p0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setDebugSettingsLastOpenCode(Ljava/lang/String;)V

    return v3

    .line 113
    :cond_1
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 114
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p0

    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setDebugSettingsLastOpenCode(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x0

    return p0

    :catch_0
    move-exception p0

    .line 118
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    const/4 p0, -0x1

    return p0
.end method

.method private fullInit(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/fragment/app/Fragment;",
            ">;)V"
        }
    .end annotation

    .line 130
    new-instance v0, Lde/telekom/epub/debug/fragments/OptionPage1;

    invoke-direct {v0}, Lde/telekom/epub/debug/fragments/OptionPage1;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 131
    new-instance v0, Lde/telekom/epub/debug/fragments/OptionPage2;

    invoke-direct {v0}, Lde/telekom/epub/debug/fragments/OptionPage2;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 132
    new-instance v0, Lde/telekom/epub/debug/fragments/OptionPage3;

    invoke-direct {v0}, Lde/telekom/epub/debug/fragments/OptionPage3;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 133
    new-instance v0, Lde/telekom/epub/debug/fragments/OptionPage4;

    invoke-direct {v0}, Lde/telekom/epub/debug/fragments/OptionPage4;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 134
    new-instance v0, Lde/telekom/epub/debug/fragments/OptionPage5;

    invoke-direct {v0}, Lde/telekom/epub/debug/fragments/OptionPage5;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private initCloseOptions()V
    .locals 2

    const v0, 0x7f080211

    .line 138
    invoke-virtual {p0, v0}, Lde/telekom/epub/debug/DebugOptionsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/debug/-$$Lambda$DebugOptionsActivity$a9DHe7zym7OYKFKeBeVD13wFfWU;

    invoke-direct {v1, p0}, Lde/telekom/epub/debug/-$$Lambda$DebugOptionsActivity$a9DHe7zym7OYKFKeBeVD13wFfWU;-><init>(Lde/telekom/epub/debug/DebugOptionsActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f080212

    .line 139
    invoke-virtual {p0, v0}, Lde/telekom/epub/debug/DebugOptionsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/debug/-$$Lambda$DebugOptionsActivity$LrPHmO9a9gFYKd0yQINXhqxgpaQ;

    invoke-direct {v1, p0}, Lde/telekom/epub/debug/-$$Lambda$DebugOptionsActivity$LrPHmO9a9gFYKd0yQINXhqxgpaQ;-><init>(Lde/telekom/epub/debug/DebugOptionsActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initNavigationButtons()V
    .locals 2

    const v0, 0x7f080213

    .line 143
    invoke-virtual {p0, v0}, Lde/telekom/epub/debug/DebugOptionsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/debug/DebugOptionsActivity$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/debug/DebugOptionsActivity$1;-><init>(Lde/telekom/epub/debug/DebugOptionsActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f080215

    .line 154
    invoke-virtual {p0, v0}, Lde/telekom/epub/debug/DebugOptionsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/debug/DebugOptionsActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/debug/DebugOptionsActivity$2;-><init>(Lde/telekom/epub/debug/DebugOptionsActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private minimalInit(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/fragment/app/Fragment;",
            ">;)V"
        }
    .end annotation

    .line 125
    new-instance v0, Lde/telekom/epub/debug/fragments/OptionPage1;

    invoke-direct {v0}, Lde/telekom/epub/debug/fragments/OptionPage1;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static startWithFullOptions(Landroid/content/Context;)V
    .locals 4

    .line 49
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/debug/DebugOptionsActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 50
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "debug options"

    const/4 v3, 0x1

    .line 51
    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 52
    invoke-virtual {v0, v1}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 53
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public static startWithMinimalOptions(Landroid/content/Context;)V
    .locals 4

    .line 41
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/debug/DebugOptionsActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 42
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "debug options"

    const/4 v3, 0x0

    .line 43
    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 44
    invoke-virtual {v0, v1}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 45
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public synthetic lambda$initCloseOptions$0$DebugOptionsActivity(Landroid/view/View;)V
    .locals 0

    .line 138
    invoke-virtual {p0}, Lde/telekom/epub/debug/DebugOptionsActivity;->finish()V

    return-void
.end method

.method public synthetic lambda$initCloseOptions$1$DebugOptionsActivity(Landroid/view/View;)V
    .locals 0

    .line 139
    invoke-virtual {p0}, Lde/telekom/epub/debug/DebugOptionsActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 58
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b0054

    .line 59
    invoke-virtual {p0, p1}, Lde/telekom/epub/debug/DebugOptionsActivity;->setContentView(I)V

    .line 60
    invoke-direct {p0}, Lde/telekom/epub/debug/DebugOptionsActivity;->initCloseOptions()V

    .line 61
    invoke-virtual {p0}, Lde/telekom/epub/debug/DebugOptionsActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_0

    const-string v0, "debug options"

    .line 64
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    .line 66
    :goto_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x1

    if-eqz p1, :cond_2

    if-eq p1, v1, :cond_1

    goto :goto_1

    .line 73
    :cond_1
    invoke-direct {p0, v0}, Lde/telekom/epub/debug/DebugOptionsActivity;->fullInit(Ljava/util/List;)V

    goto :goto_1

    .line 70
    :cond_2
    invoke-direct {p0, v0}, Lde/telekom/epub/debug/DebugOptionsActivity;->minimalInit(Ljava/util/List;)V

    .line 79
    :goto_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    const v2, 0x7f08020b

    if-le p1, v1, :cond_3

    .line 80
    invoke-virtual {p0, v2}, Lde/telekom/epub/debug/DebugOptionsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 81
    invoke-direct {p0}, Lde/telekom/epub/debug/DebugOptionsActivity;->initNavigationButtons()V

    goto :goto_2

    .line 83
    :cond_3
    invoke-virtual {p0, v2}, Lde/telekom/epub/debug/DebugOptionsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    :goto_2
    const p1, 0x7f080214

    .line 85
    invoke-virtual {p0, p1}, Lde/telekom/epub/debug/DebugOptionsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/viewpager/widget/ViewPager;

    iput-object p1, p0, Lde/telekom/epub/debug/DebugOptionsActivity;->pager:Landroidx/viewpager/widget/ViewPager;

    .line 86
    new-instance p1, Lde/telekom/epub/debug/DebugOptionsSliderAdapter;

    invoke-virtual {p0}, Lde/telekom/epub/debug/DebugOptionsActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    invoke-direct {p1, v1, v0}, Lde/telekom/epub/debug/DebugOptionsSliderAdapter;-><init>(Landroidx/fragment/app/FragmentManager;Ljava/util/List;)V

    iput-object p1, p0, Lde/telekom/epub/debug/DebugOptionsActivity;->pagerAdapter:Landroidx/viewpager/widget/PagerAdapter;

    .line 87
    iget-object v0, p0, Lde/telekom/epub/debug/DebugOptionsActivity;->pager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0, p1}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    return-void
.end method
