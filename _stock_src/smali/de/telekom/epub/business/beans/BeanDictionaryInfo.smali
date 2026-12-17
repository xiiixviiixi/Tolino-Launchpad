.class public Lde/telekom/epub/business/beans/BeanDictionaryInfo;
.super Ljava/lang/Object;
.source "BeanDictionaryInfo.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field private checksum:Ljava/lang/String;

.field private checksumUpdate:Ljava/lang/String;

.field private dictionaryId:J

.field private downloadFileSize:J

.field private downloadFileSizeUpdate:J

.field private downloadUrl:Ljava/lang/String;

.field private downloadUrlUpdate:Ljava/lang/String;

.field private filename:Ljava/lang/String;

.field private filenameUpdate:Ljava/lang/String;

.field private isLocal:Z

.field private isSwapped:Z

.field private isUpdateAvailable:Z

.field private languageOne:Ljava/lang/String;

.field private languageTwo:Ljava/lang/String;

.field private lastModified:J

.field private lastModifiedUpdate:J

.field private pkDictionaryInfo:J

.field private shouldShowUpdateDialog:Z


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 9
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->pkDictionaryInfo:J

    const-string v2, ""

    .line 10
    iput-object v2, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->downloadUrl:Ljava/lang/String;

    .line 11
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->dictionaryId:J

    .line 12
    iput-object v2, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->filename:Ljava/lang/String;

    .line 13
    iput-object v2, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->checksum:Ljava/lang/String;

    .line 14
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->downloadFileSize:J

    .line 15
    iput-object v2, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->languageOne:Ljava/lang/String;

    .line 16
    iput-object v2, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->languageTwo:Ljava/lang/String;

    .line 21
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->lastModified:J

    .line 24
    iput-object v2, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->downloadUrlUpdate:Ljava/lang/String;

    .line 25
    iput-object v2, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->filenameUpdate:Ljava/lang/String;

    .line 26
    iput-object v2, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->checksumUpdate:Ljava/lang/String;

    .line 27
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->downloadFileSizeUpdate:J

    .line 28
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->lastModifiedUpdate:J

    const/4 v0, 0x0

    .line 33
    iput-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isLocal:Z

    .line 38
    iput-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isUpdateAvailable:Z

    .line 39
    iput-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->shouldShowUpdateDialog:Z

    .line 45
    iput-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isSwapped:Z

    return-void
.end method


# virtual methods
.method public clone()Lde/telekom/epub/business/beans/BeanDictionaryInfo;
    .locals 3

    .line 50
    new-instance v0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-direct {v0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;-><init>()V

    .line 51
    iget-object v1, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->filename:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setFilename(Ljava/lang/String;)V

    .line 52
    iget-object v1, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->filenameUpdate:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setFilenameUpdate(Ljava/lang/String;)V

    .line 53
    iget-boolean v1, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isSwapped:Z

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setSwap(Z)V

    .line 54
    iget-object v1, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->checksum:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setChecksum(Ljava/lang/String;)V

    .line 55
    iget-object v1, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->checksumUpdate:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setChecksumUpdate(Ljava/lang/String;)V

    .line 56
    iget-wide v1, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->dictionaryId:J

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setDictionaryId(J)V

    .line 57
    iget-wide v1, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->pkDictionaryInfo:J

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setPrimaryKey(J)V

    .line 58
    iget-object v1, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->languageOne:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setLanguageOne(Ljava/lang/String;)V

    .line 59
    iget-object v1, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->languageTwo:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setLanguageTwo(Ljava/lang/String;)V

    .line 60
    iget-boolean v1, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isLocal:Z

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setLocal(Z)V

    .line 61
    iget-boolean v1, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isUpdateAvailable:Z

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setUpdateAvailable(Z)V

    .line 62
    iget-wide v1, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->downloadFileSize:J

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setDownloadFileSize(J)V

    .line 63
    iget-wide v1, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->downloadFileSizeUpdate:J

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setDownloadFileSizeUpdate(J)V

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 7
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->clone()Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    move-result-object v0

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    return v1

    .line 79
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    return v1

    .line 82
    :cond_2
    check-cast p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    .line 83
    iget-object v2, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->checksum:Ljava/lang/String;

    if-nez v2, :cond_3

    .line 84
    iget-object v2, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->checksum:Ljava/lang/String;

    if-eqz v2, :cond_4

    return v1

    .line 87
    :cond_3
    iget-object v3, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->checksum:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    return v1

    .line 90
    :cond_4
    iget-object v2, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->checksumUpdate:Ljava/lang/String;

    if-nez v2, :cond_5

    .line 91
    iget-object v2, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->checksumUpdate:Ljava/lang/String;

    if-eqz v2, :cond_6

    return v1

    .line 94
    :cond_5
    iget-object v3, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->checksumUpdate:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    return v1

    .line 97
    :cond_6
    iget-wide v2, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->dictionaryId:J

    iget-wide v4, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->dictionaryId:J

    cmp-long v6, v2, v4

    if-eqz v6, :cond_7

    return v1

    .line 100
    :cond_7
    iget-wide v2, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->downloadFileSize:J

    iget-wide v4, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->downloadFileSize:J

    cmp-long v6, v2, v4

    if-eqz v6, :cond_8

    return v1

    .line 103
    :cond_8
    iget-wide v2, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->downloadFileSizeUpdate:J

    iget-wide v4, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->downloadFileSizeUpdate:J

    cmp-long v6, v2, v4

    if-eqz v6, :cond_9

    return v1

    .line 106
    :cond_9
    iget-object v2, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->downloadUrl:Ljava/lang/String;

    if-nez v2, :cond_a

    .line 107
    iget-object v2, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->downloadUrl:Ljava/lang/String;

    if-eqz v2, :cond_b

    return v1

    .line 110
    :cond_a
    iget-object v3, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->downloadUrl:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b

    return v1

    .line 113
    :cond_b
    iget-object v2, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->downloadUrlUpdate:Ljava/lang/String;

    if-nez v2, :cond_c

    .line 114
    iget-object v2, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->downloadUrlUpdate:Ljava/lang/String;

    if-eqz v2, :cond_d

    return v1

    .line 117
    :cond_c
    iget-object v3, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->downloadUrlUpdate:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_d

    return v1

    .line 120
    :cond_d
    iget-object v2, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->filename:Ljava/lang/String;

    if-nez v2, :cond_e

    .line 121
    iget-object v2, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->filename:Ljava/lang/String;

    if-eqz v2, :cond_f

    return v1

    .line 124
    :cond_e
    iget-object v3, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->filename:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_f

    return v1

    .line 127
    :cond_f
    iget-object v2, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->filenameUpdate:Ljava/lang/String;

    if-nez v2, :cond_10

    .line 128
    iget-object v2, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->filenameUpdate:Ljava/lang/String;

    if-eqz v2, :cond_11

    return v1

    .line 131
    :cond_10
    iget-object v3, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->filenameUpdate:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_11

    return v1

    .line 134
    :cond_11
    iget-boolean v2, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isLocal:Z

    iget-boolean v3, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isLocal:Z

    if-eq v2, v3, :cond_12

    return v1

    .line 137
    :cond_12
    iget-boolean v2, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isSwapped:Z

    iget-boolean v3, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isSwapped:Z

    if-eq v2, v3, :cond_13

    return v1

    .line 140
    :cond_13
    iget-boolean v2, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isUpdateAvailable:Z

    iget-boolean v3, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isUpdateAvailable:Z

    if-eq v2, v3, :cond_14

    return v1

    .line 143
    :cond_14
    iget-object v2, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->languageOne:Ljava/lang/String;

    if-nez v2, :cond_15

    .line 144
    iget-object v2, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->languageOne:Ljava/lang/String;

    if-eqz v2, :cond_16

    return v1

    .line 147
    :cond_15
    iget-object v3, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->languageOne:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_16

    return v1

    .line 150
    :cond_16
    iget-object v2, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->languageTwo:Ljava/lang/String;

    if-nez v2, :cond_17

    .line 151
    iget-object v2, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->languageTwo:Ljava/lang/String;

    if-eqz v2, :cond_18

    return v1

    .line 154
    :cond_17
    iget-object v3, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->languageTwo:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_18

    return v1

    .line 157
    :cond_18
    iget-wide v2, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->lastModified:J

    iget-wide v4, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->lastModified:J

    cmp-long v6, v2, v4

    if-eqz v6, :cond_19

    return v1

    .line 160
    :cond_19
    iget-wide v2, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->lastModifiedUpdate:J

    iget-wide v4, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->lastModifiedUpdate:J

    cmp-long v6, v2, v4

    if-eqz v6, :cond_1a

    return v1

    .line 163
    :cond_1a
    iget-wide v2, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->pkDictionaryInfo:J

    iget-wide v4, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->pkDictionaryInfo:J

    cmp-long v6, v2, v4

    if-eqz v6, :cond_1b

    return v1

    .line 166
    :cond_1b
    iget-boolean v2, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->shouldShowUpdateDialog:Z

    iget-boolean p1, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->shouldShowUpdateDialog:Z

    if-eq v2, p1, :cond_1c

    return v1

    :cond_1c
    return v0
.end method

.method public getChecksum()Ljava/lang/String;
    .locals 1

    .line 174
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->checksum:Ljava/lang/String;

    return-object v0
.end method

.method public getChecksumUpdate()Ljava/lang/String;
    .locals 1

    .line 179
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->checksumUpdate:Ljava/lang/String;

    return-object v0
.end method

.method public getDictionaryId()J
    .locals 2

    .line 184
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->dictionaryId:J

    return-wide v0
.end method

.method public getDownloadFileSize()J
    .locals 2

    .line 189
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->downloadFileSize:J

    return-wide v0
.end method

.method public getDownloadFileSizeUpdate()J
    .locals 2

    .line 194
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->downloadFileSizeUpdate:J

    return-wide v0
.end method

.method public getDownloadUrl()Ljava/lang/String;
    .locals 1

    .line 199
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->downloadUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getDownloadUrlUpdate()Ljava/lang/String;
    .locals 1

    .line 204
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->downloadUrlUpdate:Ljava/lang/String;

    return-object v0
.end method

.method public getFilename()Ljava/lang/String;
    .locals 1

    .line 209
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->filename:Ljava/lang/String;

    return-object v0
.end method

.method public getFilenameUpdate()Ljava/lang/String;
    .locals 1

    .line 214
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->filenameUpdate:Ljava/lang/String;

    return-object v0
.end method

.method public getLanguageInCustomOrder(Z)Ljava/lang/String;
    .locals 1

    .line 225
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isTranslationDictionary()Z

    move-result v0

    if-eqz v0, :cond_2

    if-eqz p1, :cond_0

    .line 226
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isSwapped:Z

    if-nez v0, :cond_1

    :cond_0
    if-nez p1, :cond_2

    iget-boolean p1, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isSwapped:Z

    if-nez p1, :cond_2

    .line 227
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->languageTwo:Ljava/lang/String;

    return-object p1

    .line 230
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->languageOne:Ljava/lang/String;

    return-object p1
.end method

.method public getLanguageOne()Ljava/lang/String;
    .locals 1

    .line 235
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->languageOne:Ljava/lang/String;

    return-object v0
.end method

.method public getLanguageTwo()Ljava/lang/String;
    .locals 1

    .line 240
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->languageTwo:Ljava/lang/String;

    return-object v0
.end method

.method public getLastModified()J
    .locals 2

    .line 245
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->lastModified:J

    return-wide v0
.end method

.method public getLastModifiedUpdate()J
    .locals 2

    .line 250
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->lastModifiedUpdate:J

    return-wide v0
.end method

.method public getPrimaryKey()J
    .locals 2

    .line 255
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->pkDictionaryInfo:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 11

    .line 266
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->checksum:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_0
    const/16 v2, 0x1f

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    .line 267
    iget-object v3, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->checksumUpdate:Ljava/lang/String;

    if-nez v3, :cond_1

    const/4 v3, 0x0

    goto :goto_1

    :cond_1
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_1
    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    .line 268
    iget-wide v3, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->dictionaryId:J

    const/16 v5, 0x20

    ushr-long v6, v3, v5

    xor-long/2addr v3, v6

    long-to-int v4, v3

    add-int/2addr v0, v4

    mul-int/lit8 v0, v0, 0x1f

    .line 269
    iget-wide v3, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->downloadFileSize:J

    ushr-long v6, v3, v5

    xor-long/2addr v3, v6

    long-to-int v4, v3

    add-int/2addr v0, v4

    mul-int/lit8 v0, v0, 0x1f

    .line 270
    iget-wide v3, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->downloadFileSizeUpdate:J

    ushr-long v6, v3, v5

    xor-long/2addr v3, v6

    long-to-int v4, v3

    add-int/2addr v0, v4

    mul-int/lit8 v0, v0, 0x1f

    .line 271
    iget-object v3, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->downloadUrl:Ljava/lang/String;

    if-nez v3, :cond_2

    const/4 v3, 0x0

    goto :goto_2

    :cond_2
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_2
    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    .line 272
    iget-object v3, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->downloadUrlUpdate:Ljava/lang/String;

    if-nez v3, :cond_3

    const/4 v3, 0x0

    goto :goto_3

    :cond_3
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_3
    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    .line 273
    iget-object v3, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->filename:Ljava/lang/String;

    if-nez v3, :cond_4

    const/4 v3, 0x0

    goto :goto_4

    :cond_4
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_4
    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    .line 274
    iget-object v3, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->filenameUpdate:Ljava/lang/String;

    if-nez v3, :cond_5

    const/4 v3, 0x0

    goto :goto_5

    :cond_5
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_5
    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    .line 275
    iget-boolean v3, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isLocal:Z

    const/16 v4, 0x4cf

    const/16 v6, 0x4d5

    if-eqz v3, :cond_6

    const/16 v3, 0x4cf

    goto :goto_6

    :cond_6
    const/16 v3, 0x4d5

    :goto_6
    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    .line 276
    iget-boolean v3, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isSwapped:Z

    if-eqz v3, :cond_7

    const/16 v3, 0x4cf

    goto :goto_7

    :cond_7
    const/16 v3, 0x4d5

    :goto_7
    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    .line 277
    iget-boolean v3, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isUpdateAvailable:Z

    if-eqz v3, :cond_8

    const/16 v3, 0x4cf

    goto :goto_8

    :cond_8
    const/16 v3, 0x4d5

    :goto_8
    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    .line 278
    iget-object v3, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->languageOne:Ljava/lang/String;

    if-nez v3, :cond_9

    const/4 v3, 0x0

    goto :goto_9

    :cond_9
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_9
    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    .line 279
    iget-object v3, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->languageTwo:Ljava/lang/String;

    if-nez v3, :cond_a

    goto :goto_a

    :cond_a
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_a
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 280
    iget-wide v7, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->lastModified:J

    ushr-long v9, v7, v5

    xor-long/2addr v7, v9

    long-to-int v1, v7

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 281
    iget-wide v7, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->lastModifiedUpdate:J

    ushr-long v9, v7, v5

    xor-long/2addr v7, v9

    long-to-int v1, v7

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 282
    iget-wide v7, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->pkDictionaryInfo:J

    ushr-long v9, v7, v5

    xor-long/2addr v7, v9

    long-to-int v1, v7

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 283
    iget-boolean v1, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->shouldShowUpdateDialog:Z

    if-eqz v1, :cond_b

    goto :goto_b

    :cond_b
    const/16 v4, 0x4d5

    :goto_b
    add-int/2addr v0, v4

    return v0
.end method

.method public isDictionaryLanguageSwapped()Z
    .locals 1

    .line 289
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isSwapped:Z

    return v0
.end method

.method public isLocal()Z
    .locals 1

    .line 294
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isLocal:Z

    return v0
.end method

.method public isSameForUpdate(Lde/telekom/epub/business/beans/BeanDictionaryInfo;)Z
    .locals 6

    .line 299
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->checksum:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 300
    iget-object v0, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->checksum:Ljava/lang/String;

    if-eqz v0, :cond_1

    return v1

    .line 303
    :cond_0
    iget-object v2, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->checksum:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 306
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->checksumUpdate:Ljava/lang/String;

    if-nez v0, :cond_2

    .line 307
    iget-object v0, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->checksumUpdate:Ljava/lang/String;

    if-eqz v0, :cond_3

    return v1

    .line 310
    :cond_2
    iget-object v2, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->checksumUpdate:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    return v1

    .line 313
    :cond_3
    iget-wide v2, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->dictionaryId:J

    iget-wide v4, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->dictionaryId:J

    cmp-long v0, v2, v4

    if-eqz v0, :cond_4

    return v1

    .line 316
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->filename:Ljava/lang/String;

    if-nez v0, :cond_5

    .line 317
    iget-object v0, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->filename:Ljava/lang/String;

    if-eqz v0, :cond_6

    return v1

    .line 320
    :cond_5
    iget-object v2, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->filename:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    return v1

    .line 323
    :cond_6
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isLocal:Z

    iget-boolean v2, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isLocal:Z

    if-eq v0, v2, :cond_7

    return v1

    .line 326
    :cond_7
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isSwapped:Z

    iget-boolean v2, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isSwapped:Z

    if-eq v0, v2, :cond_8

    return v1

    .line 329
    :cond_8
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isUpdateAvailable:Z

    iget-boolean v2, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isUpdateAvailable:Z

    if-eq v0, v2, :cond_9

    return v1

    .line 332
    :cond_9
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->languageOne:Ljava/lang/String;

    if-nez v0, :cond_a

    .line 333
    iget-object v0, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->languageOne:Ljava/lang/String;

    if-eqz v0, :cond_b

    return v1

    .line 336
    :cond_a
    iget-object v2, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->languageOne:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    return v1

    .line 339
    :cond_b
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->languageTwo:Ljava/lang/String;

    if-nez v0, :cond_c

    .line 340
    iget-object v0, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->languageTwo:Ljava/lang/String;

    if-eqz v0, :cond_d

    return v1

    .line 343
    :cond_c
    iget-object v2, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->languageTwo:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    return v1

    .line 346
    :cond_d
    iget-wide v2, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->pkDictionaryInfo:J

    iget-wide v4, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->pkDictionaryInfo:J

    cmp-long p1, v2, v4

    if-eqz p1, :cond_e

    return v1

    :cond_e
    const/4 p1, 0x1

    return p1
.end method

.method public isShouldShowUpdateDialog()Z
    .locals 1

    .line 354
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->shouldShowUpdateDialog:Z

    return v0
.end method

.method public isTranslationDictionary()Z
    .locals 1

    .line 359
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->languageTwo:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public isUpdateAvailable()Z
    .locals 1

    .line 364
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isUpdateAvailable:Z

    return v0
.end method

.method public setChecksum(Ljava/lang/String;)V
    .locals 0

    .line 369
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->checksum:Ljava/lang/String;

    return-void
.end method

.method public setChecksumUpdate(Ljava/lang/String;)V
    .locals 0

    .line 374
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->checksumUpdate:Ljava/lang/String;

    return-void
.end method

.method public setDictionaryId(J)V
    .locals 0

    .line 379
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->dictionaryId:J

    return-void
.end method

.method public setDownloadFileSize(J)V
    .locals 0

    .line 384
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->downloadFileSize:J

    return-void
.end method

.method public setDownloadFileSizeUpdate(J)V
    .locals 0

    .line 389
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->downloadFileSizeUpdate:J

    return-void
.end method

.method public setDownloadUrl(Ljava/lang/String;)V
    .locals 0

    .line 394
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->downloadUrl:Ljava/lang/String;

    return-void
.end method

.method public setDownloadUrlUpdate(Ljava/lang/String;)V
    .locals 0

    .line 399
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->downloadUrlUpdate:Ljava/lang/String;

    return-void
.end method

.method public setFilename(Ljava/lang/String;)V
    .locals 0

    .line 404
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->filename:Ljava/lang/String;

    return-void
.end method

.method public setFilenameUpdate(Ljava/lang/String;)V
    .locals 0

    .line 409
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->filenameUpdate:Ljava/lang/String;

    return-void
.end method

.method public setLanguageOne(Ljava/lang/String;)V
    .locals 0

    .line 414
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->languageOne:Ljava/lang/String;

    return-void
.end method

.method public setLanguageTwo(Ljava/lang/String;)V
    .locals 0

    .line 419
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->languageTwo:Ljava/lang/String;

    return-void
.end method

.method public setLastModified(J)V
    .locals 0

    .line 424
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->lastModified:J

    return-void
.end method

.method public setLastModifiedUpdate(J)V
    .locals 0

    .line 429
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->lastModifiedUpdate:J

    return-void
.end method

.method public setLocal(Z)V
    .locals 0

    .line 434
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isLocal:Z

    return-void
.end method

.method public setPrimaryKey(J)V
    .locals 0

    .line 439
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->pkDictionaryInfo:J

    return-void
.end method

.method public setShouldShowUpdateDialog(Z)V
    .locals 0

    .line 444
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->shouldShowUpdateDialog:Z

    return-void
.end method

.method public setSwap(Z)V
    .locals 0

    .line 449
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isSwapped:Z

    return-void
.end method

.method public setUpdateAvailable(Z)V
    .locals 0

    .line 454
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isUpdateAvailable:Z

    return-void
.end method

.method public toggleSwap()V
    .locals 1

    .line 459
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isSwapped:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isSwapped:Z

    return-void
.end method
