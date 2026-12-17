.class public Lde/telekom/epub/business/parser/DeliverableContentValues;
.super Ljava/lang/Object;
.source "DeliverableContentValues.java"


# instance fields
.field private authorsOfDeliverable:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation
.end field

.field private deliverableContentValues:Landroid/content/ContentValues;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAuthorsOfDeliverable()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation

    .line 24
    iget-object v0, p0, Lde/telekom/epub/business/parser/DeliverableContentValues;->authorsOfDeliverable:Ljava/util/List;

    if-nez v0, :cond_0

    .line 25
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/parser/DeliverableContentValues;->authorsOfDeliverable:Ljava/util/List;

    .line 27
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/parser/DeliverableContentValues;->authorsOfDeliverable:Ljava/util/List;

    return-object v0
.end method

.method public getDeliverableContentValues()Landroid/content/ContentValues;
    .locals 1

    .line 36
    iget-object v0, p0, Lde/telekom/epub/business/parser/DeliverableContentValues;->deliverableContentValues:Landroid/content/ContentValues;

    if-nez v0, :cond_0

    .line 37
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/parser/DeliverableContentValues;->deliverableContentValues:Landroid/content/ContentValues;

    .line 39
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/parser/DeliverableContentValues;->deliverableContentValues:Landroid/content/ContentValues;

    return-object v0
.end method

.method public log()V
    .locals 5

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "##2a authorsOfDeliverable ##"

    .line 61
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 62
    iget-object v1, p0, Lde/telekom/epub/business/parser/DeliverableContentValues;->authorsOfDeliverable:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    const-string v4, "# %s"

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/ContentValues;

    new-array v3, v3, [Ljava/lang/Object;

    .line 63
    invoke-virtual {v2}, Landroid/content/ContentValues;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v3, v0

    invoke-static {v4, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "##2b deliverableContentValues ##"

    .line 66
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    new-array v1, v3, [Ljava/lang/Object;

    .line 67
    iget-object v2, p0, Lde/telekom/epub/business/parser/DeliverableContentValues;->deliverableContentValues:Landroid/content/ContentValues;

    invoke-virtual {v2}, Landroid/content/ContentValues;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v0

    invoke-static {v4, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public setAuthorsOfDeliverable(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;)V"
        }
    .end annotation

    .line 48
    iput-object p1, p0, Lde/telekom/epub/business/parser/DeliverableContentValues;->authorsOfDeliverable:Ljava/util/List;

    return-void
.end method

.method public setDeliverableContentValues(Landroid/content/ContentValues;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lde/telekom/epub/business/parser/DeliverableContentValues;->deliverableContentValues:Landroid/content/ContentValues;

    return-void
.end method
