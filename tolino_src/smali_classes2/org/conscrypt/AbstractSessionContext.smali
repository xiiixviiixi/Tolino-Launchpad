.class abstract Lorg/conscrypt/AbstractSessionContext;
.super Ljava/lang/Object;
.source "AbstractSessionContext.java"

# interfaces
.implements Ljavax/net/ssl/SSLSessionContext;


# static fields
.field private static final DEFAULT_SESSION_TIMEOUT_SECONDS:I = 0x7080


# instance fields
.field private volatile maximumSize:I

.field private final sessions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lorg/conscrypt/ByteArray;",
            "Lorg/conscrypt/NativeSslSession;",
            ">;"
        }
    .end annotation
.end field

.field final sslCtxNativePointer:J

.field private volatile timeout:I


# direct methods
.method constructor <init>(I)V
    .registers 4
    .param p1, "maximumSize"    # I

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    const/16 v0, 0x7080

    iput v0, p0, Lorg/conscrypt/AbstractSessionContext;->timeout:I

    .line 42
    invoke-static {}, Lorg/conscrypt/NativeCrypto;->SSL_CTX_new()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/conscrypt/AbstractSessionContext;->sslCtxNativePointer:J

    .line 44
    new-instance v0, Lorg/conscrypt/AbstractSessionContext$1;

    invoke-direct {v0, p0}, Lorg/conscrypt/AbstractSessionContext$1;-><init>(Lorg/conscrypt/AbstractSessionContext;)V

    iput-object v0, p0, Lorg/conscrypt/AbstractSessionContext;->sessions:Ljava/util/Map;

    .line 67
    iput p1, p0, Lorg/conscrypt/AbstractSessionContext;->maximumSize:I

    .line 68
    return-void
.end method

.method static synthetic access$000(Lorg/conscrypt/AbstractSessionContext;)I
    .registers 2
    .param p0, "x0"    # Lorg/conscrypt/AbstractSessionContext;

    .line 31
    iget v0, p0, Lorg/conscrypt/AbstractSessionContext;->maximumSize:I

    return v0
.end method

.method private trimToSize()V
    .registers 6

    .line 291
    iget-object v0, p0, Lorg/conscrypt/AbstractSessionContext;->sessions:Ljava/util/Map;

    monitor-enter v0

    .line 292
    :try_start_3
    iget-object v1, p0, Lorg/conscrypt/AbstractSessionContext;->sessions:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    .line 293
    .local v1, "size":I
    iget v2, p0, Lorg/conscrypt/AbstractSessionContext;->maximumSize:I

    if-le v1, v2, :cond_2d

    .line 294
    iget v2, p0, Lorg/conscrypt/AbstractSessionContext;->maximumSize:I

    sub-int v2, v1, v2

    .line 295
    .local v2, "removals":I
    iget-object v3, p0, Lorg/conscrypt/AbstractSessionContext;->sessions:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 296
    .local v3, "i":Ljava/util/Iterator;, "Ljava/util/Iterator<Lorg/conscrypt/NativeSslSession;>;"
    :goto_1b
    add-int/lit8 v4, v2, -0x1

    .end local v2    # "removals":I
    .local v4, "removals":I
    if-lez v2, :cond_2d

    .line 297
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/conscrypt/NativeSslSession;

    .line 298
    .local v2, "session":Lorg/conscrypt/NativeSslSession;
    invoke-virtual {p0, v2}, Lorg/conscrypt/AbstractSessionContext;->onBeforeRemoveSession(Lorg/conscrypt/NativeSslSession;)V

    .line 299
    invoke-interface {v3}, Ljava/util/Iterator;->remove()V

    .line 300
    .end local v2    # "session":Lorg/conscrypt/NativeSslSession;
    move v2, v4

    goto :goto_1b

    .line 302
    .end local v1    # "size":I
    .end local v3    # "i":Ljava/util/Iterator;, "Ljava/util/Iterator<Lorg/conscrypt/NativeSslSession;>;"
    .end local v4    # "removals":I
    :cond_2d
    monitor-exit v0

    .line 303
    return-void

    .line 302
    :catchall_2f
    move-exception v1

    monitor-exit v0
    :try_end_31
    .catchall {:try_start_3 .. :try_end_31} :catchall_2f

    goto :goto_33

    :goto_32
    throw v1

    :goto_33
    goto :goto_32
.end method


# virtual methods
.method final cacheSession(Lorg/conscrypt/NativeSslSession;)V
    .registers 6
    .param p1, "session"    # Lorg/conscrypt/NativeSslSession;

    .line 203
    invoke-virtual {p1}, Lorg/conscrypt/NativeSslSession;->getId()[B

    move-result-object v0

    .line 204
    .local v0, "id":[B
    if-eqz v0, :cond_33

    array-length v1, v0

    if-nez v1, :cond_a

    goto :goto_33

    .line 208
    :cond_a
    iget-object v1, p0, Lorg/conscrypt/AbstractSessionContext;->sessions:Ljava/util/Map;

    monitor-enter v1

    .line 209
    :try_start_d
    new-instance v2, Lorg/conscrypt/ByteArray;

    invoke-direct {v2, v0}, Lorg/conscrypt/ByteArray;-><init>([B)V

    .line 210
    .local v2, "key":Lorg/conscrypt/ByteArray;
    iget-object v3, p0, Lorg/conscrypt/AbstractSessionContext;->sessions:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_25

    .line 211
    iget-object v3, p0, Lorg/conscrypt/AbstractSessionContext;->sessions:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/conscrypt/NativeSslSession;

    invoke-virtual {p0, v3}, Lorg/conscrypt/AbstractSessionContext;->removeSession(Lorg/conscrypt/NativeSslSession;)V

    .line 214
    :cond_25
    invoke-virtual {p0, p1}, Lorg/conscrypt/AbstractSessionContext;->onBeforeAddSession(Lorg/conscrypt/NativeSslSession;)V

    .line 216
    iget-object v3, p0, Lorg/conscrypt/AbstractSessionContext;->sessions:Ljava/util/Map;

    invoke-interface {v3, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 217
    nop

    .end local v2    # "key":Lorg/conscrypt/ByteArray;
    monitor-exit v1

    .line 218
    return-void

    .line 217
    :catchall_30
    move-exception v2

    monitor-exit v1
    :try_end_32
    .catchall {:try_start_d .. :try_end_32} :catchall_30

    throw v2

    .line 205
    :cond_33
    :goto_33
    return-void
.end method

.method protected finalize()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 193
    :try_start_0
    iget-wide v0, p0, Lorg/conscrypt/AbstractSessionContext;->sslCtxNativePointer:J

    invoke-static {v0, v1, p0}, Lorg/conscrypt/NativeCrypto;->SSL_CTX_free(JLorg/conscrypt/AbstractSessionContext;)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_a

    .line 195
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 196
    nop

    .line 197
    return-void

    .line 195
    :catchall_a
    move-exception v0

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    throw v0
.end method

.method public final getIds()Ljava/util/Enumeration;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Enumeration<",
            "[B>;"
        }
    .end annotation

    .line 78
    iget-object v0, p0, Lorg/conscrypt/AbstractSessionContext;->sessions:Ljava/util/Map;

    monitor-enter v0

    .line 79
    :try_start_3
    iget-object v1, p0, Lorg/conscrypt/AbstractSessionContext;->sessions:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    iget-object v2, p0, Lorg/conscrypt/AbstractSessionContext;->sessions:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    new-array v2, v2, [Lorg/conscrypt/NativeSslSession;

    invoke-interface {v1, v2}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 80
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 81
    .local v1, "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Lorg/conscrypt/NativeSslSession;>;"
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_24

    .line 82
    new-instance v0, Lorg/conscrypt/AbstractSessionContext$2;

    invoke-direct {v0, p0, v1}, Lorg/conscrypt/AbstractSessionContext$2;-><init>(Lorg/conscrypt/AbstractSessionContext;Ljava/util/Iterator;)V

    return-object v0

    .line 81
    .end local v1    # "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Lorg/conscrypt/NativeSslSession;>;"
    :catchall_24
    move-exception v1

    :try_start_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_25 .. :try_end_26} :catchall_24

    throw v1
.end method

.method public final getSession([B)Ljavax/net/ssl/SSLSession;
    .registers 5
    .param p1, "sessionId"    # [B

    .line 119
    if-eqz p1, :cond_25

    .line 122
    new-instance v0, Lorg/conscrypt/ByteArray;

    invoke-direct {v0, p1}, Lorg/conscrypt/ByteArray;-><init>([B)V

    .line 124
    .local v0, "key":Lorg/conscrypt/ByteArray;
    iget-object v1, p0, Lorg/conscrypt/AbstractSessionContext;->sessions:Ljava/util/Map;

    monitor-enter v1

    .line 125
    :try_start_a
    iget-object v2, p0, Lorg/conscrypt/AbstractSessionContext;->sessions:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/conscrypt/NativeSslSession;

    .line 126
    .local v2, "session":Lorg/conscrypt/NativeSslSession;
    monitor-exit v1
    :try_end_13
    .catchall {:try_start_a .. :try_end_13} :catchall_22

    .line 127
    if-eqz v2, :cond_20

    invoke-virtual {v2}, Lorg/conscrypt/NativeSslSession;->isValid()Z

    move-result v1

    if-eqz v1, :cond_20

    .line 128
    invoke-virtual {v2}, Lorg/conscrypt/NativeSslSession;->toSSLSession()Ljavax/net/ssl/SSLSession;

    move-result-object v1

    return-object v1

    .line 130
    :cond_20
    const/4 v1, 0x0

    return-object v1

    .line 126
    .end local v2    # "session":Lorg/conscrypt/NativeSslSession;
    :catchall_22
    move-exception v2

    :try_start_23
    monitor-exit v1
    :try_end_24
    .catchall {:try_start_23 .. :try_end_24} :catchall_22

    throw v2

    .line 120
    .end local v0    # "key":Lorg/conscrypt/ByteArray;
    :cond_25
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "sessionId"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final getSessionCacheSize()I
    .registers 2

    .line 135
    iget v0, p0, Lorg/conscrypt/AbstractSessionContext;->maximumSize:I

    return v0
.end method

.method final getSessionFromCache([B)Lorg/conscrypt/NativeSslSession;
    .registers 5
    .param p1, "sessionId"    # [B

    .line 242
    if-nez p1, :cond_4

    .line 243
    const/4 v0, 0x0

    return-object v0

    .line 248
    :cond_4
    iget-object v0, p0, Lorg/conscrypt/AbstractSessionContext;->sessions:Ljava/util/Map;

    monitor-enter v0

    .line 249
    :try_start_7
    iget-object v1, p0, Lorg/conscrypt/AbstractSessionContext;->sessions:Ljava/util/Map;

    new-instance v2, Lorg/conscrypt/ByteArray;

    invoke-direct {v2, p1}, Lorg/conscrypt/ByteArray;-><init>([B)V

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/conscrypt/NativeSslSession;

    .line 250
    .local v1, "session":Lorg/conscrypt/NativeSslSession;
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_7 .. :try_end_15} :catchall_2c

    .line 251
    if-eqz v1, :cond_27

    invoke-virtual {v1}, Lorg/conscrypt/NativeSslSession;->isValid()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 252
    invoke-virtual {v1}, Lorg/conscrypt/NativeSslSession;->isSingleUse()Z

    move-result v0

    if-eqz v0, :cond_26

    .line 253
    invoke-virtual {p0, v1}, Lorg/conscrypt/AbstractSessionContext;->removeSession(Lorg/conscrypt/NativeSslSession;)V

    .line 255
    :cond_26
    return-object v1

    .line 261
    :cond_27
    invoke-virtual {p0, p1}, Lorg/conscrypt/AbstractSessionContext;->getSessionFromPersistentCache([B)Lorg/conscrypt/NativeSslSession;

    move-result-object v0

    return-object v0

    .line 250
    .end local v1    # "session":Lorg/conscrypt/NativeSslSession;
    :catchall_2c
    move-exception v1

    :try_start_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_2d .. :try_end_2e} :catchall_2c

    throw v1
.end method

.method abstract getSessionFromPersistentCache([B)Lorg/conscrypt/NativeSslSession;
.end method

.method public final getSessionTimeout()I
    .registers 2

    .line 140
    iget v0, p0, Lorg/conscrypt/AbstractSessionContext;->timeout:I

    return v0
.end method

.method abstract onBeforeAddSession(Lorg/conscrypt/NativeSslSession;)V
.end method

.method abstract onBeforeRemoveSession(Lorg/conscrypt/NativeSslSession;)V
.end method

.method final removeSession(Lorg/conscrypt/NativeSslSession;)V
    .registers 6
    .param p1, "session"    # Lorg/conscrypt/NativeSslSession;

    .line 224
    invoke-virtual {p1}, Lorg/conscrypt/NativeSslSession;->getId()[B

    move-result-object v0

    .line 225
    .local v0, "id":[B
    if-eqz v0, :cond_1f

    array-length v1, v0

    if-nez v1, :cond_a

    goto :goto_1f

    .line 229
    :cond_a
    invoke-virtual {p0, p1}, Lorg/conscrypt/AbstractSessionContext;->onBeforeRemoveSession(Lorg/conscrypt/NativeSslSession;)V

    .line 231
    new-instance v1, Lorg/conscrypt/ByteArray;

    invoke-direct {v1, v0}, Lorg/conscrypt/ByteArray;-><init>([B)V

    .line 232
    .local v1, "key":Lorg/conscrypt/ByteArray;
    iget-object v2, p0, Lorg/conscrypt/AbstractSessionContext;->sessions:Ljava/util/Map;

    monitor-enter v2

    .line 233
    :try_start_15
    iget-object v3, p0, Lorg/conscrypt/AbstractSessionContext;->sessions:Ljava/util/Map;

    invoke-interface {v3, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 234
    monitor-exit v2

    .line 235
    return-void

    .line 234
    :catchall_1c
    move-exception v3

    monitor-exit v2
    :try_end_1e
    .catchall {:try_start_15 .. :try_end_1e} :catchall_1c

    throw v3

    .line 226
    .end local v1    # "key":Lorg/conscrypt/ByteArray;
    :cond_1f
    :goto_1f
    return-void
.end method

.method public final setSessionCacheSize(I)V
    .registers 4
    .param p1, "size"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 177
    if-ltz p1, :cond_c

    .line 181
    iget v0, p0, Lorg/conscrypt/AbstractSessionContext;->maximumSize:I

    .line 182
    .local v0, "oldMaximum":I
    iput p1, p0, Lorg/conscrypt/AbstractSessionContext;->maximumSize:I

    .line 185
    if-ge p1, v0, :cond_b

    .line 186
    invoke-direct {p0}, Lorg/conscrypt/AbstractSessionContext;->trimToSize()V

    .line 188
    :cond_b
    return-void

    .line 178
    .end local v0    # "oldMaximum":I
    :cond_c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "size < 0"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final setSessionTimeout(I)V
    .registers 7
    .param p1, "seconds"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 145
    if-ltz p1, :cond_40

    .line 149
    iget-object v0, p0, Lorg/conscrypt/AbstractSessionContext;->sessions:Ljava/util/Map;

    monitor-enter v0

    .line 151
    :try_start_5
    iput p1, p0, Lorg/conscrypt/AbstractSessionContext;->timeout:I

    .line 155
    if-lez p1, :cond_10

    .line 156
    iget-wide v1, p0, Lorg/conscrypt/AbstractSessionContext;->sslCtxNativePointer:J

    int-to-long v3, p1

    invoke-static {v1, v2, p0, v3, v4}, Lorg/conscrypt/NativeCrypto;->SSL_CTX_set_timeout(JLorg/conscrypt/AbstractSessionContext;J)J

    goto :goto_18

    .line 158
    :cond_10
    iget-wide v1, p0, Lorg/conscrypt/AbstractSessionContext;->sslCtxNativePointer:J

    const-wide/32 v3, 0x7fffffff

    invoke-static {v1, v2, p0, v3, v4}, Lorg/conscrypt/NativeCrypto;->SSL_CTX_set_timeout(JLorg/conscrypt/AbstractSessionContext;J)J

    .line 161
    :goto_18
    iget-object v1, p0, Lorg/conscrypt/AbstractSessionContext;->sessions:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 162
    .local v1, "i":Ljava/util/Iterator;, "Ljava/util/Iterator<Lorg/conscrypt/NativeSslSession;>;"
    :goto_22
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3b

    .line 163
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/conscrypt/NativeSslSession;

    .line 166
    .local v2, "session":Lorg/conscrypt/NativeSslSession;
    invoke-virtual {v2}, Lorg/conscrypt/NativeSslSession;->isValid()Z

    move-result v3

    if-nez v3, :cond_3a

    .line 168
    invoke-virtual {p0, v2}, Lorg/conscrypt/AbstractSessionContext;->onBeforeRemoveSession(Lorg/conscrypt/NativeSslSession;)V

    .line 169
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    .line 171
    .end local v2    # "session":Lorg/conscrypt/NativeSslSession;
    :cond_3a
    goto :goto_22

    .line 172
    .end local v1    # "i":Ljava/util/Iterator;, "Ljava/util/Iterator<Lorg/conscrypt/NativeSslSession;>;"
    :cond_3b
    monitor-exit v0

    .line 173
    return-void

    .line 172
    :catchall_3d
    move-exception v1

    monitor-exit v0
    :try_end_3f
    .catchall {:try_start_5 .. :try_end_3f} :catchall_3d

    throw v1

    .line 146
    :cond_40
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "seconds < 0"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_49

    :goto_48
    throw v0

    :goto_49
    goto :goto_48
.end method
