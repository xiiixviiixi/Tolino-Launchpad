.class public Lde/telekom/epub/business/service/Request;
.super Ljava/lang/Object;
.source "Request.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/service/Request$RequestState;
    }
.end annotation


# instance fields
.field public fail:Ljava/lang/Throwable;

.field listener:Lde/telekom/epub/business/listener/BusinessServiceListener;

.field private primaryKey:J

.field private requestId:Ljava/lang/String;

.field private state:Lde/telekom/epub/business/service/Request$RequestState;

.field private timestamp:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 70
    iput-wide v0, p0, Lde/telekom/epub/business/service/Request;->primaryKey:J

    .line 74
    sget-object v0, Lde/telekom/epub/business/service/Request$RequestState;->STATE_PENDING:Lde/telekom/epub/business/service/Request$RequestState;

    iput-object v0, p0, Lde/telekom/epub/business/service/Request;->state:Lde/telekom/epub/business/service/Request$RequestState;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;JLde/telekom/epub/business/listener/BusinessServiceListener;)V
    .locals 2

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 70
    iput-wide v0, p0, Lde/telekom/epub/business/service/Request;->primaryKey:J

    .line 74
    sget-object v0, Lde/telekom/epub/business/service/Request$RequestState;->STATE_PENDING:Lde/telekom/epub/business/service/Request$RequestState;

    iput-object v0, p0, Lde/telekom/epub/business/service/Request;->state:Lde/telekom/epub/business/service/Request$RequestState;

    .line 92
    iput-object p1, p0, Lde/telekom/epub/business/service/Request;->requestId:Ljava/lang/String;

    .line 93
    iput-wide p2, p0, Lde/telekom/epub/business/service/Request;->timestamp:J

    .line 94
    iput-object p4, p0, Lde/telekom/epub/business/service/Request;->listener:Lde/telekom/epub/business/listener/BusinessServiceListener;

    .line 95
    sget-object p1, Lde/telekom/epub/business/service/Request$RequestState;->STATE_PENDING:Lde/telekom/epub/business/service/Request$RequestState;

    iput-object p1, p0, Lde/telekom/epub/business/service/Request;->state:Lde/telekom/epub/business/service/Request$RequestState;

    return-void
.end method


# virtual methods
.method public getPrimaryKey()J
    .locals 2

    .line 121
    iget-wide v0, p0, Lde/telekom/epub/business/service/Request;->primaryKey:J

    return-wide v0
.end method

.method public getRequestId()Ljava/lang/String;
    .locals 1

    .line 131
    iget-object v0, p0, Lde/telekom/epub/business/service/Request;->requestId:Ljava/lang/String;

    return-object v0
.end method

.method public getState()Lde/telekom/epub/business/service/Request$RequestState;
    .locals 1

    .line 141
    iget-object v0, p0, Lde/telekom/epub/business/service/Request;->state:Lde/telekom/epub/business/service/Request$RequestState;

    return-object v0
.end method

.method public getTimestamp()J
    .locals 2

    .line 151
    iget-wide v0, p0, Lde/telekom/epub/business/service/Request;->timestamp:J

    return-wide v0
.end method

.method hasFailed()Z
    .locals 2

    .line 156
    iget-object v0, p0, Lde/telekom/epub/business/service/Request;->state:Lde/telekom/epub/business/service/Request$RequestState;

    sget-object v1, Lde/telekom/epub/business/service/Request$RequestState;->STATE_FAILED:Lde/telekom/epub/business/service/Request$RequestState;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method hasSucceeded()Z
    .locals 2

    .line 161
    iget-object v0, p0, Lde/telekom/epub/business/service/Request;->state:Lde/telekom/epub/business/service/Request$RequestState;

    sget-object v1, Lde/telekom/epub/business/service/Request$RequestState;->STATE_SUCCEDED:Lde/telekom/epub/business/service/Request$RequestState;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method isFinished()Z
    .locals 2

    .line 166
    iget-object v0, p0, Lde/telekom/epub/business/service/Request;->state:Lde/telekom/epub/business/service/Request$RequestState;

    sget-object v1, Lde/telekom/epub/business/service/Request$RequestState;->STATE_SUCCEDED:Lde/telekom/epub/business/service/Request$RequestState;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lde/telekom/epub/business/service/Request;->state:Lde/telekom/epub/business/service/Request$RequestState;

    sget-object v1, Lde/telekom/epub/business/service/Request$RequestState;->STATE_FAILED:Lde/telekom/epub/business/service/Request$RequestState;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method onFailed(Ljava/lang/Throwable;)V
    .locals 1

    .line 172
    iput-object p1, p0, Lde/telekom/epub/business/service/Request;->fail:Ljava/lang/Throwable;

    .line 173
    sget-object v0, Lde/telekom/epub/business/service/Request$RequestState;->STATE_FAILED:Lde/telekom/epub/business/service/Request$RequestState;

    iput-object v0, p0, Lde/telekom/epub/business/service/Request;->state:Lde/telekom/epub/business/service/Request$RequestState;

    .line 174
    iget-object v0, p0, Lde/telekom/epub/business/service/Request;->listener:Lde/telekom/epub/business/listener/BusinessServiceListener;

    if-eqz v0, :cond_0

    .line 175
    invoke-interface {v0, p1}, Lde/telekom/epub/business/listener/BusinessServiceListener;->onCallFailed(Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method onSucceed()V
    .locals 1

    const/4 v0, 0x0

    .line 182
    iput-object v0, p0, Lde/telekom/epub/business/service/Request;->fail:Ljava/lang/Throwable;

    .line 183
    sget-object v0, Lde/telekom/epub/business/service/Request$RequestState;->STATE_SUCCEDED:Lde/telekom/epub/business/service/Request$RequestState;

    iput-object v0, p0, Lde/telekom/epub/business/service/Request;->state:Lde/telekom/epub/business/service/Request$RequestState;

    .line 184
    iget-object v0, p0, Lde/telekom/epub/business/service/Request;->listener:Lde/telekom/epub/business/listener/BusinessServiceListener;

    if-eqz v0, :cond_0

    .line 185
    invoke-interface {v0}, Lde/telekom/epub/business/listener/BusinessServiceListener;->onCallFinished()V

    :cond_0
    return-void
.end method

.method removeListener()V
    .locals 1

    const/4 v0, 0x0

    .line 192
    iput-object v0, p0, Lde/telekom/epub/business/service/Request;->listener:Lde/telekom/epub/business/listener/BusinessServiceListener;

    return-void
.end method

.method public setPrimaryKey(J)V
    .locals 0

    .line 197
    iput-wide p1, p0, Lde/telekom/epub/business/service/Request;->primaryKey:J

    return-void
.end method

.method public setRequestId(Ljava/lang/String;)V
    .locals 0

    .line 202
    iput-object p1, p0, Lde/telekom/epub/business/service/Request;->requestId:Ljava/lang/String;

    return-void
.end method

.method public setState(Lde/telekom/epub/business/service/Request$RequestState;)V
    .locals 0

    .line 207
    iput-object p1, p0, Lde/telekom/epub/business/service/Request;->state:Lde/telekom/epub/business/service/Request$RequestState;

    return-void
.end method

.method public setTimestamp(J)V
    .locals 0

    .line 212
    iput-wide p1, p0, Lde/telekom/epub/business/service/Request;->timestamp:J

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 221
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RequestStatus[primaryKey="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lde/telekom/epub/business/service/Request;->primaryKey:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", RequestId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/business/service/Request;->requestId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/business/service/Request;->state:Lde/telekom/epub/business/service/Request$RequestState;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", timestamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lde/telekom/epub/business/service/Request;->timestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
