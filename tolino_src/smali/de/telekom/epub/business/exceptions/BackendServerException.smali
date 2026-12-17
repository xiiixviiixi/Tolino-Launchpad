.class public Lde/telekom/epub/business/exceptions/BackendServerException;
.super Lde/telekom/epub/business/exceptions/BackendException;
.source "BackendServerException.java"


# static fields
.field private static final serialVersionUID:J = 0x753704a41475901cL


# instance fields
.field private errorCode:I

.field private errorMessage:Ljava/lang/String;

.field private errorName:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .locals 2

    .line 24
    invoke-direct {p0}, Lde/telekom/epub/business/exceptions/BackendException;-><init>()V

    const-string v0, "invalid"

    .line 14
    iput-object v0, p0, Lde/telekom/epub/business/exceptions/BackendServerException;->errorName:Ljava/lang/String;

    const/4 v1, -0x1

    .line 15
    iput v1, p0, Lde/telekom/epub/business/exceptions/BackendServerException;->errorCode:I

    .line 16
    iput-object v0, p0, Lde/telekom/epub/business/exceptions/BackendServerException;->errorMessage:Ljava/lang/String;

    .line 25
    iput p1, p0, Lde/telekom/epub/business/exceptions/BackendServerException;->errorCode:I

    .line 26
    iput-object p2, p0, Lde/telekom/epub/business/exceptions/BackendServerException;->errorMessage:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 36
    invoke-direct {p0}, Lde/telekom/epub/business/exceptions/BackendException;-><init>()V

    const-string v0, "invalid"

    .line 14
    iput-object v0, p0, Lde/telekom/epub/business/exceptions/BackendServerException;->errorName:Ljava/lang/String;

    const/4 v1, -0x1

    .line 15
    iput v1, p0, Lde/telekom/epub/business/exceptions/BackendServerException;->errorCode:I

    .line 16
    iput-object v0, p0, Lde/telekom/epub/business/exceptions/BackendServerException;->errorMessage:Ljava/lang/String;

    .line 37
    iput p1, p0, Lde/telekom/epub/business/exceptions/BackendServerException;->errorCode:I

    .line 38
    iput-object p2, p0, Lde/telekom/epub/business/exceptions/BackendServerException;->errorMessage:Ljava/lang/String;

    .line 39
    iput-object p3, p0, Lde/telekom/epub/business/exceptions/BackendServerException;->errorName:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 47
    invoke-direct {p0, p1}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/String;)V

    const-string p1, "invalid"

    .line 14
    iput-object p1, p0, Lde/telekom/epub/business/exceptions/BackendServerException;->errorName:Ljava/lang/String;

    const/4 v0, -0x1

    .line 15
    iput v0, p0, Lde/telekom/epub/business/exceptions/BackendServerException;->errorCode:I

    .line 16
    iput-object p1, p0, Lde/telekom/epub/business/exceptions/BackendServerException;->errorMessage:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    .line 57
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    const-string p1, "invalid"

    .line 14
    iput-object p1, p0, Lde/telekom/epub/business/exceptions/BackendServerException;->errorName:Ljava/lang/String;

    const/4 p2, -0x1

    .line 15
    iput p2, p0, Lde/telekom/epub/business/exceptions/BackendServerException;->errorCode:I

    .line 16
    iput-object p1, p0, Lde/telekom/epub/business/exceptions/BackendServerException;->errorMessage:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Throwable;)V
    .locals 1

    .line 62
    invoke-direct {p0, p1}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/Throwable;)V

    const-string p1, "invalid"

    .line 14
    iput-object p1, p0, Lde/telekom/epub/business/exceptions/BackendServerException;->errorName:Ljava/lang/String;

    const/4 v0, -0x1

    .line 15
    iput v0, p0, Lde/telekom/epub/business/exceptions/BackendServerException;->errorCode:I

    .line 16
    iput-object p1, p0, Lde/telekom/epub/business/exceptions/BackendServerException;->errorMessage:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public declared-synchronized getErrorCode()I
    .locals 1

    monitor-enter p0

    .line 70
    :try_start_0
    iget v0, p0, Lde/telekom/epub/business/exceptions/BackendServerException;->errorCode:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getErrorMessage()Ljava/lang/String;
    .locals 1

    monitor-enter p0

    .line 78
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/business/exceptions/BackendServerException;->errorMessage:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getErrorName()Ljava/lang/String;
    .locals 1

    monitor-enter p0

    .line 86
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/business/exceptions/BackendServerException;->errorName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
