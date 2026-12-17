.class public Lde/telekom/epub/persistence/db/DownloadInfo;
.super Ljava/lang/Object;
.source "DownloadInfo.java"


# static fields
.field public static final DOWNLOAD_INFO_UUID:Ljava/lang/String; = "uuid"

.field public static final DOWNLOAD_LOCATION_BOSH:Ljava/lang/String; = "bosh"

.field public static final DOWNLOAD_LOCATION_CDP:Ljava/lang/String; = "cdp"

.field public static final DOWNLOAD_LOCATION_EXTERN:Ljava/lang/String; = "extern"

.field public static final DOWNLOAD_LOCATION_UNDEFINED:Ljava/lang/String; = "undefined"


# instance fields
.field private algorithm:Ljava/lang/String;

.field private contentUrl:Ljava/lang/String;

.field private deliverableId:Ljava/lang/Long;

.field private drmKeys:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private encryptionKey:Ljava/lang/String;

.field private encryptionType:Ljava/lang/String;

.field private fileSize:Ljava/lang/Long;

.field private format:Ljava/lang/String;

.field private initializationVector:Ljava/lang/String;

.field private location:Ljava/lang/String;

.field private primaryKey:I

.field private trackNo:Ljava/lang/Integer;

.field private uuid:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 61
    iput v0, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->primaryKey:I

    const-wide/16 v0, -0x1

    .line 62
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->deliverableId:Ljava/lang/Long;

    const-string v0, ""

    .line 63
    iput-object v0, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->uuid:Ljava/lang/String;

    const/4 v0, 0x0

    .line 64
    iput-object v0, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->contentUrl:Ljava/lang/String;

    .line 65
    iput-object v0, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->fileSize:Ljava/lang/Long;

    const-string/jumbo v1, "undefined"

    .line 66
    iput-object v1, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->location:Ljava/lang/String;

    .line 67
    iput-object v0, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->format:Ljava/lang/String;

    .line 68
    iput-object v0, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->trackNo:Ljava/lang/Integer;

    .line 69
    iput-object v0, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->encryptionType:Ljava/lang/String;

    .line 70
    iput-object v0, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->encryptionKey:Ljava/lang/String;

    .line 71
    iput-object v0, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->initializationVector:Ljava/lang/String;

    .line 72
    iput-object v0, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->algorithm:Ljava/lang/String;

    .line 73
    iput-object v0, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->drmKeys:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(ILjava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Long;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 89
    iput p1, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->primaryKey:I

    .line 90
    iput-object p2, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->deliverableId:Ljava/lang/Long;

    .line 91
    iput-object p3, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->uuid:Ljava/lang/String;

    .line 92
    iput-object p4, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->contentUrl:Ljava/lang/String;

    .line 93
    iput-object p5, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->fileSize:Ljava/lang/Long;

    .line 94
    iput-object p6, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->location:Ljava/lang/String;

    .line 95
    iput-object p7, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->format:Ljava/lang/String;

    .line 96
    iput-object p8, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->trackNo:Ljava/lang/Integer;

    .line 97
    iput-object p9, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->encryptionType:Ljava/lang/String;

    .line 98
    iput-object p10, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->encryptionKey:Ljava/lang/String;

    .line 99
    iput-object p11, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->initializationVector:Ljava/lang/String;

    .line 100
    iput-object p12, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->algorithm:Ljava/lang/String;

    .line 101
    iput-object p13, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->drmKeys:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public getAlgorithm()Ljava/lang/String;
    .locals 1

    .line 238
    iget-object v0, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->algorithm:Ljava/lang/String;

    return-object v0
.end method

.method public getContentUrl()Ljava/lang/String;
    .locals 1

    .line 132
    iget-object v0, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->contentUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getDeliverableId()Ljava/lang/Long;
    .locals 1

    .line 113
    iget-object v0, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->deliverableId:Ljava/lang/Long;

    return-object v0
.end method

.method public getDrmKeys()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 251
    iget-object v0, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->drmKeys:Ljava/util/Map;

    return-object v0
.end method

.method public getEncryptionKey()Ljava/lang/String;
    .locals 1

    .line 215
    iget-object v0, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->encryptionKey:Ljava/lang/String;

    return-object v0
.end method

.method public getEncryptionType()Ljava/lang/String;
    .locals 1

    .line 204
    iget-object v0, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->encryptionType:Ljava/lang/String;

    return-object v0
.end method

.method public getFileSize()Ljava/lang/Long;
    .locals 1

    .line 147
    iget-object v0, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->fileSize:Ljava/lang/Long;

    return-object v0
.end method

.method public getFormat()Ljava/lang/String;
    .locals 1

    .line 181
    iget-object v0, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->format:Ljava/lang/String;

    return-object v0
.end method

.method public getInitializationVector()Ljava/lang/String;
    .locals 1

    .line 226
    iget-object v0, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->initializationVector:Ljava/lang/String;

    return-object v0
.end method

.method public getLocation()Ljava/lang/String;
    .locals 1

    .line 160
    iget-object v0, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->location:Ljava/lang/String;

    return-object v0
.end method

.method public getPrimaryKey()I
    .locals 1

    .line 105
    iget v0, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->primaryKey:I

    return v0
.end method

.method public getTrackNo()Ljava/lang/Integer;
    .locals 1

    .line 193
    iget-object v0, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->trackNo:Ljava/lang/Integer;

    return-object v0
.end method

.method public getUuid()Ljava/lang/String;
    .locals 1

    .line 121
    iget-object v0, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->uuid:Ljava/lang/String;

    return-object v0
.end method

.method public setAlgorithm(Ljava/lang/String;)V
    .locals 0

    .line 242
    iput-object p1, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->algorithm:Ljava/lang/String;

    return-void
.end method

.method public setContentUrl(Ljava/lang/String;)V
    .locals 0

    .line 136
    iput-object p1, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->contentUrl:Ljava/lang/String;

    return-void
.end method

.method public setDeliverableId(Ljava/lang/Long;)V
    .locals 0

    .line 117
    iput-object p1, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->deliverableId:Ljava/lang/Long;

    return-void
.end method

.method public setDrmKeys(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 255
    iput-object p1, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->drmKeys:Ljava/util/Map;

    return-void
.end method

.method public setEncryptionKey(Ljava/lang/String;)V
    .locals 0

    .line 219
    iput-object p1, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->encryptionKey:Ljava/lang/String;

    return-void
.end method

.method public setEncryptionType(Ljava/lang/String;)V
    .locals 0

    .line 208
    iput-object p1, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->encryptionType:Ljava/lang/String;

    return-void
.end method

.method public setFileSize(Ljava/lang/Long;)V
    .locals 0

    .line 151
    iput-object p1, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->fileSize:Ljava/lang/Long;

    return-void
.end method

.method public setFormat(Ljava/lang/String;)V
    .locals 0

    .line 185
    iput-object p1, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->format:Ljava/lang/String;

    return-void
.end method

.method public setInitializationVector(Ljava/lang/String;)V
    .locals 0

    .line 230
    iput-object p1, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->initializationVector:Ljava/lang/String;

    return-void
.end method

.method public setLocation(Ljava/lang/String;)V
    .locals 1

    const-string v0, "bosh"

    .line 164
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "cdp"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "extern"

    .line 165
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string/jumbo p1, "undefined"

    .line 168
    :cond_0
    iput-object p1, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->location:Ljava/lang/String;

    return-void
.end method

.method public setPrimaryKey(I)V
    .locals 0

    .line 109
    iput p1, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->primaryKey:I

    return-void
.end method

.method public setTrackNo(Ljava/lang/Integer;)V
    .locals 0

    .line 197
    iput-object p1, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->trackNo:Ljava/lang/Integer;

    return-void
.end method

.method public setUuid(Ljava/lang/String;)V
    .locals 0

    .line 125
    iput-object p1, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->uuid:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 260
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DownloadInfo{primaryKey="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->primaryKey:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", deliverableId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->deliverableId:Ljava/lang/Long;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", uuid=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->uuid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", contentUrl=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->contentUrl:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", fileSize="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->fileSize:Ljava/lang/Long;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", location=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->location:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", format=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->format:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", trackNo="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->trackNo:Ljava/lang/Integer;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", encryptionType=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->encryptionType:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", encryptionKey=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->encryptionKey:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", initializationVector=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->initializationVector:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", algorithm=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->algorithm:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", drmKeys=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/persistence/db/DownloadInfo;->drmKeys:Ljava/util/Map;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
