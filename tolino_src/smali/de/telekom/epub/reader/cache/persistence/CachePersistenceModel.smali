.class public Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;
.super Ljava/lang/Object;
.source "CachePersistenceModel.java"


# instance fields
.field public bookId:J

.field public page:Lde/telekom/epub/reader/model/Pagination;

.field public pageId:I

.field public pagePath:Ljava/lang/String;

.field public timeStamp:J


# direct methods
.method public constructor <init>(JILjava/lang/String;Lde/telekom/epub/reader/model/Pagination;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-wide p1, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->bookId:J

    .line 33
    iput p3, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->pageId:I

    .line 34
    iput-object p4, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->pagePath:Ljava/lang/String;

    .line 35
    iput-object p5, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->page:Lde/telekom/epub/reader/model/Pagination;

    .line 36
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->timeStamp:J

    return-void
.end method
