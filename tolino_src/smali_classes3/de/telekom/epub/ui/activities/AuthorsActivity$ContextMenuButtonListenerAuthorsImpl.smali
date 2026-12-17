.class Lde/telekom/epub/ui/activities/AuthorsActivity$ContextMenuButtonListenerAuthorsImpl;
.super Ljava/lang/Object;
.source "AuthorsActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForAuthors$ContextMenuButtonListenerAuthors;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/AuthorsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ContextMenuButtonListenerAuthorsImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/AuthorsActivity;)V
    .locals 0

    .line 116
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$ContextMenuButtonListenerAuthorsImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/AuthorsActivity;Lde/telekom/epub/ui/activities/AuthorsActivity$1;)V
    .locals 0

    .line 116
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/AuthorsActivity$ContextMenuButtonListenerAuthorsImpl;-><init>(Lde/telekom/epub/ui/activities/AuthorsActivity;)V

    return-void
.end method

.method private startBulkAction(Lde/telekom/epub/business/beans/BeanAuthor;I)V
    .locals 5

    .line 136
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 137
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanAuthor;->getPrimaryKeysOfAggregatedAuthors()Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 138
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    .line 139
    invoke-static {v1, p2, v2}, Lde/telekom/epub/business/DataFacade;->getDeliverablesByAuthors(Ljava/util/List;ILde/telekom/epub/utils/OrderBy;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    .line 141
    :cond_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanAuthor;->getPrimaryKey()J

    move-result-wide v3

    invoke-static {v3, v4, p2, v2}, Lde/telekom/epub/business/DataFacade;->getDeliverablesByAuthor(JILde/telekom/epub/utils/OrderBy;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 143
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$ContextMenuButtonListenerAuthorsImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p2, v1}, Lde/telekom/epub/ui/activities/AuthorsActivity;->startBulkAction(Ljava/util/List;IZ)V

    return-void
.end method


# virtual methods
.method public onContentToBeRefreshed()V
    .locals 0

    return-void
.end method

.method public onPressedButtonContextMenuDownloadAll(Lde/telekom/epub/business/beans/BeanAuthor;)V
    .locals 1

    .line 131
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$ContextMenuButtonListenerAuthorsImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->resetCurrentActionType()V

    const/4 v0, 0x1

    .line 132
    invoke-direct {p0, p1, v0}, Lde/telekom/epub/ui/activities/AuthorsActivity$ContextMenuButtonListenerAuthorsImpl;->startBulkAction(Lde/telekom/epub/business/beans/BeanAuthor;I)V

    return-void
.end method

.method public onPressedButtonContextMenuUploadAll(Lde/telekom/epub/business/beans/BeanAuthor;)V
    .locals 1

    .line 125
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$ContextMenuButtonListenerAuthorsImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->resetCurrentActionType()V

    const/4 v0, 0x2

    .line 126
    invoke-direct {p0, p1, v0}, Lde/telekom/epub/ui/activities/AuthorsActivity$ContextMenuButtonListenerAuthorsImpl;->startBulkAction(Lde/telekom/epub/business/beans/BeanAuthor;I)V

    return-void
.end method
