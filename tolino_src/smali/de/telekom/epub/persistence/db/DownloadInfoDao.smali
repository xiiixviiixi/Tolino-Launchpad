.class public interface abstract Lde/telekom/epub/persistence/db/DownloadInfoDao;
.super Ljava/lang/Object;
.source "DownloadInfoDao.java"


# virtual methods
.method public abstract clearTable()V
.end method

.method public abstract deleteDownloadInfoByUuid(Ljava/lang/String;)V
.end method

.method public abstract deleteDownloadInfoForDeliverable(J)V
.end method

.method public abstract doesEntryExist(J)Z
.end method

.method public abstract doesEntryExistUuid(Ljava/lang/String;)Z
.end method

.method public abstract getAll()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/persistence/db/DownloadInfo;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getDownloadInfoByUuid(Ljava/lang/String;)Lde/telekom/epub/persistence/db/DownloadInfo;
.end method

.method public abstract getDownloadInfoForDeliverable(J)Lde/telekom/epub/persistence/db/DownloadInfo;
.end method

.method public abstract insert(Lde/telekom/epub/persistence/db/DownloadInfo;)V
.end method

.method public abstract insertList(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/persistence/db/DownloadInfo;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract updateAllFields(Ljava/lang/String;JLjava/lang/String;Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "J",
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
.end method
