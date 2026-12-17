.class Lnet/oauth/signature/PLAINTEXT;
.super Lnet/oauth/signature/OAuthSignatureMethod;
.source "PLAINTEXT.java"


# instance fields
.field private signature:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Lnet/oauth/signature/OAuthSignatureMethod;-><init>()V

    const/4 v0, 0x0

    .line 48
    iput-object v0, p0, Lnet/oauth/signature/PLAINTEXT;->signature:Ljava/lang/String;

    return-void
.end method

.method private declared-synchronized getSignature()Ljava/lang/String;
    .locals 2

    monitor-enter p0

    .line 41
    :try_start_0
    iget-object v0, p0, Lnet/oauth/signature/PLAINTEXT;->signature:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 42
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lnet/oauth/signature/PLAINTEXT;->getConsumerSecret()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lnet/oauth/OAuth;->percentEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x26

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 43
    invoke-virtual {p0}, Lnet/oauth/signature/PLAINTEXT;->getTokenSecret()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lnet/oauth/OAuth;->percentEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 42
    iput-object v0, p0, Lnet/oauth/signature/PLAINTEXT;->signature:Ljava/lang/String;

    .line 45
    :cond_0
    iget-object v0, p0, Lnet/oauth/signature/PLAINTEXT;->signature:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method


# virtual methods
.method public getSignature(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 31
    invoke-direct {p0}, Lnet/oauth/signature/PLAINTEXT;->getSignature()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected isValid(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/oauth/OAuthException;
        }
    .end annotation

    .line 37
    invoke-direct {p0}, Lnet/oauth/signature/PLAINTEXT;->getSignature()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, p1}, Lnet/oauth/signature/PLAINTEXT;->equals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public setConsumerSecret(Ljava/lang/String;)V
    .locals 1

    .line 52
    monitor-enter p0

    const/4 v0, 0x0

    .line 53
    :try_start_0
    iput-object v0, p0, Lnet/oauth/signature/PLAINTEXT;->signature:Ljava/lang/String;

    .line 52
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 55
    invoke-super {p0, p1}, Lnet/oauth/signature/OAuthSignatureMethod;->setConsumerSecret(Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception p1

    .line 52
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public setTokenSecret(Ljava/lang/String;)V
    .locals 1

    .line 60
    monitor-enter p0

    const/4 v0, 0x0

    .line 61
    :try_start_0
    iput-object v0, p0, Lnet/oauth/signature/PLAINTEXT;->signature:Ljava/lang/String;

    .line 60
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 63
    invoke-super {p0, p1}, Lnet/oauth/signature/OAuthSignatureMethod;->setTokenSecret(Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception p1

    .line 60
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
