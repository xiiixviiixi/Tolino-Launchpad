.class public Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;
.super Ljava/lang/Object;
.source "BeanPendingDeliverableDeletion.java"


# instance fields
.field private deliverableId:Ljava/lang/String;

.field private lastUploadAttemptTimestamp:J

.field private primaryKey:J

.field private retryCounter:I

.field private transactionId:Ljava/lang/String;

.field private uuid:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 10
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;->primaryKey:J

    const/4 v0, 0x0

    .line 14
    iput v0, p0, Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;->retryCounter:I

    const-wide/16 v0, 0x0

    .line 15
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;->lastUploadAttemptTimestamp:J

    return-void
.end method


# virtual methods
.method public getDeliverableId()Ljava/lang/String;
    .locals 1

    .line 19
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;->deliverableId:Ljava/lang/String;

    return-object v0
.end method

.method public getLastUploadAttemptTimestamp()J
    .locals 2

    .line 31
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;->lastUploadAttemptTimestamp:J

    return-wide v0
.end method

.method public getPrimaryKey()J
    .locals 2

    .line 36
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;->primaryKey:J

    return-wide v0
.end method

.method public getRetryCounter()I
    .locals 1

    .line 41
    iget v0, p0, Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;->retryCounter:I

    return v0
.end method

.method public getTransactionId()Ljava/lang/String;
    .locals 1

    .line 23
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;->transactionId:Ljava/lang/String;

    return-object v0
.end method

.method public getUuid()Ljava/lang/String;
    .locals 1

    .line 27
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;->uuid:Ljava/lang/String;

    return-object v0
.end method

.method public setDeliverableId(Ljava/lang/String;)V
    .locals 0

    .line 46
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;->deliverableId:Ljava/lang/String;

    return-void
.end method

.method public setLastUploadAttemptTimestamp(J)V
    .locals 0

    .line 58
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;->lastUploadAttemptTimestamp:J

    return-void
.end method

.method public setPrimaryKey(J)V
    .locals 0

    .line 63
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;->primaryKey:J

    return-void
.end method

.method public setRetryCounter(I)V
    .locals 0

    .line 68
    iput p1, p0, Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;->retryCounter:I

    return-void
.end method

.method public setTransactionId(Ljava/lang/String;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;->transactionId:Ljava/lang/String;

    return-void
.end method

.method public setUuid(Ljava/lang/String;)V
    .locals 0

    .line 54
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanPendingDeliverableDeletion;->uuid:Ljava/lang/String;

    return-void
.end method
