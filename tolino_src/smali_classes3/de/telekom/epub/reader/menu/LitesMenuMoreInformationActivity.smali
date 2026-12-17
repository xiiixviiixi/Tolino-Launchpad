.class public Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;
.super Landroid/app/Activity;
.source "LitesMenuMoreInformationActivity.java"


# instance fields
.field private buttonNext:Landroid/view/View;

.field private buttonPrev:Landroid/view/View;

.field private currentPage:I

.field private label:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 14
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    .line 15
    iput v0, p0, Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;->currentPage:I

    const/4 v0, 0x0

    .line 16
    iput-object v0, p0, Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;->buttonPrev:Landroid/view/View;

    .line 17
    iput-object v0, p0, Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;->buttonNext:Landroid/view/View;

    .line 18
    iput-object v0, p0, Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;->label:Landroid/widget/TextView;

    return-void
.end method

.method private initViews()V
    .locals 2

    const v0, 0x7f0800ba

    .line 28
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f060108

    .line 29
    invoke-static {p0, v0, v1}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    .line 30
    new-instance v1, Lde/telekom/epub/reader/menu/-$$Lambda$LitesMenuMoreInformationActivity$u8oQcOy_HO7ttQ198NvQcqH6soY;

    invoke-direct {v1, p0}, Lde/telekom/epub/reader/menu/-$$Lambda$LitesMenuMoreInformationActivity$u8oQcOy_HO7ttQ198NvQcqH6soY;-><init>(Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0800b9

    .line 32
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f0e00f6

    invoke-virtual {p0, v1}, Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f080415

    .line 34
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;->label:Landroid/widget/TextView;

    const v0, 0x7f080413

    .line 35
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;->buttonPrev:Landroid/view/View;

    const v0, 0x7f080412

    .line 36
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;->buttonNext:Landroid/view/View;

    .line 38
    iget-object v0, p0, Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;->buttonPrev:Landroid/view/View;

    new-instance v1, Lde/telekom/epub/reader/menu/-$$Lambda$LitesMenuMoreInformationActivity$1WtcK2fc-XybUQRe3T3Z9vlvZaU;

    invoke-direct {v1, p0}, Lde/telekom/epub/reader/menu/-$$Lambda$LitesMenuMoreInformationActivity$1WtcK2fc-XybUQRe3T3Z9vlvZaU;-><init>(Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 39
    iget-object v0, p0, Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;->buttonNext:Landroid/view/View;

    new-instance v1, Lde/telekom/epub/reader/menu/-$$Lambda$LitesMenuMoreInformationActivity$4DF5IWQpL0WIH3mBocbwHqO1rjw;

    invoke-direct {v1, p0}, Lde/telekom/epub/reader/menu/-$$Lambda$LitesMenuMoreInformationActivity$4DF5IWQpL0WIH3mBocbwHqO1rjw;-><init>(Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v0, 0x0

    .line 41
    invoke-direct {p0, v0}, Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;->setPage(I)V

    return-void
.end method

.method private declared-synchronized setPage(I)V
    .locals 6

    monitor-enter p0

    const/4 v0, 0x1

    .line 46
    :try_start_0
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 47
    iput p1, p0, Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;->currentPage:I

    if-eqz p1, :cond_1

    if-ne p1, v0, :cond_0

    const v2, 0x7f0b00df

    goto :goto_0

    .line 59
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Page logic horribly broken, can\'t continue!"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    const v2, 0x7f0b00de

    :goto_0
    const v3, 0x7f080414

    .line 62
    invoke-virtual {p0, v3}, Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout;

    .line 63
    invoke-virtual {v3}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 64
    invoke-virtual {p0}, Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v2, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 65
    invoke-virtual {v3, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    const/4 v3, 0x4

    if-eqz p1, :cond_3

    if-eq p1, v0, :cond_2

    .line 90
    iget-object v2, p0, Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;->buttonPrev:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 91
    iget-object v2, p0, Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;->buttonNext:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    .line 80
    :cond_2
    iget-object v4, p0, Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;->buttonPrev:Landroid/view/View;

    invoke-virtual {v4, v1}, Landroid/view/View;->setVisibility(I)V

    .line 81
    iget-object v4, p0, Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;->buttonNext:Landroid/view/View;

    invoke-virtual {v4, v3}, Landroid/view/View;->setVisibility(I)V

    const-string v3, "OpenDyslexicAlta"

    .line 83
    invoke-static {v3}, Lde/telekom/epub/ui/types/FontType;->forDisplayString(Ljava/lang/String;)Lde/telekom/epub/ui/types/FontType;

    move-result-object v3

    .line 84
    invoke-virtual {v3}, Lde/telekom/epub/ui/types/FontType;->getFileRegular()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v3

    const v4, 0x7f080416

    .line 85
    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 86
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_1

    .line 70
    :cond_3
    iget-object v4, p0, Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;->buttonPrev:Landroid/view/View;

    invoke-virtual {v4, v3}, Landroid/view/View;->setVisibility(I)V

    .line 71
    iget-object v3, p0, Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;->buttonNext:Landroid/view/View;

    invoke-virtual {v3, v1}, Landroid/view/View;->setVisibility(I)V

    const-string v3, "Vollkorn"

    .line 73
    invoke-static {v3}, Lde/telekom/epub/ui/types/FontType;->forDisplayString(Ljava/lang/String;)Lde/telekom/epub/ui/types/FontType;

    move-result-object v3

    .line 74
    invoke-virtual {v3}, Lde/telekom/epub/ui/types/FontType;->getFileBold()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v3

    const v4, 0x7f080417

    .line 75
    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 76
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :goto_1
    const v2, 0x7f0e00bb

    .line 96
    invoke-virtual {p0, v2}, Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 97
    iget-object v3, p0, Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;->label:Landroid/widget/TextView;

    const/4 v4, 0x2

    new-array v5, v4, [Ljava/lang/Object;

    add-int/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v5, v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v5, v0

    invoke-static {v2, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 98
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method


# virtual methods
.method public synthetic lambda$initViews$0$LitesMenuMoreInformationActivity(Landroid/view/View;)V
    .locals 0

    .line 30
    invoke-virtual {p0}, Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;->finish()V

    return-void
.end method

.method public synthetic lambda$initViews$1$LitesMenuMoreInformationActivity(Landroid/view/View;)V
    .locals 0

    .line 38
    iget p1, p0, Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;->currentPage:I

    add-int/lit8 p1, p1, -0x1

    invoke-direct {p0, p1}, Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;->setPage(I)V

    return-void
.end method

.method public synthetic lambda$initViews$2$LitesMenuMoreInformationActivity(Landroid/view/View;)V
    .locals 0

    .line 39
    iget p1, p0, Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;->currentPage:I

    add-int/lit8 p1, p1, 0x1

    invoke-direct {p0, p1}, Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;->setPage(I)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 22
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b00dd

    .line 23
    invoke-virtual {p0, p1}, Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;->setContentView(I)V

    .line 24
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;->initViews()V

    return-void
.end method
