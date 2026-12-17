.class public Lde/telekom/epub/business/exceptions/BackendWrongUserException;
.super Lde/telekom/epub/business/exceptions/BackendException;
.source "BackendWrongUserException.java"


# static fields
.field private static final serialVersionUID:J = -0x14826e3bacaa432eL


# instance fields
.field private statusCode:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Lde/telekom/epub/business/exceptions/BackendException;-><init>()V

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 34
    invoke-direct {p0, p2}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/String;)V

    .line 35
    iput p1, p0, Lde/telekom/epub/business/exceptions/BackendWrongUserException;->statusCode:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Throwable;)V
    .locals 0

    .line 56
    invoke-direct {p0, p1}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/Throwable;)V

    return-void
.end method


# virtual methods
.method public declared-synchronized getErrorCode()I
    .locals 1

    monitor-enter p0

    .line 64
    :try_start_0
    iget v0, p0, Lde/telekom/epub/business/exceptions/BackendWrongUserException;->statusCode:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
