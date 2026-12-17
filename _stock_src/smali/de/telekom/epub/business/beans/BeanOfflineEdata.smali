.class public Lde/telekom/epub/business/beans/BeanOfflineEdata;
.super Ljava/lang/Object;
.source "BeanOfflineEdata.java"


# instance fields
.field private fkDeliverable:J

.field private pkOfflineEdta:J


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getFkDeliverable()J
    .locals 2

    .line 11
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanOfflineEdata;->fkDeliverable:J

    return-wide v0
.end method

.method public getPkOfflineEdta()J
    .locals 2

    .line 16
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanOfflineEdata;->pkOfflineEdta:J

    return-wide v0
.end method

.method public setFkDeliverable(J)V
    .locals 0

    .line 21
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanOfflineEdata;->fkDeliverable:J

    return-void
.end method

.method public setPkOfflineEdta(J)V
    .locals 0

    .line 26
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanOfflineEdata;->pkOfflineEdta:J

    return-void
.end method
