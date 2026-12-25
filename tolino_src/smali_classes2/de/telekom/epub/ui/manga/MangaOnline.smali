.class final Lde/telekom/epub/ui/manga/MangaOnline;
.super Ljava/lang/Object;
.source "MangaOnline.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/manga/MangaOnline$Listener;
    }
.end annotation


# static fields
.field private static final LISTENERS:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/manga/MangaOnline$Listener;",
            ">;"
        }
    .end annotation
.end field

.field private static final LOCK:Ljava/lang/Object;

.field private static final MAIN:Landroid/os/Handler;

.field private static final PROBE_HOST:Ljava/lang/String; = "graphql.anilist.co"

.field private static final PROBE_PORT:I = 0x1bb

.field private static final PROBE_TIMEOUT_MS:I = 0xbb8

.field private static final PROBE_TTL_MS:J = 0x3a98L

.field private static final TAG:Ljava/lang/String; = "TOLINO_MANGA"

.field private static appContext:Landroid/content/Context;

.field private static lastProbeAt:J

.field private static lastProbeOnline:Z

.field private static onlineState:Ljava/lang/Boolean;

.field private static probing:Z

.field private static receiver:Landroid/content/BroadcastReceiver;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 36
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/manga/MangaOnline;->LOCK:Ljava/lang/Object;

    .line 37
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lde/telekom/epub/ui/manga/MangaOnline;->MAIN:Landroid/os/Handler;

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/manga/MangaOnline;->LISTENERS:Ljava/util/ArrayList;

    .line 39
    const/4 v0, 0x0

    sput-object v0, Lde/telekom/epub/ui/manga/MangaOnline;->appContext:Landroid/content/Context;

    .line 40
    sput-object v0, Lde/telekom/epub/ui/manga/MangaOnline;->receiver:Landroid/content/BroadcastReceiver;

    .line 41
    sput-object v0, Lde/telekom/epub/ui/manga/MangaOnline;->onlineState:Ljava/lang/Boolean;

    .line 42
    const/4 v0, 0x0

    sput-boolean v0, Lde/telekom/epub/ui/manga/MangaOnline;->lastProbeOnline:Z

    .line 43
    const-wide/16 v1, 0x0

    sput-wide v1, Lde/telekom/epub/ui/manga/MangaOnline;->lastProbeAt:J

    .line 44
    sput-boolean v0, Lde/telekom/epub/ui/manga/MangaOnline;->probing:Z

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    return-void
.end method

.method static synthetic access$000(Z)V
    .registers 1

    .line 25
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaOnline;->refresh(Z)V

    return-void
.end method

.method static synthetic access$100()Ljava/lang/Object;
    .registers 1

    .line 25
    sget-object v0, Lde/telekom/epub/ui/manga/MangaOnline;->LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$202(Z)Z
    .registers 1

    .line 25
    sput-boolean p0, Lde/telekom/epub/ui/manga/MangaOnline;->probing:Z

    return p0
.end method

.method static synthetic access$302(Z)Z
    .registers 1

    .line 25
    sput-boolean p0, Lde/telekom/epub/ui/manga/MangaOnline;->lastProbeOnline:Z

    return p0
.end method

.method static synthetic access$402(J)J
    .registers 2

    .line 25
    sput-wide p0, Lde/telekom/epub/ui/manga/MangaOnline;->lastProbeAt:J

    return-wide p0
.end method

.method static synthetic access$500()Ljava/lang/Boolean;
    .registers 1

    .line 25
    sget-object v0, Lde/telekom/epub/ui/manga/MangaOnline;->onlineState:Ljava/lang/Boolean;

    return-object v0
.end method

.method static synthetic access$502(Ljava/lang/Boolean;)Ljava/lang/Boolean;
    .registers 1

    .line 25
    sput-object p0, Lde/telekom/epub/ui/manga/MangaOnline;->onlineState:Ljava/lang/Boolean;

    return-object p0
.end method

.method static synthetic access$600()V
    .registers 0

    .line 25
    invoke-static {}, Lde/telekom/epub/ui/manga/MangaOnline;->notifyListeners()V

    return-void
.end method

.method static synthetic access$700()Ljava/util/ArrayList;
    .registers 1

    .line 25
    sget-object v0, Lde/telekom/epub/ui/manga/MangaOnline;->LISTENERS:Ljava/util/ArrayList;

    return-object v0
.end method

.method static isNetworkConnected(Landroid/content/Context;)Z
    .registers 3

    .line 50
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 52
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v1, "connectivity"

    .line 53
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    .line 54
    if-nez p0, :cond_13

    return v0

    .line 55
    :cond_13
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object p0

    .line 56
    if-eqz p0, :cond_20

    invoke-virtual {p0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result p0
    :try_end_1d
    .catchall {:try_start_4 .. :try_end_1d} :catchall_21

    if-eqz p0, :cond_20

    const/4 v0, 0x1

    :cond_20
    return v0

    .line 57
    :catchall_21
    move-exception p0

    .line 58
    return v0
.end method

.method static isOnline(Landroid/content/Context;)Z
    .registers 3

    .line 64
    sget-object v0, Lde/telekom/epub/ui/manga/MangaOnline;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 65
    :try_start_3
    sget-object v1, Lde/telekom/epub/ui/manga/MangaOnline;->onlineState:Ljava/lang/Boolean;

    if-eqz v1, :cond_d

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 66
    :cond_d
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_13

    .line 67
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaOnline;->isNetworkConnected(Landroid/content/Context;)Z

    move-result p0

    return p0

    .line 66
    :catchall_13
    move-exception p0

    :try_start_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_14 .. :try_end_15} :catchall_13

    throw p0
.end method

.method private static notifyListeners()V
    .registers 4

    .line 216
    sget-object v0, Lde/telekom/epub/ui/manga/MangaOnline;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 217
    :try_start_3
    sget-object v1, Lde/telekom/epub/ui/manga/MangaOnline;->LISTENERS:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_d

    monitor-exit v0

    return-void

    .line 218
    :cond_d
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 219
    sget-object v1, Lde/telekom/epub/ui/manga/MangaOnline;->onlineState:Ljava/lang/Boolean;

    if-eqz v1, :cond_1e

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_1e

    const/4 v1, 0x1

    goto :goto_1f

    :cond_1e
    const/4 v1, 0x0

    .line 220
    :goto_1f
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_2b

    .line 221
    sget-object v0, Lde/telekom/epub/ui/manga/MangaOnline;->MAIN:Landroid/os/Handler;

    new-instance v3, Lde/telekom/epub/ui/manga/MangaOnline$3;

    invoke-direct {v3, v2, v1}, Lde/telekom/epub/ui/manga/MangaOnline$3;-><init>(Ljava/util/ArrayList;Z)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 235
    return-void

    .line 220
    :catchall_2b
    move-exception v1

    :try_start_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_2c .. :try_end_2d} :catchall_2b

    throw v1
.end method

.method private static refresh(Z)V
    .registers 11

    .line 136
    sget-object v0, Lde/telekom/epub/ui/manga/MangaOnline;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 137
    :try_start_3
    sget-object v1, Lde/telekom/epub/ui/manga/MangaOnline;->appContext:Landroid/content/Context;

    .line 138
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_6f

    .line 139
    if-nez v1, :cond_9

    return-void

    .line 140
    :cond_9
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaOnline;->isNetworkConnected(Landroid/content/Context;)Z

    move-result v1

    .line 141
    nop

    .line 142
    nop

    .line 143
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 144
    monitor-enter v0

    .line 146
    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez v1, :cond_22

    .line 147
    nop

    .line 148
    :try_start_19
    sput-boolean v5, Lde/telekom/epub/ui/manga/MangaOnline;->lastProbeOnline:Z

    .line 149
    sput-wide v2, Lde/telekom/epub/ui/manga/MangaOnline;->lastProbeAt:J

    const/4 p0, 0x0

    const/4 v1, 0x0

    goto :goto_4d

    .line 164
    :catchall_20
    move-exception p0

    goto :goto_6d

    .line 151
    :cond_22
    if-nez p0, :cond_35

    sget-wide v6, Lde/telekom/epub/ui/manga/MangaOnline;->lastProbeAt:J

    const-wide/16 v8, 0x0

    cmp-long p0, v6, v8

    if-lez p0, :cond_35

    sub-long/2addr v2, v6

    const-wide/16 v6, 0x3a98

    cmp-long p0, v2, v6

    if-gez p0, :cond_35

    const/4 p0, 0x1

    goto :goto_36

    :cond_35
    const/4 p0, 0x0

    .line 153
    :goto_36
    if-eqz p0, :cond_3c

    .line 154
    sget-boolean p0, Lde/telekom/epub/ui/manga/MangaOnline;->lastProbeOnline:Z

    const/4 v1, 0x0

    goto :goto_4d

    .line 156
    :cond_3c
    sget-object p0, Lde/telekom/epub/ui/manga/MangaOnline;->onlineState:Ljava/lang/Boolean;

    if-nez p0, :cond_42

    const/4 p0, 0x1

    goto :goto_46

    :cond_42
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    .line 157
    :goto_46
    sget-boolean v1, Lde/telekom/epub/ui/manga/MangaOnline;->probing:Z

    if-nez v1, :cond_4c

    const/4 v1, 0x1

    goto :goto_4d

    :cond_4c
    const/4 v1, 0x0

    .line 160
    :goto_4d
    sget-object v2, Lde/telekom/epub/ui/manga/MangaOnline;->onlineState:Ljava/lang/Boolean;

    if-eqz v2, :cond_5a

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eq v2, p0, :cond_58

    goto :goto_5a

    :cond_58
    const/4 v4, 0x0

    goto :goto_61

    .line 161
    :cond_5a
    :goto_5a
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    sput-object p0, Lde/telekom/epub/ui/manga/MangaOnline;->onlineState:Ljava/lang/Boolean;

    .line 162
    nop

    .line 164
    :goto_61
    monitor-exit v0
    :try_end_62
    .catchall {:try_start_19 .. :try_end_62} :catchall_20

    .line 165
    if-eqz v1, :cond_67

    invoke-static {}, Lde/telekom/epub/ui/manga/MangaOnline;->startProbe()V

    .line 166
    :cond_67
    if-eqz v4, :cond_6c

    invoke-static {}, Lde/telekom/epub/ui/manga/MangaOnline;->notifyListeners()V

    .line 167
    :cond_6c
    return-void

    .line 164
    :goto_6d
    :try_start_6d
    monitor-exit v0
    :try_end_6e
    .catchall {:try_start_6d .. :try_end_6e} :catchall_20

    throw p0

    .line 138
    :catchall_6f
    move-exception p0

    :try_start_70
    monitor-exit v0
    :try_end_71
    .catchall {:try_start_70 .. :try_end_71} :catchall_6f

    throw p0
.end method

.method static register(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaOnline$Listener;)V
    .registers 6

    .line 71
    if-eqz p0, :cond_64

    if-nez p1, :cond_5

    goto :goto_64

    .line 73
    :cond_5
    sget-object v0, Lde/telekom/epub/ui/manga/MangaOnline;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 74
    :try_start_8
    sget-object v1, Lde/telekom/epub/ui/manga/MangaOnline;->LISTENERS:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_13

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 75
    :cond_13
    sget-object v1, Lde/telekom/epub/ui/manga/MangaOnline;->appContext:Landroid/content/Context;
    :try_end_15
    .catchall {:try_start_8 .. :try_end_15} :catchall_61

    if-nez v1, :cond_25

    .line 77
    :try_start_17
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    sput-object v1, Lde/telekom/epub/ui/manga/MangaOnline;->appContext:Landroid/content/Context;
    :try_end_1d
    .catchall {:try_start_17 .. :try_end_1d} :catchall_1e

    .line 79
    goto :goto_1f

    .line 78
    :catchall_1e
    move-exception v1

    .line 80
    :goto_1f
    :try_start_1f
    sget-object v1, Lde/telekom/epub/ui/manga/MangaOnline;->appContext:Landroid/content/Context;

    if-nez v1, :cond_25

    sput-object p0, Lde/telekom/epub/ui/manga/MangaOnline;->appContext:Landroid/content/Context;

    .line 82
    :cond_25
    sget-object p0, Lde/telekom/epub/ui/manga/MangaOnline;->receiver:Landroid/content/BroadcastReceiver;

    if-nez p0, :cond_2c

    invoke-static {}, Lde/telekom/epub/ui/manga/MangaOnline;->registerReceiverLocked()V

    .line 83
    :cond_2c
    sget-object p0, Lde/telekom/epub/ui/manga/MangaOnline;->appContext:Landroid/content/Context;

    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaOnline;->isNetworkConnected(Landroid/content/Context;)Z

    move-result p0

    .line 84
    const/4 v1, 0x0

    if-nez p0, :cond_3c

    .line 85
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    sput-object p0, Lde/telekom/epub/ui/manga/MangaOnline;->onlineState:Ljava/lang/Boolean;

    goto :goto_51

    .line 86
    :cond_3c
    sget-object p0, Lde/telekom/epub/ui/manga/MangaOnline;->onlineState:Ljava/lang/Boolean;

    if-eqz p0, :cond_46

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-nez p0, :cond_51

    .line 88
    :cond_46
    const/4 p0, 0x1

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    sput-object p0, Lde/telekom/epub/ui/manga/MangaOnline;->onlineState:Ljava/lang/Boolean;

    .line 89
    const-wide/16 v2, 0x0

    sput-wide v2, Lde/telekom/epub/ui/manga/MangaOnline;->lastProbeAt:J

    .line 91
    :cond_51
    :goto_51
    sget-object p0, Lde/telekom/epub/ui/manga/MangaOnline;->onlineState:Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    .line 92
    monitor-exit v0
    :try_end_58
    .catchall {:try_start_1f .. :try_end_58} :catchall_61

    .line 94
    :try_start_58
    invoke-interface {p1, p0}, Lde/telekom/epub/ui/manga/MangaOnline$Listener;->onOnlineChanged(Z)V
    :try_end_5b
    .catchall {:try_start_58 .. :try_end_5b} :catchall_5c

    .line 96
    goto :goto_5d

    .line 95
    :catchall_5c
    move-exception p0

    .line 97
    :goto_5d
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaOnline;->refresh(Z)V

    .line 98
    return-void

    .line 92
    :catchall_61
    move-exception p0

    :try_start_62
    monitor-exit v0
    :try_end_63
    .catchall {:try_start_62 .. :try_end_63} :catchall_61

    throw p0

    .line 71
    :cond_64
    :goto_64
    return-void
.end method

.method private static registerReceiverLocked()V
    .registers 3

    .line 115
    sget-object v0, Lde/telekom/epub/ui/manga/MangaOnline;->appContext:Landroid/content/Context;

    if-eqz v0, :cond_49

    sget-object v0, Lde/telekom/epub/ui/manga/MangaOnline;->receiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_9

    goto :goto_49

    .line 116
    :cond_9
    new-instance v0, Lde/telekom/epub/ui/manga/MangaOnline$1;

    invoke-direct {v0}, Lde/telekom/epub/ui/manga/MangaOnline$1;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/manga/MangaOnline;->receiver:Landroid/content/BroadcastReceiver;

    .line 123
    :try_start_10
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 124
    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 125
    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 126
    const-string v1, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 127
    sget-object v1, Lde/telekom/epub/ui/manga/MangaOnline;->appContext:Landroid/content/Context;

    sget-object v2, Lde/telekom/epub/ui/manga/MangaOnline;->receiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_2b
    .catchall {:try_start_10 .. :try_end_2b} :catchall_2c

    .line 131
    goto :goto_48

    .line 128
    :catchall_2c
    move-exception v0

    .line 129
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "online receiver failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_MANGA"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    const/4 v0, 0x0

    sput-object v0, Lde/telekom/epub/ui/manga/MangaOnline;->receiver:Landroid/content/BroadcastReceiver;

    .line 132
    :goto_48
    return-void

    .line 115
    :cond_49
    :goto_49
    return-void
.end method

.method private static startProbe()V
    .registers 4

    .line 171
    sget-object v0, Lde/telekom/epub/ui/manga/MangaOnline;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 172
    :try_start_3
    sget-boolean v1, Lde/telekom/epub/ui/manga/MangaOnline;->probing:Z

    if-nez v1, :cond_24

    sget-object v1, Lde/telekom/epub/ui/manga/MangaOnline;->appContext:Landroid/content/Context;

    if-nez v1, :cond_c

    goto :goto_24

    .line 173
    :cond_c
    const/4 v2, 0x1

    sput-boolean v2, Lde/telekom/epub/ui/manga/MangaOnline;->probing:Z

    .line 174
    nop

    .line 175
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_26

    .line 176
    new-instance v0, Ljava/lang/Thread;

    new-instance v3, Lde/telekom/epub/ui/manga/MangaOnline$2;

    invoke-direct {v3, v1}, Lde/telekom/epub/ui/manga/MangaOnline$2;-><init>(Landroid/content/Context;)V

    const-string v1, "MangaOnlineProbe"

    invoke-direct {v0, v3, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 209
    invoke-virtual {v0, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 210
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 211
    return-void

    .line 172
    :cond_24
    :goto_24
    :try_start_24
    monitor-exit v0

    return-void

    .line 175
    :catchall_26
    move-exception v1

    monitor-exit v0
    :try_end_28
    .catchall {:try_start_24 .. :try_end_28} :catchall_26

    throw v1
.end method

.method static unregister(Lde/telekom/epub/ui/manga/MangaOnline$Listener;)V
    .registers 3

    .line 101
    if-nez p0, :cond_3

    return-void

    .line 102
    :cond_3
    sget-object v0, Lde/telekom/epub/ui/manga/MangaOnline;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 103
    :try_start_6
    sget-object v1, Lde/telekom/epub/ui/manga/MangaOnline;->LISTENERS:Ljava/util/ArrayList;

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 104
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_1f

    sget-object p0, Lde/telekom/epub/ui/manga/MangaOnline;->receiver:Landroid/content/BroadcastReceiver;
    :try_end_13
    .catchall {:try_start_6 .. :try_end_13} :catchall_21

    if-eqz p0, :cond_1f

    .line 106
    :try_start_15
    sget-object v1, Lde/telekom/epub/ui/manga/MangaOnline;->appContext:Landroid/content/Context;

    invoke-virtual {v1, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_1a
    .catchall {:try_start_15 .. :try_end_1a} :catchall_1b

    .line 108
    goto :goto_1c

    .line 107
    :catchall_1b
    move-exception p0

    .line 109
    :goto_1c
    const/4 p0, 0x0

    :try_start_1d
    sput-object p0, Lde/telekom/epub/ui/manga/MangaOnline;->receiver:Landroid/content/BroadcastReceiver;

    .line 111
    :cond_1f
    monitor-exit v0

    .line 112
    return-void

    .line 111
    :catchall_21
    move-exception p0

    monitor-exit v0
    :try_end_23
    .catchall {:try_start_1d .. :try_end_23} :catchall_21

    throw p0
.end method
