.class public abstract Lde/telekom/epub/ui/controller/AbstractControllerContentView;
.super Ljava/lang/Object;
.source "AbstractControllerContentView.java"

# interfaces
.implements Lde/telekom/epub/ui/views/PagingView$PagingViewController;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/controller/AbstractControllerContentView$ControllerContentViewHandler;
    }
.end annotation


# instance fields
.field protected activity:Lde/telekom/epub/reader/ReaderOpeningActivity;

.field protected final collection:Lde/telekom/epub/business/beans/BeanCollections;

.field protected contentList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation
.end field

.field protected final controllerContentViewHandler:Lde/telekom/epub/ui/controller/AbstractControllerContentView$ControllerContentViewHandler;


# direct methods
.method public constructor <init>(Lde/telekom/epub/reader/ReaderOpeningActivity;Lde/telekom/epub/ui/controller/AbstractControllerContentView$ControllerContentViewHandler;)V
    .locals 1

    const/4 v0, 0x0

    .line 92
    invoke-direct {p0, p1, p2, v0}, Lde/telekom/epub/ui/controller/AbstractControllerContentView;-><init>(Lde/telekom/epub/reader/ReaderOpeningActivity;Lde/telekom/epub/ui/controller/AbstractControllerContentView$ControllerContentViewHandler;Lde/telekom/epub/business/beans/BeanCollections;)V

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/reader/ReaderOpeningActivity;Lde/telekom/epub/ui/controller/AbstractControllerContentView$ControllerContentViewHandler;Lde/telekom/epub/business/beans/BeanCollections;)V
    .locals 0

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p2, :cond_0

    if-eqz p1, :cond_0

    .line 108
    iput-object p1, p0, Lde/telekom/epub/ui/controller/AbstractControllerContentView;->activity:Lde/telekom/epub/reader/ReaderOpeningActivity;

    .line 109
    iput-object p2, p0, Lde/telekom/epub/ui/controller/AbstractControllerContentView;->controllerContentViewHandler:Lde/telekom/epub/ui/controller/AbstractControllerContentView$ControllerContentViewHandler;

    .line 110
    iput-object p3, p0, Lde/telekom/epub/ui/controller/AbstractControllerContentView;->collection:Lde/telekom/epub/business/beans/BeanCollections;

    return-void

    .line 106
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "controllerContentViewHandler and activity are not allowed to be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private getLetterForDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/Character;
    .locals 3

    .line 124
    iget-object v0, p0, Lde/telekom/epub/ui/controller/AbstractControllerContentView;->controllerContentViewHandler:Lde/telekom/epub/ui/controller/AbstractControllerContentView$ControllerContentViewHandler;

    invoke-interface {v0}, Lde/telekom/epub/ui/controller/AbstractControllerContentView$ControllerContentViewHandler;->getCurrentOrderBy()Lde/telekom/epub/utils/OrderBy;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    if-nez p1, :cond_1

    return-object v1

    .line 132
    :cond_1
    sget-object v2, Lde/telekom/epub/utils/OrderBy;->AUTHOR:Lde/telekom/epub/utils/OrderBy;

    if-ne v0, v2, :cond_2

    .line 145
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAuthorString()Ljava/lang/String;

    move-result-object p1

    .line 146
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string p1, "#"

    goto :goto_0

    .line 149
    :cond_2
    sget-object v2, Lde/telekom/epub/utils/OrderBy;->TITLE:Lde/telekom/epub/utils/OrderBy;

    if-ne v0, v2, :cond_3

    .line 150
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/controller/AbstractControllerContentView;->trimGroupName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_3
    move-object p1, v1

    :cond_4
    :goto_0
    if-eqz p1, :cond_5

    .line 153
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    .line 154
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p1

    return-object p1

    :cond_5
    return-object v1
.end method


# virtual methods
.method public cleanUp()V
    .locals 1

    const/4 v0, 0x0

    .line 119
    iput-object v0, p0, Lde/telekom/epub/ui/controller/AbstractControllerContentView;->activity:Lde/telekom/epub/reader/ReaderOpeningActivity;

    return-void
.end method

.method public getPositionForLetter(Ljava/lang/Character;)I
    .locals 6

    .line 166
    iget-object v0, p0, Lde/telekom/epub/ui/controller/AbstractControllerContentView;->contentList:Ljava/util/List;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 169
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Character;->charValue()C

    move-result p1

    invoke-static {p1}, Ljava/lang/Character;->getNumericValue(C)I

    move-result p1

    .line 170
    iget-object v0, p0, Lde/telekom/epub/ui/controller/AbstractControllerContentView;->contentList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 171
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/controller/AbstractControllerContentView;->getLetterForDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/Character;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 172
    invoke-virtual {v2}, Ljava/lang/Character;->charValue()C

    move-result v3

    const/4 v4, 0x0

    const-string v5, "#"

    invoke-virtual {v5, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eq v3, v4, :cond_1

    .line 173
    invoke-virtual {v2}, Ljava/lang/Character;->charValue()C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->getNumericValue(C)I

    move-result v2

    if-gt p1, v2, :cond_1

    .line 174
    iget-object p1, p0, Lde/telekom/epub/ui/controller/AbstractControllerContentView;->contentList:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    return p1

    .line 177
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/controller/AbstractControllerContentView;->contentList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    return p1

    :cond_3
    :goto_0
    const/4 p1, -0x1

    return p1
.end method

.method public openContent(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 2

    .line 188
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "klicked on an eBook in the Library"

    invoke-static {v0, v1}, Lde/telekom/epub/utils/wifi/PerformanceLoggerUtil;->logStart(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_0

    return-void

    .line 192
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefRenderingEngineSelection()I

    move-result v0

    sget-object v1, Lde/telekom/epub/application/Globals$ReaderEngines;->LITES_TENG:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget v1, v1, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    if-eq v0, v1, :cond_2

    .line 193
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefRenderingEngineSelection()I

    move-result v0

    sget-object v1, Lde/telekom/epub/application/Globals$ReaderEngines;->LITES_READIUM:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget v1, v1, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    if-ne v0, v1, :cond_1

    goto :goto_0

    .line 196
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/controller/AbstractControllerContentView;->activity:Lde/telekom/epub/reader/ReaderOpeningActivity;

    new-instance v1, Lde/telekom/epub/ui/controller/AbstractControllerContentView$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/controller/AbstractControllerContentView$1;-><init>(Lde/telekom/epub/ui/controller/AbstractControllerContentView;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    invoke-static {v0, p1, v1}, Lde/telekom/epub/reader/ReaderOpeningActivity;->shouldOpenWithLites(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;)V

    goto :goto_1

    .line 194
    :cond_2
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/controller/AbstractControllerContentView;->activity:Lde/telekom/epub/reader/ReaderOpeningActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/reader/ReaderOpeningActivity;->openReader(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    :goto_1
    return-void
.end method

.method public startArchiveFor(Lde/telekom/epub/business/beans/BeanDeliverable;Z[Ljava/lang/String;)V
    .locals 3

    .line 231
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/controller/AbstractControllerContentView;->activity:Lde/telekom/epub/reader/ReaderOpeningActivity;

    const-class v2, Lde/telekom/epub/ui/activities/ArchiveActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 232
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFKeyPublishing()J

    move-result-wide v1

    const-string p1, "de.telekom.epub.intent.EXTRA_PUBLISHING_ID"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 233
    iget-object p1, p0, Lde/telekom/epub/ui/controller/AbstractControllerContentView;->collection:Lde/telekom/epub/business/beans/BeanCollections;

    const-string v1, "de.telekom.epub.intent.EXTRA_COLLECTION"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    if-eqz p2, :cond_0

    const-string p1, "de.telekom.epub.intent.EXTRA_IS_DELETE_MODE"

    .line 235
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string p1, "de.telekom.epub.intent.EXTRA_READY_TO_DELETE_LIST"

    .line 236
    invoke-virtual {v0, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 238
    iget-object p1, p0, Lde/telekom/epub/ui/controller/AbstractControllerContentView;->activity:Lde/telekom/epub/reader/ReaderOpeningActivity;

    const/16 p2, 0x4d2

    invoke-virtual {p1, v0, p2}, Lde/telekom/epub/reader/ReaderOpeningActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    .line 240
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/controller/AbstractControllerContentView;->activity:Lde/telekom/epub/reader/ReaderOpeningActivity;

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->startActivity(Landroid/content/Intent;)V

    :goto_0
    return-void
.end method

.method public startShopForPurchase(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 2

    .line 246
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v0

    invoke-static {v0, v1}, Lde/telekom/epub/business/DataFacade;->getExtractPurchaseUrl(J)Ljava/lang/String;

    move-result-object p1

    .line 247
    iget-object v0, p0, Lde/telekom/epub/ui/controller/AbstractControllerContentView;->activity:Lde/telekom/epub/reader/ReaderOpeningActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/utils/ActivitySwitcher;->startShop(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method protected trimGroupName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p1, :cond_0

    .line 252
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 253
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p1

    const-string v0, "[A-Z\u00c4\u00d6\u00dc]"

    .line 254
    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u00c4"

    const-string v1, "A"

    .line 255
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "\u00d6"

    const-string v1, "O"

    .line 256
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "\u00dc"

    const-string v1, "U"

    .line 257
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const-string p1, "#"

    return-object p1
.end method

.method public updateContentList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;)V"
        }
    .end annotation

    .line 274
    iput-object p1, p0, Lde/telekom/epub/ui/controller/AbstractControllerContentView;->contentList:Ljava/util/List;

    return-void
.end method
