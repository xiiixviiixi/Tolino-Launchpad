.class public Lde/telekom/epub/business/exceptions/BackendException;
.super Ljava/lang/Exception;
.source "BackendException.java"


# static fields
.field private static final serialVersionUID:J = 0x37d37e2b960dafc0L


# instance fields
.field private threadId:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 21
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    const-wide/16 v0, -0x1

    .line 14
    iput-wide v0, p0, Lde/telekom/epub/business/exceptions/BackendException;->threadId:J

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 31
    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    const-wide/16 v0, -0x1

    .line 14
    iput-wide v0, p0, Lde/telekom/epub/business/exceptions/BackendException;->threadId:J

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    .line 42
    invoke-direct {p0, p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    const-wide/16 p1, -0x1

    .line 14
    iput-wide p1, p0, Lde/telekom/epub/business/exceptions/BackendException;->threadId:J

    return-void
.end method

.method public constructor <init>(Ljava/lang/Throwable;)V
    .locals 2

    .line 52
    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    const-wide/16 v0, -0x1

    .line 14
    iput-wide v0, p0, Lde/telekom/epub/business/exceptions/BackendException;->threadId:J

    return-void
.end method


# virtual methods
.method public getThreadId()J
    .locals 2

    .line 62
    iget-wide v0, p0, Lde/telekom/epub/business/exceptions/BackendException;->threadId:J

    return-wide v0
.end method

.method public setThreadId(J)V
    .locals 0

    .line 73
    iput-wide p1, p0, Lde/telekom/epub/business/exceptions/BackendException;->threadId:J

    return-void
.end method
