.class public Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;
.super Ljava/lang/Object;
.source "BeanDocumentSettingsPdf.java"


# instance fields
.field private fKeyDeliverable:J

.field private lastZoomFactor:F

.field private primaryKey:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 10
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;->fKeyDeliverable:J

    .line 11
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;->primaryKey:J

    const/high16 v0, 0x3f800000    # 1.0f

    .line 12
    iput v0, p0, Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;->lastZoomFactor:F

    return-void
.end method


# virtual methods
.method public getLastZoomFactor()F
    .locals 1

    .line 36
    iget v0, p0, Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;->lastZoomFactor:F

    return v0
.end method

.method public getPrimaryKey()J
    .locals 2

    .line 26
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;->primaryKey:J

    return-wide v0
.end method

.method public getfKeyDeliverable()J
    .locals 2

    .line 16
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;->fKeyDeliverable:J

    return-wide v0
.end method

.method public setLastZoomFactor(F)V
    .locals 0

    .line 41
    iput p1, p0, Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;->lastZoomFactor:F

    return-void
.end method

.method public setPrimaryKey(J)V
    .locals 0

    .line 31
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;->primaryKey:J

    return-void
.end method

.method public setfKeyDeliverable(J)V
    .locals 0

    .line 21
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;->fKeyDeliverable:J

    return-void
.end method
