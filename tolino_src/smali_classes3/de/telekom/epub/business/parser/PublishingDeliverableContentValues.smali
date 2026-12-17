.class public Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;
.super Ljava/lang/Object;
.source "PublishingDeliverableContentValues.java"


# instance fields
.field private authorsOfPublishing:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation
.end field

.field private deletionContainer:Z

.field private deletionItems:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;",
            ">;"
        }
    .end annotation
.end field

.field private deliverablesContentValues:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/parser/DeliverableContentValues;",
            ">;"
        }
    .end annotation
.end field

.field private publishingContentValues:Landroid/content/ContentValues;

.field private resellerId:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->publishingContentValues:Landroid/content/ContentValues;

    .line 23
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->deliverablesContentValues:Ljava/util/List;

    .line 24
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->authorsOfPublishing:Ljava/util/List;

    .line 25
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->deletionItems:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 26
    iput-boolean v0, p0, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->deletionContainer:Z

    const/4 v0, -0x1

    .line 27
    iput v0, p0, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->resellerId:I

    return-void
.end method


# virtual methods
.method public getAuthorsOfPublishing()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation

    .line 34
    iget-object v0, p0, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->authorsOfPublishing:Ljava/util/List;

    return-object v0
.end method

.method public getDeletionsItems()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;",
            ">;"
        }
    .end annotation

    .line 39
    iget-object v0, p0, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->deletionItems:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    .line 40
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->deletionItems:Ljava/util/ArrayList;

    .line 42
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->deletionItems:Ljava/util/ArrayList;

    return-object v0
.end method

.method public getDeliverablesContentValues()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/parser/DeliverableContentValues;",
            ">;"
        }
    .end annotation

    .line 51
    iget-object v0, p0, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->deliverablesContentValues:Ljava/util/List;

    return-object v0
.end method

.method public getPublishingContentValues()Landroid/content/ContentValues;
    .locals 1

    .line 60
    iget-object v0, p0, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->publishingContentValues:Landroid/content/ContentValues;

    return-object v0
.end method

.method public getResellerId()I
    .locals 1

    .line 65
    iget v0, p0, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->resellerId:I

    return v0
.end method

.method public isDeleteContainer()Z
    .locals 1

    .line 74
    iget-boolean v0, p0, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->deletionContainer:Z

    return v0
.end method

.method public log()V
    .locals 5

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    .line 131
    iget-object v2, p0, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->publishingContentValues:Landroid/content/ContentValues;

    invoke-virtual {v2}, Landroid/content/ContentValues;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "##1 publishingContentValues %s"

    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    new-array v1, v3, [Ljava/lang/Object;

    const-string v2, "##2 deliverablesContentValues ##"

    .line 132
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 133
    iget-object v1, p0, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->deliverablesContentValues:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/parser/DeliverableContentValues;

    .line 134
    invoke-virtual {v2}, Lde/telekom/epub/business/parser/DeliverableContentValues;->log()V

    goto :goto_0

    :cond_0
    new-array v1, v3, [Ljava/lang/Object;

    const-string v2, "##3 authorsOfPublishing ##"

    .line 137
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 138
    iget-object v1, p0, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->authorsOfPublishing:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/ContentValues;

    new-array v4, v0, [Ljava/lang/Object;

    .line 139
    invoke-virtual {v2}, Landroid/content/ContentValues;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v4, v3

    const-string v2, "# %s "

    invoke-static {v2, v4}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-array v1, v3, [Ljava/lang/Object;

    const-string v2, "##4 deletionItems ##"

    .line 142
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 143
    iget-object v1, p0, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->deletionItems:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;

    new-array v4, v0, [Ljava/lang/Object;

    .line 144
    invoke-virtual {v2}, Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v4, v3

    const-string v2, "# %s"

    invoke-static {v2, v4}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_2

    :cond_2
    new-array v1, v3, [Ljava/lang/Object;

    const-string v2, "##5 ResellerId ##"

    .line 147
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    new-array v0, v0, [Ljava/lang/Object;

    .line 148
    iget v1, p0, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->resellerId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v3

    const-string v1, "# rID: %d"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public setAuthorsPublishing(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;)V"
        }
    .end annotation

    .line 83
    iput-object p1, p0, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->authorsOfPublishing:Ljava/util/List;

    return-void
.end method

.method public setDeleteEntries(Z)V
    .locals 0

    .line 92
    iput-boolean p1, p0, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->deletionContainer:Z

    return-void
.end method

.method public setDeletionItems(Ljava/util/ArrayList;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;",
            ">;)V"
        }
    .end annotation

    .line 97
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    .line 98
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "%d deliverables to be deleted: "

    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 99
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;

    new-array v4, v0, [Ljava/lang/Object;

    .line 100
    invoke-virtual {v2}, Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v4, v3

    const-string v2, "%s"

    invoke-static {v2, v4}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 104
    :cond_0
    iput-object p1, p0, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->deletionItems:Ljava/util/ArrayList;

    return-void
.end method

.method public setDeliverablesContentValues(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/parser/DeliverableContentValues;",
            ">;)V"
        }
    .end annotation

    .line 113
    iput-object p1, p0, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->deliverablesContentValues:Ljava/util/List;

    return-void
.end method

.method public setPublishingContentValues(Landroid/content/ContentValues;)V
    .locals 0

    .line 122
    iput-object p1, p0, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->publishingContentValues:Landroid/content/ContentValues;

    return-void
.end method

.method public setResellerId(I)V
    .locals 0

    .line 127
    iput p1, p0, Lde/telekom/epub/business/parser/PublishingDeliverableContentValues;->resellerId:I

    return-void
.end method
