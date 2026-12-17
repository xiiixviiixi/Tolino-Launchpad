.class public Lde/telekom/epub/reader/model/LcpPassphrase;
.super Ljava/lang/Object;
.source "LcpPassphrase.java"


# instance fields
.field date:J

.field hashesPassphrase:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/reader/model/LcpPassphrase;->date:J

    .line 20
    iput-object p1, p0, Lde/telekom/epub/reader/model/LcpPassphrase;->hashesPassphrase:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getDate()J
    .locals 2

    .line 24
    iget-wide v0, p0, Lde/telekom/epub/reader/model/LcpPassphrase;->date:J

    return-wide v0
.end method

.method public getHashesPassphrase()Ljava/lang/String;
    .locals 1

    .line 32
    iget-object v0, p0, Lde/telekom/epub/reader/model/LcpPassphrase;->hashesPassphrase:Ljava/lang/String;

    return-object v0
.end method

.method public setDate(J)V
    .locals 0

    .line 28
    iput-wide p1, p0, Lde/telekom/epub/reader/model/LcpPassphrase;->date:J

    return-void
.end method

.method public setHashesPassphrase(Ljava/lang/String;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lde/telekom/epub/reader/model/LcpPassphrase;->hashesPassphrase:Ljava/lang/String;

    return-void
.end method
