.class public Lde/telekom/epub/familysharing/FamilySharingBookContainer;
.super Ljava/lang/Object;
.source "FamilySharingBookContainer.java"

# interfaces
.implements Lde/telekom/epub/ui/views/PagingView$PagingViewController;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/familysharing/FamilySharingBookContainer$LoadContentForMemberAsyncTask;
    }
.end annotation


# static fields
.field private static currentPage:I = 0x1


# instance fields
.field private activity:Landroid/app/Activity;

.field private contentGridAdapter:Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;

.field protected contentList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation
.end field

.field protected currentViewMode:I

.field private loadContentAsyncTask:Lde/telekom/epub/familysharing/FamilySharingBookContainer$LoadContentForMemberAsyncTask;

.field private noAuthorString:Ljava/lang/String;

.field private pagingView:Lde/telekom/epub/ui/views/PagingView;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Lde/telekom/epub/familysharing/FamilySharingPresenter;)V
    .locals 2

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 35
    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->noAuthorString:Ljava/lang/String;

    .line 45
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->activity:Landroid/app/Activity;

    .line 46
    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;

    invoke-direct {v1, p1, v0, p0, p2}, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;-><init>(Landroid/app/Activity;Ljava/util/List;Lde/telekom/epub/familysharing/FamilySharingBookContainer;Lde/telekom/epub/familysharing/FamilySharingPresenter;)V

    iput-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->contentGridAdapter:Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;

    const p2, 0x7f0e00cd

    .line 47
    invoke-virtual {p1, p2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->noAuthorString:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$002(I)I
    .locals 0

    .line 28
    sput p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->currentPage:I

    return p0
.end method

.method static synthetic access$102(Lde/telekom/epub/familysharing/FamilySharingBookContainer;Lde/telekom/epub/familysharing/FamilySharingBookContainer$LoadContentForMemberAsyncTask;)Lde/telekom/epub/familysharing/FamilySharingBookContainer$LoadContentForMemberAsyncTask;
    .locals 0

    .line 28
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->loadContentAsyncTask:Lde/telekom/epub/familysharing/FamilySharingBookContainer$LoadContentForMemberAsyncTask;

    return-object p1
.end method

.method static synthetic access$200(Lde/telekom/epub/familysharing/FamilySharingBookContainer;Ljava/util/List;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->updateContentList(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$300(Lde/telekom/epub/familysharing/FamilySharingBookContainer;)Lde/telekom/epub/ui/views/PagingView;
    .locals 0

    .line 28
    iget-object p0, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    return-object p0
.end method

.method private getLetterForDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/Character;
    .locals 3

    .line 153
    sget-object v0, Lde/telekom/epub/utils/OrderBy;->AUTHOR:Lde/telekom/epub/utils/OrderBy;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    if-nez p1, :cond_1

    return-object v1

    .line 162
    :cond_1
    sget-object v2, Lde/telekom/epub/utils/OrderBy;->AUTHOR:Lde/telekom/epub/utils/OrderBy;

    if-ne v0, v2, :cond_2

    .line 163
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAuthorString()Ljava/lang/String;

    move-result-object p1

    .line 164
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string p1, "#"

    goto :goto_0

    .line 167
    :cond_2
    sget-object v2, Lde/telekom/epub/utils/OrderBy;->TITLE:Lde/telekom/epub/utils/OrderBy;

    if-ne v0, v2, :cond_3

    .line 168
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->trimGroupName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_3
    move-object p1, v1

    :cond_4
    :goto_0
    if-eqz p1, :cond_5

    .line 171
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    .line 172
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p1

    return-object p1

    :cond_5
    return-object v1
.end method

.method private updateContentList(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;)V"
        }
    .end annotation

    .line 144
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->contentList:Ljava/util/List;

    if-nez v0, :cond_0

    .line 145
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->contentList:Ljava/util/List;

    .line 148
    :cond_0
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->contentList:Ljava/util/List;

    .line 149
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->contentGridAdapter:Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;

    invoke-virtual {v0, p1}, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->updateContentList(Ljava/util/List;)V

    return-void
.end method

.method private updateThreadAction(Ljava/lang/String;)V
    .locals 2

    .line 136
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->loadContentAsyncTask:Lde/telekom/epub/familysharing/FamilySharingBookContainer$LoadContentForMemberAsyncTask;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 137
    invoke-virtual {v0, v1}, Lde/telekom/epub/familysharing/FamilySharingBookContainer$LoadContentForMemberAsyncTask;->cancel(Z)Z

    .line 139
    :cond_0
    new-instance v0, Lde/telekom/epub/familysharing/FamilySharingBookContainer$LoadContentForMemberAsyncTask;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/familysharing/FamilySharingBookContainer$LoadContentForMemberAsyncTask;-><init>(Lde/telekom/epub/familysharing/FamilySharingBookContainer;Ljava/lang/String;)V

    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->loadContentAsyncTask:Lde/telekom/epub/familysharing/FamilySharingBookContainer$LoadContentForMemberAsyncTask;

    new-array p1, v1, [Ljava/lang/Void;

    .line 140
    invoke-virtual {v0, p1}, Lde/telekom/epub/familysharing/FamilySharingBookContainer$LoadContentForMemberAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method


# virtual methods
.method public cleanUp()V
    .locals 1

    .line 96
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->contentGridAdapter:Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;

    invoke-virtual {v0}, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->cleanUp()V

    const/4 v0, 0x0

    .line 97
    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->contentGridAdapter:Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;

    .line 98
    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->activity:Landroid/app/Activity;

    return-void
.end method

.method public getGridAdapter()Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;
    .locals 1

    .line 102
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->contentGridAdapter:Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;

    return-object v0
.end method

.method public getPositionForLetter(Ljava/lang/Character;)I
    .locals 6

    .line 81
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->contentList:Ljava/util/List;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 84
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Character;->charValue()C

    move-result p1

    invoke-static {p1}, Ljava/lang/Character;->getNumericValue(C)I

    move-result p1

    .line 85
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->contentList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 86
    invoke-direct {p0, v1}, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->getLetterForDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/Character;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 87
    invoke-virtual {v2}, Ljava/lang/Character;->charValue()C

    move-result v3

    const/4 v4, 0x0

    const-string v5, "#"

    invoke-virtual {v5, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eq v3, v4, :cond_1

    .line 88
    invoke-virtual {v2}, Ljava/lang/Character;->charValue()C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->getNumericValue(C)I

    move-result v2

    if-gt p1, v2, :cond_1

    .line 89
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->contentList:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    return p1

    .line 92
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->contentList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    return p1

    :cond_3
    :goto_0
    const/4 p1, -0x1

    return p1
.end method

.method public getViewItemFirstText(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/String;
    .locals 4

    .line 106
    sget-object v0, Lde/telekom/epub/utils/OrderBy;->AUTHOR:Lde/telekom/epub/utils/OrderBy;

    if-eqz p1, :cond_4

    .line 109
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 110
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/application/SDCardHelper;->FILE_READER_CLIPPING:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 111
    sget-object p1, Lde/telekom/epub/application/SDCardHelper;->FILE_READER_CLIPPING:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    .line 113
    :cond_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 114
    sget-object v2, Lde/telekom/epub/business/types/PublishingType;->BOOK:Lde/telekom/epub/business/types/PublishingType;

    if-eq v1, v2, :cond_2

    sget-object v2, Lde/telekom/epub/business/types/PublishingType;->EDATA:Lde/telekom/epub/business/types/PublishingType;

    if-eq v1, v2, :cond_2

    sget-object v2, Lde/telekom/epub/business/types/PublishingType;->EXTRACT:Lde/telekom/epub/business/types/PublishingType;

    if-ne v1, v2, :cond_1

    goto :goto_0

    .line 121
    :cond_1
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublicationDate()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-eqz p1, :cond_4

    .line 123
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->activity:Landroid/app/Activity;

    const v2, 0x7f0e00ac

    invoke-virtual {p1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0, v1}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object p1

    .line 124
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    .line 116
    :cond_2
    :goto_0
    invoke-virtual {v0}, Lde/telekom/epub/utils/OrderBy;->getId()I

    move-result v0

    sget-object v1, Lde/telekom/epub/utils/OrderBy;->AUTHOR:Lde/telekom/epub/utils/OrderBy;

    invoke-virtual {v1}, Lde/telekom/epub/utils/OrderBy;->getId()I

    move-result v1

    if-ne v0, v1, :cond_3

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAuthorString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_3
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAuthorStringWesternOrder()Ljava/lang/String;

    move-result-object p1

    .line 117
    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 118
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->noAuthorString:Ljava/lang/String;

    goto :goto_2

    :cond_4
    const/4 p1, 0x0

    :cond_5
    :goto_2
    if-nez p1, :cond_6

    const-string p1, ""

    :cond_6
    return-object p1
.end method

.method public initPagingView(Ljava/lang/String;Landroid/widget/LinearLayout;)V
    .locals 3

    .line 51
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefApplicationViewMode()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->currentViewMode:I

    .line 52
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f090022

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    .line 53
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f090023

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    const v2, 0x7f0800e6

    .line 55
    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lde/telekom/epub/ui/views/PagingView;

    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    .line 56
    sget v2, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->currentPage:I

    invoke-virtual {p2, v2}, Lde/telekom/epub/ui/views/PagingView;->setCurrentPage(I)V

    .line 57
    invoke-direct {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->updateThreadAction(Ljava/lang/String;)V

    .line 59
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {p0}, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->getGridAdapter()Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;

    move-result-object p2

    const/4 v2, 0x0

    invoke-virtual {p1, p2, v0, v1, v2}, Lde/telekom/epub/ui/views/PagingView;->setGridAdapter(Landroid/widget/ListAdapter;IIZ)V

    .line 64
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    new-instance p2, Lde/telekom/epub/familysharing/FamilySharingBookContainer$1;

    invoke-direct {p2, p0}, Lde/telekom/epub/familysharing/FamilySharingBookContainer$1;-><init>(Lde/telekom/epub/familysharing/FamilySharingBookContainer;)V

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/views/PagingView;->setOnPagingChangedListener(Lde/telekom/epub/ui/views/PagingView$OnPagingChangedListener;)V

    .line 75
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {p1, p0}, Lde/telekom/epub/ui/views/PagingView;->setPagingViewController(Lde/telekom/epub/ui/views/PagingView$PagingViewController;)V

    .line 76
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    iget p2, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->currentViewMode:I

    invoke-virtual {p1, p2, v2}, Lde/telekom/epub/ui/views/PagingView;->setViewMode(IZ)V

    return-void
.end method

.method protected trimGroupName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p1, :cond_0

    .line 179
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 180
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p1

    const-string v0, "[A-Z\u00c4\u00d6\u00dc]"

    .line 181
    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u00c4"

    const-string v1, "A"

    .line 182
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "\u00d6"

    const-string v1, "O"

    .line 183
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "\u00dc"

    const-string v1, "U"

    .line 184
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const-string p1, "#"

    return-object p1
.end method
