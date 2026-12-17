.class public interface abstract Lde/telekom/epub/reader/model/ViewingConfigDao;
.super Ljava/lang/Object;
.source "ViewingConfigDao.java"


# virtual methods
.method public abstract delete(Lde/telekom/epub/reader/model/ViewingConfig;)V
.end method

.method public abstract getAll()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/reader/model/ViewingConfig;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getDefault()Lde/telekom/epub/reader/model/ViewingConfig;
.end method

.method public abstract getForBook(Ljava/lang/Integer;)Lde/telekom/epub/reader/model/ViewingConfig;
.end method

.method public abstract insert(Lde/telekom/epub/reader/model/ViewingConfig;)V
.end method

.method public abstract insertOrReplace(Lde/telekom/epub/reader/model/ViewingConfig;)V
.end method

.method public abstract update(Lde/telekom/epub/reader/model/ViewingConfig;)V
.end method
