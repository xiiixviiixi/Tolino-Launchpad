.class public final Lorg/conscrypt/ClientSessionContext;
.super Lorg/conscrypt/AbstractSessionContext;
.source "ClientSessionContext.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/conscrypt/ClientSessionContext$HostAndPort;
    }
.end annotation


# instance fields
.field private persistentCache:Lorg/conscrypt/SSLClientSessionCache;

.field private final sessionsByHostAndPort:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lorg/conscrypt/ClientSessionContext$HostAndPort;",
            "Ljava/util/List<",
            "Lorg/conscrypt/NativeSslSession;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .registers 2

    .line 45
    const/16 v0, 0xa

    invoke-direct {p0, v0}, Lorg/conscrypt/AbstractSessionContext;-><init>(I)V

    .line 39
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/conscrypt/ClientSessionContext;->sessionsByHostAndPort:Ljava/util/Map;

    .line 46
    return-void
.end method

.method private getSession(Ljava/lang/String;I)Lorg/conscrypt/NativeSslSession;
    .registers 9
    .param p1, "host"    # Ljava/lang/String;
    .param p2, "port"    # I

    .line 118
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 119
    return-object v0

    .line 122
    :cond_4
    new-instance v1, Lorg/conscrypt/ClientSessionContext$HostAndPort;

    invoke-direct {v1, p1, p2}, Lorg/conscrypt/ClientSessionContext$HostAndPort;-><init>(Ljava/lang/String;I)V

    .line 123
    .local v1, "key":Lorg/conscrypt/ClientSessionContext$HostAndPort;
    const/4 v2, 0x0

    .line 124
    .local v2, "session":Lorg/conscrypt/NativeSslSession;
    iget-object v3, p0, Lorg/conscrypt/ClientSessionContext;->sessionsByHostAndPort:Ljava/util/Map;

    monitor-enter v3

    .line 125
    :try_start_d
    iget-object v4, p0, Lorg/conscrypt/ClientSessionContext;->sessionsByHostAndPort:Ljava/util/Map;

    invoke-interface {v4, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 126
    .local v4, "sessions":Ljava/util/List;, "Ljava/util/List<Lorg/conscrypt/NativeSslSession;>;"
    if-eqz v4, :cond_25

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    if-lez v5, :cond_25

    .line 127
    const/4 v5, 0x0

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/conscrypt/NativeSslSession;

    move-object v2, v5

    .line 129
    .end local v4    # "sessions":Ljava/util/List;, "Ljava/util/List<Lorg/conscrypt/NativeSslSession;>;"
    :cond_25
    monitor-exit v3
    :try_end_26
    .catchall {:try_start_d .. :try_end_26} :catchall_4a

    .line 130
    if-eqz v2, :cond_2f

    invoke-virtual {v2}, Lorg/conscrypt/NativeSslSession;->isValid()Z

    move-result v3

    if-eqz v3, :cond_2f

    .line 131
    return-object v2

    .line 137
    :cond_2f
    iget-object v3, p0, Lorg/conscrypt/ClientSessionContext;->persistentCache:Lorg/conscrypt/SSLClientSessionCache;

    if-eqz v3, :cond_49

    .line 138
    invoke-interface {v3, p1, p2}, Lorg/conscrypt/SSLClientSessionCache;->getSessionData(Ljava/lang/String;I)[B

    move-result-object v3

    .line 139
    .local v3, "data":[B
    if-eqz v3, :cond_49

    .line 140
    invoke-static {p0, v3, p1, p2}, Lorg/conscrypt/NativeSslSession;->newInstance(Lorg/conscrypt/AbstractSessionContext;[BLjava/lang/String;I)Lorg/conscrypt/NativeSslSession;

    move-result-object v2

    .line 141
    if-eqz v2, :cond_49

    invoke-virtual {v2}, Lorg/conscrypt/NativeSslSession;->isValid()Z

    move-result v4

    if-eqz v4, :cond_49

    .line 142
    invoke-direct {p0, v1, v2}, Lorg/conscrypt/ClientSessionContext;->putSession(Lorg/conscrypt/ClientSessionContext$HostAndPort;Lorg/conscrypt/NativeSslSession;)V

    .line 143
    return-object v2

    .line 148
    .end local v3    # "data":[B
    :cond_49
    return-object v0

    .line 129
    :catchall_4a
    move-exception v0

    :try_start_4b
    monitor-exit v3
    :try_end_4c
    .catchall {:try_start_4b .. :try_end_4c} :catchall_4a

    throw v0
.end method

.method private putSession(Lorg/conscrypt/ClientSessionContext$HostAndPort;Lorg/conscrypt/NativeSslSession;)V
    .registers 8
    .param p1, "key"    # Lorg/conscrypt/ClientSessionContext$HostAndPort;
    .param p2, "session"    # Lorg/conscrypt/NativeSslSession;

    .line 152
    iget-object v0, p0, Lorg/conscrypt/ClientSessionContext;->sessionsByHostAndPort:Ljava/util/Map;

    monitor-enter v0

    .line 153
    :try_start_3
    iget-object v1, p0, Lorg/conscrypt/ClientSessionContext;->sessionsByHostAndPort:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 154
    .local v1, "sessions":Ljava/util/List;, "Ljava/util/List<Lorg/conscrypt/NativeSslSession;>;"
    if-nez v1, :cond_18

    .line 155
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    move-object v1, v2

    .line 156
    iget-object v2, p0, Lorg/conscrypt/ClientSessionContext;->sessionsByHostAndPort:Ljava/util/Map;

    invoke-interface {v2, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 161
    :cond_18
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_44

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/conscrypt/NativeSslSession;

    invoke-virtual {v3}, Lorg/conscrypt/NativeSslSession;->isSingleUse()Z

    move-result v3

    invoke-virtual {p2}, Lorg/conscrypt/NativeSslSession;->isSingleUse()Z

    move-result v4

    if-eq v3, v4, :cond_44

    .line 162
    :goto_2f
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3f

    .line 163
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/conscrypt/NativeSslSession;

    invoke-virtual {p0, v3}, Lorg/conscrypt/ClientSessionContext;->removeSession(Lorg/conscrypt/NativeSslSession;)V

    goto :goto_2f

    .line 167
    :cond_3f
    iget-object v2, p0, Lorg/conscrypt/ClientSessionContext;->sessionsByHostAndPort:Ljava/util/Map;

    invoke-interface {v2, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 169
    :cond_44
    invoke-interface {v1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 170
    nop

    .end local v1    # "sessions":Ljava/util/List;, "Ljava/util/List<Lorg/conscrypt/NativeSslSession;>;"
    monitor-exit v0

    .line 171
    return-void

    .line 170
    :catchall_4a
    move-exception v1

    monitor-exit v0
    :try_end_4c
    .catchall {:try_start_3 .. :try_end_4c} :catchall_4a

    goto :goto_4e

    :goto_4d
    throw v1

    :goto_4e
    goto :goto_4d
.end method

.method private removeSession(Lorg/conscrypt/ClientSessionContext$HostAndPort;Lorg/conscrypt/NativeSslSession;)V
    .registers 6
    .param p1, "key"    # Lorg/conscrypt/ClientSessionContext$HostAndPort;
    .param p2, "session"    # Lorg/conscrypt/NativeSslSession;

    .line 174
    iget-object v0, p0, Lorg/conscrypt/ClientSessionContext;->sessionsByHostAndPort:Ljava/util/Map;

    monitor-enter v0

    .line 175
    :try_start_3
    iget-object v1, p0, Lorg/conscrypt/ClientSessionContext;->sessionsByHostAndPort:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 176
    .local v1, "sessions":Ljava/util/List;, "Ljava/util/List<Lorg/conscrypt/NativeSslSession;>;"
    if-eqz v1, :cond_1b

    .line 177
    invoke-interface {v1, p2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 178
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1b

    .line 179
    iget-object v2, p0, Lorg/conscrypt/ClientSessionContext;->sessionsByHostAndPort:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 182
    .end local v1    # "sessions":Ljava/util/List;, "Ljava/util/List<Lorg/conscrypt/NativeSslSession;>;"
    :cond_1b
    monitor-exit v0

    .line 183
    return-void

    .line 182
    :catchall_1d
    move-exception v1

    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_3 .. :try_end_1f} :catchall_1d

    throw v1
.end method


# virtual methods
.method declared-synchronized getCachedSession(Ljava/lang/String;ILorg/conscrypt/SSLParametersImpl;)Lorg/conscrypt/NativeSslSession;
    .registers 15
    .param p1, "hostName"    # Ljava/lang/String;
    .param p2, "port"    # I
    .param p3, "sslParameters"    # Lorg/conscrypt/SSLParametersImpl;

    monitor-enter p0

    .line 61
    const/4 v0, 0x0

    if-nez p1, :cond_6

    .line 62
    monitor-exit p0

    return-object v0

    .line 65
    :cond_6
    :try_start_6
    invoke-direct {p0, p1, p2}, Lorg/conscrypt/ClientSessionContext;->getSession(Ljava/lang/String;I)Lorg/conscrypt/NativeSslSession;

    move-result-object v1
    :try_end_a
    .catchall {:try_start_6 .. :try_end_a} :catchall_53

    .line 66
    .local v1, "session":Lorg/conscrypt/NativeSslSession;
    if-nez v1, :cond_e

    .line 67
    monitor-exit p0

    return-object v0

    .line 70
    :cond_e
    :try_start_e
    invoke-virtual {v1}, Lorg/conscrypt/NativeSslSession;->getProtocol()Ljava/lang/String;

    move-result-object v2

    .line 71
    .local v2, "protocol":Ljava/lang/String;
    const/4 v3, 0x0

    .line 72
    .local v3, "protocolFound":Z
    iget-object v4, p3, Lorg/conscrypt/SSLParametersImpl;->enabledProtocols:[Ljava/lang/String;

    array-length v5, v4

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_18
    if-ge v7, v5, :cond_27

    aget-object v8, v4, v7

    .line 73
    .local v8, "enabledProtocol":Ljava/lang/String;
    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9
    :try_end_20
    .catchall {:try_start_e .. :try_end_20} :catchall_53

    if-eqz v9, :cond_24

    .line 74
    const/4 v3, 0x1

    .line 75
    goto :goto_27

    .line 72
    .end local v8    # "enabledProtocol":Ljava/lang/String;
    :cond_24
    add-int/lit8 v7, v7, 0x1

    goto :goto_18

    .line 78
    .end local p0    # "this":Lorg/conscrypt/ClientSessionContext;
    :cond_27
    :goto_27
    if-nez v3, :cond_2b

    .line 79
    monitor-exit p0

    return-object v0

    .line 82
    :cond_2b
    :try_start_2b
    invoke-virtual {v1}, Lorg/conscrypt/NativeSslSession;->getCipherSuite()Ljava/lang/String;

    move-result-object v4

    .line 83
    .local v4, "cipherSuite":Ljava/lang/String;
    const/4 v5, 0x0

    .line 84
    .local v5, "cipherSuiteFound":Z
    invoke-virtual {p3}, Lorg/conscrypt/SSLParametersImpl;->getEnabledCipherSuites()[Ljava/lang/String;

    move-result-object v7

    array-length v8, v7

    :goto_35
    if-ge v6, v8, :cond_44

    aget-object v9, v7, v6

    .line 85
    .local v9, "enabledCipherSuite":Ljava/lang/String;
    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10
    :try_end_3d
    .catchall {:try_start_2b .. :try_end_3d} :catchall_53

    if-eqz v10, :cond_41

    .line 86
    const/4 v5, 0x1

    .line 87
    goto :goto_44

    .line 84
    .end local v9    # "enabledCipherSuite":Ljava/lang/String;
    :cond_41
    add-int/lit8 v6, v6, 0x1

    goto :goto_35

    .line 90
    :cond_44
    :goto_44
    if-nez v5, :cond_48

    .line 91
    monitor-exit p0

    return-object v0

    .line 94
    :cond_48
    :try_start_48
    invoke-virtual {v1}, Lorg/conscrypt/NativeSslSession;->isSingleUse()Z

    move-result v0

    if-eqz v0, :cond_51

    .line 95
    invoke-virtual {p0, v1}, Lorg/conscrypt/ClientSessionContext;->removeSession(Lorg/conscrypt/NativeSslSession;)V
    :try_end_51
    .catchall {:try_start_48 .. :try_end_51} :catchall_53

    .line 97
    :cond_51
    monitor-exit p0

    return-object v1

    .line 60
    .end local v1    # "session":Lorg/conscrypt/NativeSslSession;
    .end local v2    # "protocol":Ljava/lang/String;
    .end local v3    # "protocolFound":Z
    .end local v4    # "cipherSuite":Ljava/lang/String;
    .end local v5    # "cipherSuiteFound":Z
    .end local p1    # "hostName":Ljava/lang/String;
    .end local p2    # "port":I
    .end local p3    # "sslParameters":Lorg/conscrypt/SSLParametersImpl;
    :catchall_53
    move-exception p1

    monitor-exit p0

    goto :goto_57

    :goto_56
    throw p1

    :goto_57
    goto :goto_56
.end method

.method getSessionFromPersistentCache([B)Lorg/conscrypt/NativeSslSession;
    .registers 3
    .param p1, "sessionId"    # [B

    .line 219
    const/4 v0, 0x0

    return-object v0
.end method

.method onBeforeAddSession(Lorg/conscrypt/NativeSslSession;)V
    .registers 8
    .param p1, "session"    # Lorg/conscrypt/NativeSslSession;

    .line 187
    invoke-virtual {p1}, Lorg/conscrypt/NativeSslSession;->getPeerHost()Ljava/lang/String;

    move-result-object v0

    .line 188
    .local v0, "host":Ljava/lang/String;
    invoke-virtual {p1}, Lorg/conscrypt/NativeSslSession;->getPeerPort()I

    move-result v1

    .line 189
    .local v1, "port":I
    if-nez v0, :cond_b

    .line 190
    return-void

    .line 193
    :cond_b
    new-instance v2, Lorg/conscrypt/ClientSessionContext$HostAndPort;

    invoke-direct {v2, v0, v1}, Lorg/conscrypt/ClientSessionContext$HostAndPort;-><init>(Ljava/lang/String;I)V

    .line 194
    .local v2, "key":Lorg/conscrypt/ClientSessionContext$HostAndPort;
    invoke-direct {p0, v2, p1}, Lorg/conscrypt/ClientSessionContext;->putSession(Lorg/conscrypt/ClientSessionContext$HostAndPort;Lorg/conscrypt/NativeSslSession;)V

    .line 197
    iget-object v3, p0, Lorg/conscrypt/ClientSessionContext;->persistentCache:Lorg/conscrypt/SSLClientSessionCache;

    if-eqz v3, :cond_2c

    invoke-virtual {p1}, Lorg/conscrypt/NativeSslSession;->isSingleUse()Z

    move-result v3

    if-nez v3, :cond_2c

    .line 198
    invoke-virtual {p1}, Lorg/conscrypt/NativeSslSession;->toBytes()[B

    move-result-object v3

    .line 199
    .local v3, "data":[B
    if-eqz v3, :cond_2c

    .line 200
    iget-object v4, p0, Lorg/conscrypt/ClientSessionContext;->persistentCache:Lorg/conscrypt/SSLClientSessionCache;

    invoke-virtual {p1}, Lorg/conscrypt/NativeSslSession;->toSSLSession()Ljavax/net/ssl/SSLSession;

    move-result-object v5

    invoke-interface {v4, v5, v3}, Lorg/conscrypt/SSLClientSessionCache;->putSessionData(Ljavax/net/ssl/SSLSession;[B)V

    .line 203
    .end local v3    # "data":[B
    :cond_2c
    return-void
.end method

.method onBeforeRemoveSession(Lorg/conscrypt/NativeSslSession;)V
    .registers 5
    .param p1, "session"    # Lorg/conscrypt/NativeSslSession;

    .line 207
    invoke-virtual {p1}, Lorg/conscrypt/NativeSslSession;->getPeerHost()Ljava/lang/String;

    move-result-object v0

    .line 208
    .local v0, "host":Ljava/lang/String;
    if-nez v0, :cond_7

    .line 209
    return-void

    .line 211
    :cond_7
    invoke-virtual {p1}, Lorg/conscrypt/NativeSslSession;->getPeerPort()I

    move-result v1

    .line 212
    .local v1, "port":I
    new-instance v2, Lorg/conscrypt/ClientSessionContext$HostAndPort;

    invoke-direct {v2, v0, v1}, Lorg/conscrypt/ClientSessionContext$HostAndPort;-><init>(Ljava/lang/String;I)V

    .line 213
    .local v2, "hostAndPortKey":Lorg/conscrypt/ClientSessionContext$HostAndPort;
    invoke-direct {p0, v2, p1}, Lorg/conscrypt/ClientSessionContext;->removeSession(Lorg/conscrypt/ClientSessionContext$HostAndPort;Lorg/conscrypt/NativeSslSession;)V

    .line 214
    return-void
.end method

.method public setPersistentCache(Lorg/conscrypt/SSLClientSessionCache;)V
    .registers 2
    .param p1, "persistentCache"    # Lorg/conscrypt/SSLClientSessionCache;

    .line 53
    iput-object p1, p0, Lorg/conscrypt/ClientSessionContext;->persistentCache:Lorg/conscrypt/SSLClientSessionCache;

    .line 54
    return-void
.end method

.method size()I
    .registers 6

    .line 101
    const/4 v0, 0x0

    .line 102
    .local v0, "size":I
    iget-object v1, p0, Lorg/conscrypt/ClientSessionContext;->sessionsByHostAndPort:Ljava/util/Map;

    monitor-enter v1

    .line 103
    :try_start_4
    iget-object v2, p0, Lorg/conscrypt/ClientSessionContext;->sessionsByHostAndPort:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_20

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 104
    .local v3, "sessions":Ljava/util/List;, "Ljava/util/List<Lorg/conscrypt/NativeSslSession;>;"
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    add-int/2addr v0, v4

    .line 105
    .end local v3    # "sessions":Ljava/util/List;, "Ljava/util/List<Lorg/conscrypt/NativeSslSession;>;"
    goto :goto_e

    .line 106
    :cond_20
    monitor-exit v1

    .line 107
    return v0

    .line 106
    :catchall_22
    move-exception v2

    monitor-exit v1
    :try_end_24
    .catchall {:try_start_4 .. :try_end_24} :catchall_22

    goto :goto_26

    :goto_25
    throw v2

    :goto_26
    goto :goto_25
.end method
