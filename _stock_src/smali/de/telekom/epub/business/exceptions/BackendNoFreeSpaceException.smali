.class public Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;
.super Lde/telekom/epub/business/exceptions/BackendException;
.source "BackendNoFreeSpaceException.java"


# static fields
.field private static final serialVersionUID:J = 0x24ca2aba2d54cd7fL


# instance fields
.field private deliverableTile:Ljava/lang/String;

.field private isDictionaryDownload:Z

.field private final sizeNeeded:J


# direct methods
.method public constructor <init>()V
    .locals 2

    const-string/jumbo v0, "there is no free memory-space on the SDCatd"

    .line 20
    invoke-direct {p0, v0}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 16
    iput-boolean v0, p0, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;->isDictionaryDownload:Z

    const-wide/16 v0, 0x0

    .line 21
    iput-wide v0, p0, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;->sizeNeeded:J

    return-void
.end method

.method public constructor <init>(J)V
    .locals 1

    const-string/jumbo v0, "there is no free memory-space on the SDCatd"

    .line 33
    invoke-direct {p0, v0}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 16
    iput-boolean v0, p0, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;->isDictionaryDownload:Z

    .line 34
    iput-wide p1, p0, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;->sizeNeeded:J

    return-void
.end method

.method public constructor <init>(JLjava/lang/String;)V
    .locals 1

    const-string/jumbo v0, "there is no free memory-space on the SDCatd"

    .line 39
    invoke-direct {p0, v0}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 16
    iput-boolean v0, p0, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;->isDictionaryDownload:Z

    .line 40
    iput-wide p1, p0, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;->sizeNeeded:J

    .line 41
    iput-object p3, p0, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;->deliverableTile:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    const-string/jumbo v0, "there is no free memory-space on the SDCatd"

    .line 46
    invoke-direct {p0, v0}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 16
    iput-boolean v0, p0, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;->isDictionaryDownload:Z

    const-wide/16 v0, 0x0

    .line 47
    iput-wide v0, p0, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;->sizeNeeded:J

    .line 48
    iput-object p1, p0, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;->deliverableTile:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 2

    const-string/jumbo v0, "there is no free memory-space on the SDCatd"

    .line 26
    invoke-direct {p0, v0}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 16
    iput-boolean v0, p0, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;->isDictionaryDownload:Z

    const-wide/16 v0, 0x0

    .line 27
    iput-wide v0, p0, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;->sizeNeeded:J

    .line 28
    iput-boolean p1, p0, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;->isDictionaryDownload:Z

    return-void
.end method


# virtual methods
.method public getDeliverableTitle()Ljava/lang/String;
    .locals 1

    .line 53
    iget-object v0, p0, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;->deliverableTile:Ljava/lang/String;

    return-object v0
.end method

.method public getSizeNeeded()J
    .locals 2

    .line 58
    iget-wide v0, p0, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;->sizeNeeded:J

    return-wide v0
.end method

.method public isDictionaryDownload()Z
    .locals 1

    .line 63
    iget-boolean v0, p0, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;->isDictionaryDownload:Z

    return v0
.end method

.method public setDeliverableTitle(Ljava/lang/String;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;->deliverableTile:Ljava/lang/String;

    return-void
.end method
