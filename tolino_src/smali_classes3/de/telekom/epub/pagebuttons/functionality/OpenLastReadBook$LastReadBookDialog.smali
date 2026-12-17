.class public Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;
.super Lde/telekom/epub/ui/dialog/TelekomReaderDialog;
.source "OpenLastReadBook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "LastReadBookDialog"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook;


# direct methods
.method public constructor <init>(Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook;Landroid/content/Context;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;->this$0:Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook;

    const p1, 0x7f0f01a1

    .line 76
    invoke-direct {p0, p2, p1}, Lde/telekom/epub/ui/dialog/TelekomReaderDialog;-><init>(Landroid/content/Context;I)V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/content/Context;)V
    .locals 0

    .line 73
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;->startReader(Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/content/Context;)V

    return-void
.end method

.method private getCoverBitmap(Lde/telekom/epub/business/beans/BeanDeliverable;)Landroid/graphics/Bitmap;
    .locals 4

    .line 169
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isDefaultCover()Z

    move-result v0

    if-nez v0, :cond_0

    .line 170
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFrontcoverUrl()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    .line 173
    :goto_0
    new-instance v1, Lde/telekom/epub/provider/CoverImageProvider;

    invoke-direct {v1}, Lde/telekom/epub/provider/CoverImageProvider;-><init>()V

    .line 174
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v1, v0, p1, v2, v3}, Lde/telekom/epub/provider/CoverImageProvider;->getImage(Ljava/lang/String;Lde/telekom/epub/business/types/PublishingType;Lde/telekom/epub/provider/interfaces/CoverImageProviderListener;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method private getListWithLastReadBooks()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 158
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefLibraryShowFinishedReadings()Z

    move-result v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/business/DataFacade;->getHomeScreenDeliverables(ZZ)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private initViews()V
    .locals 8

    const v0, 0x7f08039f

    .line 103
    invoke-virtual {p0, v0}, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    const v1, 0x7f0803a0

    .line 104
    invoke-virtual {p0, v1}, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    const v2, 0x7f0803a1

    .line 105
    invoke-virtual {p0, v2}, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 107
    invoke-direct {p0}, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;->getListWithLastReadBooks()Ljava/util/List;

    move-result-object v3

    .line 109
    new-instance v4, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog$1;

    invoke-direct {v4, p0, v3}, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog$1;-><init>(Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;Ljava/util/List;)V

    .line 128
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    const/4 v6, 0x1

    if-lt v5, v6, :cond_0

    const/4 v5, 0x0

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    if-eqz v7, :cond_0

    .line 129
    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {p0, v5}, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;->getCoverBitmap(Lde/telekom/epub/business/beans/BeanDeliverable;)Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 130
    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 132
    :cond_0
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    const/4 v5, 0x2

    if-lt v0, v5, :cond_1

    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 133
    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {p0, v0}, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;->getCoverBitmap(Lde/telekom/epub/business/beans/BeanDeliverable;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 134
    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 136
    :cond_1
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x3

    if-lt v0, v1, :cond_2

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 137
    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {p0, v0}, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;->getCoverBitmap(Lde/telekom/epub/business/beans/BeanDeliverable;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 138
    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_2
    return-void
.end method

.method private startReader(Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/content/Context;)V
    .locals 2

    .line 149
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v0

    invoke-static {v0, v1, p2}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->startOpenReaderActivity(JLandroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 84
    invoke-super {p0, p1}, Lde/telekom/epub/ui/dialog/TelekomReaderDialog;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 85
    invoke-virtual {p0, p1}, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;->requestWindowFeature(I)Z

    const p1, 0x7f0b0087

    .line 86
    invoke-virtual {p0, p1}, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;->setContentView(I)V

    .line 88
    invoke-direct {p0}, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;->initViews()V

    return-void
.end method

.method public onDetachedFromWindow()V
    .locals 3

    .line 94
    invoke-super {p0}, Lde/telekom/epub/ui/dialog/TelekomReaderDialog;->onDetachedFromWindow()V

    .line 96
    invoke-virtual {p0}, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "enableSuspend"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method
