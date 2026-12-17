.class public Lde/telekom/epub/business/exceptions/BackendHttpException;
.super Lde/telekom/epub/business/exceptions/BackendException;
.source "BackendHttpException.java"


# static fields
.field private static final serialVersionUID:J = 0x37d37e2b960dafc0L


# instance fields
.field private httpError:Z

.field private httpErrorCode:I

.field private threadId:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 24
    invoke-direct {p0}, Lde/telekom/epub/business/exceptions/BackendException;-><init>()V

    const-wide/16 v0, -0x1

    .line 14
    iput-wide v0, p0, Lde/telekom/epub/business/exceptions/BackendHttpException;->threadId:J

    const/4 v0, -0x1

    .line 16
    iput v0, p0, Lde/telekom/epub/business/exceptions/BackendHttpException;->httpErrorCode:I

    const/4 v0, 0x0

    .line 17
    iput-boolean v0, p0, Lde/telekom/epub/business/exceptions/BackendHttpException;->httpError:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 34
    invoke-direct {p0, p1}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/String;)V

    const-wide/16 v0, -0x1

    .line 14
    iput-wide v0, p0, Lde/telekom/epub/business/exceptions/BackendHttpException;->threadId:J

    const/4 p1, -0x1

    .line 16
    iput p1, p0, Lde/telekom/epub/business/exceptions/BackendHttpException;->httpErrorCode:I

    const/4 p1, 0x0

    .line 17
    iput-boolean p1, p0, Lde/telekom/epub/business/exceptions/BackendHttpException;->httpError:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 2

    .line 44
    invoke-direct {p0, p1}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/String;)V

    const-wide/16 v0, -0x1

    .line 14
    iput-wide v0, p0, Lde/telekom/epub/business/exceptions/BackendHttpException;->threadId:J

    const/4 p1, -0x1

    .line 16
    iput p1, p0, Lde/telekom/epub/business/exceptions/BackendHttpException;->httpErrorCode:I

    const/4 p1, 0x0

    .line 17
    iput-boolean p1, p0, Lde/telekom/epub/business/exceptions/BackendHttpException;->httpError:Z

    .line 45
    iput p2, p0, Lde/telekom/epub/business/exceptions/BackendHttpException;->httpErrorCode:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    .line 56
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    const-wide/16 p1, -0x1

    .line 14
    iput-wide p1, p0, Lde/telekom/epub/business/exceptions/BackendHttpException;->threadId:J

    const/4 p1, -0x1

    .line 16
    iput p1, p0, Lde/telekom/epub/business/exceptions/BackendHttpException;->httpErrorCode:I

    const/4 p1, 0x0

    .line 17
    iput-boolean p1, p0, Lde/telekom/epub/business/exceptions/BackendHttpException;->httpError:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/Throwable;)V
    .locals 2

    .line 66
    invoke-direct {p0, p1}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/Throwable;)V

    const-wide/16 v0, -0x1

    .line 14
    iput-wide v0, p0, Lde/telekom/epub/business/exceptions/BackendHttpException;->threadId:J

    const/4 p1, -0x1

    .line 16
    iput p1, p0, Lde/telekom/epub/business/exceptions/BackendHttpException;->httpErrorCode:I

    const/4 p1, 0x0

    .line 17
    iput-boolean p1, p0, Lde/telekom/epub/business/exceptions/BackendHttpException;->httpError:Z

    return-void
.end method


# virtual methods
.method public getHttpErrorCode()I
    .locals 1

    .line 75
    iget v0, p0, Lde/telekom/epub/business/exceptions/BackendHttpException;->httpErrorCode:I

    return v0
.end method

.method public getMessage()Ljava/lang/String;
    .locals 2

    .line 84
    invoke-super {p0}, Lde/telekom/epub/business/exceptions/BackendException;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 85
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " Http Error Code: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lde/telekom/epub/business/exceptions/BackendHttpException;->httpErrorCode:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getThreadId()J
    .locals 2

    .line 97
    iget-wide v0, p0, Lde/telekom/epub/business/exceptions/BackendHttpException;->threadId:J

    return-wide v0
.end method

.method public isHttpError()Z
    .locals 1

    .line 107
    iget-boolean v0, p0, Lde/telekom/epub/business/exceptions/BackendHttpException;->httpError:Z

    return v0
.end method

.method public setHttpErrorCode(I)V
    .locals 0

    .line 116
    iput p1, p0, Lde/telekom/epub/business/exceptions/BackendHttpException;->httpErrorCode:I

    const/4 p1, 0x1

    .line 117
    iput-boolean p1, p0, Lde/telekom/epub/business/exceptions/BackendHttpException;->httpError:Z

    return-void
.end method

.method public setThreadId(J)V
    .locals 0

    .line 129
    iput-wide p1, p0, Lde/telekom/epub/business/exceptions/BackendHttpException;->threadId:J

    return-void
.end method
