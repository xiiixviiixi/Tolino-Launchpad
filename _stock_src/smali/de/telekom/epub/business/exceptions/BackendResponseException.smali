.class public Lde/telekom/epub/business/exceptions/BackendResponseException;
.super Lde/telekom/epub/business/exceptions/BackendException;
.source "BackendResponseException.java"


# static fields
.field private static final serialVersionUID:J = 0x2a890c69cc2d7d5bL


# instance fields
.field private errorCode:I

.field private errorMessage:Ljava/lang/String;

.field private serviceName:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 29
    invoke-direct {p0}, Lde/telekom/epub/business/exceptions/BackendException;-><init>()V

    const/4 v0, 0x0

    .line 18
    iput-object v0, p0, Lde/telekom/epub/business/exceptions/BackendResponseException;->serviceName:Ljava/lang/String;

    .line 19
    iput-object v0, p0, Lde/telekom/epub/business/exceptions/BackendResponseException;->errorMessage:Ljava/lang/String;

    const/4 v0, 0x0

    .line 20
    iput v0, p0, Lde/telekom/epub/business/exceptions/BackendResponseException;->errorCode:I

    .line 30
    iput p1, p0, Lde/telekom/epub/business/exceptions/BackendResponseException;->errorCode:I

    .line 31
    iput-object p2, p0, Lde/telekom/epub/business/exceptions/BackendResponseException;->errorMessage:Ljava/lang/String;

    .line 32
    iput-object p3, p0, Lde/telekom/epub/business/exceptions/BackendResponseException;->serviceName:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 37
    invoke-direct {p0}, Lde/telekom/epub/business/exceptions/BackendException;-><init>()V

    const/4 v0, 0x0

    .line 18
    iput-object v0, p0, Lde/telekom/epub/business/exceptions/BackendResponseException;->serviceName:Ljava/lang/String;

    .line 19
    iput-object v0, p0, Lde/telekom/epub/business/exceptions/BackendResponseException;->errorMessage:Ljava/lang/String;

    const/4 v0, 0x0

    .line 20
    iput v0, p0, Lde/telekom/epub/business/exceptions/BackendResponseException;->errorCode:I

    .line 38
    iput-object p1, p0, Lde/telekom/epub/business/exceptions/BackendResponseException;->errorMessage:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Throwable;)V
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    .line 18
    iput-object p1, p0, Lde/telekom/epub/business/exceptions/BackendResponseException;->serviceName:Ljava/lang/String;

    .line 19
    iput-object p1, p0, Lde/telekom/epub/business/exceptions/BackendResponseException;->errorMessage:Ljava/lang/String;

    const/4 p1, 0x0

    .line 20
    iput p1, p0, Lde/telekom/epub/business/exceptions/BackendResponseException;->errorCode:I

    return-void
.end method


# virtual methods
.method public declared-synchronized getErrorCode()I
    .locals 1

    monitor-enter p0

    .line 57
    :try_start_0
    iget v0, p0, Lde/telekom/epub/business/exceptions/BackendResponseException;->errorCode:I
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

    .line 65
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/business/exceptions/BackendResponseException;->errorMessage:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getServiceName()Ljava/lang/String;
    .locals 1

    monitor-enter p0

    .line 73
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/business/exceptions/BackendResponseException;->serviceName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
