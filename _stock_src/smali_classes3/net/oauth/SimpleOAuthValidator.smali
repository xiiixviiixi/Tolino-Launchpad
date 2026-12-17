.class public Lnet/oauth/SimpleOAuthValidator;
.super Ljava/lang/Object;
.source "SimpleOAuthValidator.java"

# interfaces
.implements Lnet/oauth/OAuthValidator;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/oauth/SimpleOAuthValidator$UsedNonce;
    }
.end annotation


# static fields
.field public static final DEFAULT_MAX_TIMESTAMP_AGE:J = 0x493e0L

.field public static final DEFAULT_TIMESTAMP_WINDOW:J = 0x493e0L

.field public static final SINGLE_PARAMETERS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field protected final maxTimestampAgeMsec:J

.field protected final maxVersion:D

.field protected final minVersion:D

.field private final usedNonces:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lnet/oauth/SimpleOAuthValidator$UsedNonce;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 66
    invoke-static {}, Lnet/oauth/SimpleOAuthValidator;->constructSingleParameters()Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lnet/oauth/SimpleOAuthValidator;->SINGLE_PARAMETERS:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    const-string v0, "1.0"

    .line 83
    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    const-wide/32 v2, 0x493e0

    invoke-direct {p0, v2, v3, v0, v1}, Lnet/oauth/SimpleOAuthValidator;-><init>(JD)V

    return-void
.end method

.method public constructor <init>(JD)V
    .locals 2

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    .line 101
    iput-wide v0, p0, Lnet/oauth/SimpleOAuthValidator;->minVersion:D

    .line 104
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    iput-object v0, p0, Lnet/oauth/SimpleOAuthValidator;->usedNonces:Ljava/util/Set;

    .line 97
    iput-wide p1, p0, Lnet/oauth/SimpleOAuthValidator;->maxTimestampAgeMsec:J

    .line 98
    iput-wide p3, p0, Lnet/oauth/SimpleOAuthValidator;->maxVersion:D

    return-void
.end method

.method private static constructSingleParameters()Ljava/util/Set;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 69
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    const-string v1, "oauth_consumer_key"

    const-string v2, "oauth_token"

    const-string v3, "oauth_token_secret"

    const-string v4, "oauth_callback"

    const-string v5, "oauth_signature_method"

    const-string v6, "oauth_signature"

    const-string v7, "oauth_timestamp"

    const-string v8, "oauth_nonce"

    const-string v9, "oauth_version"

    .line 72
    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x9

    if-lt v2, v3, :cond_0

    .line 75
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    return-object v0

    .line 72
    :cond_0
    aget-object v3, v1, v2

    .line 73
    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method private removeOldNonces(J)Ljava/util/Date;
    .locals 8

    .line 123
    new-instance v0, Lnet/oauth/SimpleOAuthValidator$UsedNonce;

    iget-wide v1, p0, Lnet/oauth/SimpleOAuthValidator;->maxTimestampAgeMsec:J

    sub-long/2addr p1, v1

    const-wide/16 v1, 0x1f4

    add-long/2addr p1, v1

    const-wide/16 v3, 0x3e8

    div-long/2addr p1, v3

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/String;

    invoke-direct {v0, p1, p2, v5}, Lnet/oauth/SimpleOAuthValidator$UsedNonce;-><init>(J[Ljava/lang/String;)V

    .line 124
    iget-object p1, p0, Lnet/oauth/SimpleOAuthValidator;->usedNonces:Ljava/util/Set;

    monitor-enter p1

    .line 127
    :try_start_0
    iget-object p2, p0, Lnet/oauth/SimpleOAuthValidator;->usedNonces:Ljava/util/Set;

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x0

    if-nez v5, :cond_0

    move-object v5, v6

    goto :goto_1

    .line 128
    :cond_0
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lnet/oauth/SimpleOAuthValidator$UsedNonce;

    .line 129
    invoke-virtual {v0, v5}, Lnet/oauth/SimpleOAuthValidator$UsedNonce;->compareTo(Lnet/oauth/SimpleOAuthValidator$UsedNonce;)I

    move-result v7

    if-gtz v7, :cond_2

    .line 124
    :goto_1
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v5, :cond_1

    return-object v6

    .line 138
    :cond_1
    new-instance p1, Ljava/util/Date;

    invoke-virtual {v5}, Lnet/oauth/SimpleOAuthValidator$UsedNonce;->getTimestamp()J

    move-result-wide v5

    mul-long v5, v5, v3

    iget-wide v3, p0, Lnet/oauth/SimpleOAuthValidator;->maxTimestampAgeMsec:J

    add-long/2addr v5, v3

    add-long/2addr v5, v1

    invoke-direct {p1, v5, v6}, Ljava/util/Date;-><init>(J)V

    return-object p1

    .line 133
    :cond_2
    :try_start_1
    invoke-interface {p2}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :catchall_0
    move-exception p2

    .line 124
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    :goto_2
    throw p2

    :goto_3
    goto :goto_2
.end method


# virtual methods
.method protected checkSingleParameters(Lnet/oauth/OAuthMessage;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lnet/oauth/OAuthException;
        }
    .end annotation

    .line 155
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 156
    invoke-virtual {p1}, Lnet/oauth/OAuthMessage;->getParameters()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_5

    if-eqz v1, :cond_4

    .line 170
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 171
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 172
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 173
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    .line 174
    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v4

    if-le v4, v3, :cond_1

    .line 175
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_2

    goto :goto_1

    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 176
    new-instance v5, Lnet/oauth/OAuth$Parameter;

    invoke-direct {v5, v2, v4}, Lnet/oauth/OAuth$Parameter;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p1, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 180
    :cond_3
    new-instance v0, Lnet/oauth/OAuthProblemException;

    const-string v1, "parameter_rejected"

    invoke-direct {v0, v1}, Lnet/oauth/OAuthProblemException;-><init>(Ljava/lang/String;)V

    .line 181
    invoke-static {p1}, Lnet/oauth/OAuth;->formEncode(Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "oauth_parameters_rejected"

    invoke-virtual {v0, v1, p1}, Lnet/oauth/OAuthProblemException;->setParameter(Ljava/lang/String;Ljava/lang/Object;)V

    .line 182
    throw v0

    :cond_4
    return-void

    .line 156
    :cond_5
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 157
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 158
    sget-object v5, Lnet/oauth/SimpleOAuthValidator;->SINGLE_PARAMETERS:Ljava/util/Set;

    invoke-interface {v5, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 159
    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Collection;

    if-nez v5, :cond_6

    .line 161
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 162
    invoke-interface {v0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_6
    const/4 v1, 0x1

    .line 166
    :goto_3
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v5, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0
.end method

.method protected currentTimeMsec()J
    .locals 2

    .line 259
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public releaseGarbage()Ljava/util/Date;
    .locals 2

    .line 115
    invoke-virtual {p0}, Lnet/oauth/SimpleOAuthValidator;->currentTimeMsec()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lnet/oauth/SimpleOAuthValidator;->removeOldNonces(J)Ljava/util/Date;

    move-result-object v0

    return-object v0
.end method

.method public validateMessage(Lnet/oauth/OAuthMessage;Lnet/oauth/OAuthAccessor;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/oauth/OAuthException;,
            Ljava/io/IOException;,
            Ljava/net/URISyntaxException;
        }
    .end annotation

    .line 145
    invoke-virtual {p0, p1}, Lnet/oauth/SimpleOAuthValidator;->checkSingleParameters(Lnet/oauth/OAuthMessage;)V

    .line 146
    invoke-virtual {p0, p1}, Lnet/oauth/SimpleOAuthValidator;->validateVersion(Lnet/oauth/OAuthMessage;)V

    .line 147
    invoke-virtual {p0, p1}, Lnet/oauth/SimpleOAuthValidator;->validateTimestampAndNonce(Lnet/oauth/OAuthMessage;)V

    .line 148
    invoke-virtual {p0, p1, p2}, Lnet/oauth/SimpleOAuthValidator;->validateSignature(Lnet/oauth/OAuthMessage;Lnet/oauth/OAuthAccessor;)V

    return-void
.end method

.method protected validateNonce(Lnet/oauth/OAuthMessage;JJ)Ljava/util/Date;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lnet/oauth/OAuthProblemException;
        }
    .end annotation

    .line 233
    new-instance v0, Lnet/oauth/SimpleOAuthValidator$UsedNonce;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "oauth_nonce"

    .line 234
    invoke-virtual {p1, v2}, Lnet/oauth/OAuthMessage;->getParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {p1}, Lnet/oauth/OAuthMessage;->getConsumerKey()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    invoke-virtual {p1}, Lnet/oauth/OAuthMessage;->getToken()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x2

    aput-object p1, v1, v2

    .line 233
    invoke-direct {v0, p2, p3, v1}, Lnet/oauth/SimpleOAuthValidator$UsedNonce;-><init>(J[Ljava/lang/String;)V

    .line 241
    iget-object p1, p0, Lnet/oauth/SimpleOAuthValidator;->usedNonces:Ljava/util/Set;

    monitor-enter p1

    .line 242
    :try_start_0
    iget-object p2, p0, Lnet/oauth/SimpleOAuthValidator;->usedNonces:Ljava/util/Set;

    invoke-interface {p2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p2

    .line 241
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p2, :cond_0

    .line 247
    invoke-direct {p0, p4, p5}, Lnet/oauth/SimpleOAuthValidator;->removeOldNonces(J)Ljava/util/Date;

    move-result-object p1

    return-object p1

    .line 245
    :cond_0
    new-instance p1, Lnet/oauth/OAuthProblemException;

    const-string p2, "nonce_used"

    invoke-direct {p1, p2}, Lnet/oauth/OAuthProblemException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_0
    move-exception p2

    .line 241
    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p2
.end method

.method protected validateSignature(Lnet/oauth/OAuthMessage;Lnet/oauth/OAuthAccessor;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/oauth/OAuthException;,
            Ljava/io/IOException;,
            Ljava/net/URISyntaxException;
        }
    .end annotation

    const-string v0, "oauth_consumer_key"

    const-string v1, "oauth_signature_method"

    const-string v2, "oauth_signature"

    .line 252
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lnet/oauth/OAuthMessage;->requireParameters([Ljava/lang/String;)V

    .line 254
    invoke-static {p1, p2}, Lnet/oauth/signature/OAuthSignatureMethod;->newSigner(Lnet/oauth/OAuthMessage;Lnet/oauth/OAuthAccessor;)Lnet/oauth/signature/OAuthSignatureMethod;

    move-result-object p2

    invoke-virtual {p2, p1}, Lnet/oauth/signature/OAuthSignatureMethod;->validate(Lnet/oauth/OAuthMessage;)V

    return-void
.end method

.method protected validateTimestamp(Lnet/oauth/OAuthMessage;JJ)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lnet/oauth/OAuthProblemException;
        }
    .end annotation

    .line 215
    iget-wide v0, p0, Lnet/oauth/SimpleOAuthValidator;->maxTimestampAgeMsec:J

    sub-long v2, p4, v0

    const-wide/16 v4, 0x1f4

    add-long/2addr v2, v4

    const-wide/16 v6, 0x3e8

    div-long/2addr v2, v6

    add-long/2addr p4, v0

    add-long/2addr p4, v4

    .line 216
    div-long/2addr p4, v6

    cmp-long p1, p2, v2

    if-ltz p1, :cond_0

    cmp-long p1, p4, p2

    if-ltz p1, :cond_0

    return-void

    .line 218
    :cond_0
    new-instance p1, Lnet/oauth/OAuthProblemException;

    const-string p2, "timestamp_refused"

    invoke-direct {p1, p2}, Lnet/oauth/OAuthProblemException;-><init>(Ljava/lang/String;)V

    .line 219
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p3, "-"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "oauth_acceptable_timestamps"

    invoke-virtual {p1, p3, p2}, Lnet/oauth/OAuthProblemException;->setParameter(Ljava/lang/String;Ljava/lang/Object;)V

    .line 220
    throw p1
.end method

.method protected validateTimestampAndNonce(Lnet/oauth/OAuthMessage;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lnet/oauth/OAuthProblemException;
        }
    .end annotation

    const-string v0, "oauth_timestamp"

    const-string v1, "oauth_nonce"

    .line 205
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lnet/oauth/OAuthMessage;->requireParameters([Ljava/lang/String;)V

    .line 206
    invoke-virtual {p1, v0}, Lnet/oauth/OAuthMessage;->getParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    .line 207
    invoke-virtual {p0}, Lnet/oauth/SimpleOAuthValidator;->currentTimeMsec()J

    move-result-wide v9

    move-object v1, p0

    move-object v2, p1

    move-wide v3, v7

    move-wide v5, v9

    .line 208
    invoke-virtual/range {v1 .. v6}, Lnet/oauth/SimpleOAuthValidator;->validateTimestamp(Lnet/oauth/OAuthMessage;JJ)V

    .line 209
    invoke-virtual/range {v1 .. v6}, Lnet/oauth/SimpleOAuthValidator;->validateNonce(Lnet/oauth/OAuthMessage;JJ)Ljava/util/Date;

    return-void
.end method

.method protected validateVersion(Lnet/oauth/OAuthMessage;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/oauth/OAuthException;,
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "oauth_version"

    .line 188
    invoke-virtual {p1, v0}, Lnet/oauth/OAuthMessage;->getParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 190
    invoke-static {p1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    cmpg-double p1, v0, v2

    if-ltz p1, :cond_0

    .line 191
    iget-wide v2, p0, Lnet/oauth/SimpleOAuthValidator;->maxVersion:D

    cmpg-double p1, v2, v0

    if-ltz p1, :cond_0

    goto :goto_0

    .line 192
    :cond_0
    new-instance p1, Lnet/oauth/OAuthProblemException;

    const-string v0, "version_rejected"

    invoke-direct {p1, v0}, Lnet/oauth/OAuthProblemException;-><init>(Ljava/lang/String;)V

    .line 193
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "1.0-"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lnet/oauth/SimpleOAuthValidator;->maxVersion:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "oauth_acceptable_versions"

    invoke-virtual {p1, v1, v0}, Lnet/oauth/OAuthProblemException;->setParameter(Ljava/lang/String;Ljava/lang/Object;)V

    .line 194
    throw p1

    :cond_1
    :goto_0
    return-void
.end method
