.class final Lde/telekom/epub/ui/manga/AniListAuth;
.super Ljava/lang/Object;
.source "AniListAuth.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;,
        Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;,
        Lde/telekom/epub/ui/manga/AniListAuth$ViewerCallback;,
        Lde/telekom/epub/ui/manga/AniListAuth$Session;
    }
.end annotation


# static fields
.field private static final AUTH_ENDPOINT:Ljava/lang/String; = "https://anilist.co/api/v2/oauth/authorize"

.field private static final MAIN:Landroid/os/Handler;

.field private static final MAX_REQUEST_BYTES:I = 0x4000

.field private static final MAX_TOKEN_LENGTH:I = 0x1000

.field private static final PAGE_LIFETIME_MS:J = 0x493e0L

.field static final PUBLIC_CLIENT_ID:Ljava/lang/String; = "61448"

.field private static final SECRET_CHARS:Ljava/lang/String; = "abcdefghjkmnpqrstuvwxyz23456789"

.field private static final TAG:Ljava/lang/String; = "TOLINO_ANILIST"


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 50
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lde/telekom/epub/ui/manga/AniListAuth;->MAIN:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    return-void
.end method

.method static synthetic access$000()Landroid/os/Handler;
    .registers 1

    .line 34
    sget-object v0, Lde/telekom/epub/ui/manga/AniListAuth;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;Ljava/lang/String;)V
    .registers 2

    .line 34
    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/AniListAuth;->postError(Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;Ljava/lang/String;)V

    return-void
.end method

.method static checkViewerAsync(Ljava/lang/String;Lde/telekom/epub/ui/manga/AniListAuth$ViewerCallback;)V
    .registers 4

    .line 151
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lde/telekom/epub/ui/manga/AniListAuth$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/manga/AniListAuth$1;-><init>(Ljava/lang/String;Lde/telekom/epub/ui/manga/AniListAuth$ViewerCallback;)V

    const-string p0, "AniListViewerCheck"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 163
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 164
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 165
    return-void
.end method

.method static checkViewerBlocking(Ljava/lang/String;)Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;
    .registers 6

    .line 122
    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListAuth;->cleanToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 123
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const-string v3, ""

    if-nez v0, :cond_16

    .line 124
    new-instance p0, Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;

    const-string v0, "Paste the AniList token first."

    invoke-direct {p0, v2, v3, v0, v1}, Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;-><init>(ZLjava/lang/String;Ljava/lang/String;Z)V

    return-object p0

    .line 127
    :cond_16
    :try_start_16
    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListClient;->viewer(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 128
    if-nez p0, :cond_1e

    move-object p0, v3

    goto :goto_24

    :cond_1e
    const-string v0, "name"

    invoke-virtual {p0, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 129
    :goto_24
    if-nez p0, :cond_28

    move-object p0, v3

    goto :goto_2c

    :cond_28
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 130
    :goto_2c
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_34

    const-string p0, "AniList user"

    .line 131
    :cond_34
    new-instance v0, Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;

    invoke-direct {v0, v1, p0, v3, v2}, Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;-><init>(ZLjava/lang/String;Ljava/lang/String;Z)V
    :try_end_39
    .catch Lde/telekom/epub/ui/manga/AniListClient$AniListException; {:try_start_16 .. :try_end_39} :catch_3a

    return-object v0

    .line 132
    :catch_3a
    move-exception p0

    .line 133
    iget v0, p0, Lde/telekom/epub/ui/manga/AniListClient$AniListException;->kind:I

    const/4 v4, 0x2

    if-ne v0, v4, :cond_42

    const/4 v0, 0x1

    goto :goto_43

    :cond_42
    const/4 v0, 0x0

    .line 135
    :goto_43
    if-eqz v0, :cond_48

    .line 136
    const-string p0, "AniList did not accept this token. It may be invalid or expired."

    goto :goto_6f

    .line 137
    :cond_48
    iget v4, p0, Lde/telekom/epub/ui/manga/AniListClient$AniListException;->kind:I

    if-ne v4, v1, :cond_4f

    .line 138
    const-string p0, "Could not reach AniList. Check Wi-Fi and try again."

    goto :goto_6f

    .line 139
    :cond_4f
    iget v1, p0, Lde/telekom/epub/ui/manga/AniListClient$AniListException;->kind:I

    const/4 v4, 0x3

    if-ne v1, v4, :cond_57

    .line 140
    const-string p0, "AniList is busy. Wait a minute and try again."

    goto :goto_6f

    .line 142
    :cond_57
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/AniListClient$AniListException;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_6d

    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/AniListClient$AniListException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_68

    goto :goto_6d

    .line 143
    :cond_68
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/AniListClient$AniListException;->getMessage()Ljava/lang/String;

    move-result-object p0

    goto :goto_6f

    :cond_6d
    :goto_6d
    const-string p0, "AniList returned an error."

    .line 145
    :goto_6f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "AniList viewer check failed: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v4, "TOLINO_ANILIST"

    invoke-static {v4, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 146
    new-instance v1, Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;

    invoke-direct {v1, v2, v3, p0, v0}, Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;-><init>(ZLjava/lang/String;Ljava/lang/String;Z)V

    return-object v1
.end method

.method private static cleanClientId(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 90
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 91
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 92
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_31

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x20

    if-le v1, v2, :cond_18

    goto :goto_31

    .line 93
    :cond_18
    const/4 v1, 0x0

    :goto_19
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_30

    .line 94
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 95
    const/16 v3, 0x30

    if-lt v2, v3, :cond_2f

    const/16 v3, 0x39

    if-le v2, v3, :cond_2c

    goto :goto_2f

    .line 93
    :cond_2c
    add-int/lit8 v1, v1, 0x1

    goto :goto_19

    .line 95
    :cond_2f
    :goto_2f
    return-object v0

    .line 97
    :cond_30
    return-object p0

    .line 92
    :cond_31
    :goto_31
    return-object v0
.end method

.method static cleanToken(Ljava/lang/String;)Ljava/lang/String;
    .registers 11

    .line 101
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 102
    :cond_5
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 103
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_c
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_29

    .line 104
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 105
    invoke-static {v4}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v5

    if-nez v5, :cond_26

    if-eqz v4, :cond_26

    const v5, 0xfeff

    if-eq v4, v5, :cond_26

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 103
    :cond_26
    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    .line 107
    :cond_29
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 108
    const/4 v5, 0x1

    const/4 v6, 0x0

    const-string v7, "Bearer"

    const/4 v8, 0x0

    const/4 v9, 0x6

    move-object v4, p0

    invoke-virtual/range {v4 .. v9}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v3

    if-eqz v3, :cond_5d

    .line 109
    const/4 v3, 0x6

    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 110
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 111
    nop

    :goto_43
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_59

    .line 112
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 113
    invoke-static {v3}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v4

    if-nez v4, :cond_56

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 111
    :cond_56
    add-int/lit8 v2, v2, 0x1

    goto :goto_43

    .line 115
    :cond_59
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 117
    :cond_5d
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x1000

    if-le v1, v2, :cond_66

    return-object v0

    .line 118
    :cond_66
    return-object p0
.end method

.method static clientId()Ljava/lang/String;
    .registers 2

    .line 84
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListStore;->readClientId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListAuth;->cleanClientId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 85
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_14

    const-string v0, "61448"

    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListAuth;->cleanClientId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 86
    :cond_14
    return-object v0
.end method

.method static localIpAddress(Landroid/content/Context;)Ljava/lang/String;
    .registers 7

    .line 169
    const-string v0, "TOLINO_ANILIST"

    if-eqz p0, :cond_72

    .line 170
    :try_start_4
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v1, "wifi"

    .line 171
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/WifiManager;

    .line 172
    if-eqz p0, :cond_72

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v1

    if-eqz v1, :cond_72

    .line 173
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object p0

    .line 174
    if-eqz p0, :cond_72

    .line 175
    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getIpAddress()I

    move-result p0

    .line 176
    if-eqz p0, :cond_72

    .line 177
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v2, "%d.%d.%d.%d"

    const/4 v3, 0x4

    new-array v3, v3, [Ljava/lang/Object;

    and-int/lit16 v4, p0, 0xff

    .line 178
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    shr-int/lit8 v4, p0, 0x8

    and-int/lit16 v4, v4, 0xff

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x1

    aput-object v4, v3, v5

    shr-int/lit8 v4, p0, 0x10

    and-int/lit16 v4, v4, 0xff

    .line 179
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x2

    aput-object v4, v3, v5

    shr-int/lit8 p0, p0, 0x18

    and-int/lit16 p0, p0, 0xff

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v4, 0x3

    aput-object p0, v3, v4

    .line 177
    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0
    :try_end_59
    .catchall {:try_start_4 .. :try_end_59} :catchall_5a

    return-object p0

    .line 184
    :catchall_5a
    move-exception p0

    .line 185
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Wi-Fi IP lookup failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_73

    .line 186
    :cond_72
    nop

    .line 188
    :goto_73
    :try_start_73
    invoke-static {}, Ljava/net/NetworkInterface;->getNetworkInterfaces()Ljava/util/Enumeration;

    move-result-object p0

    .line 189
    :cond_77
    :goto_77
    if-eqz p0, :cond_c5

    invoke-interface {p0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_c5

    .line 190
    invoke-interface {p0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/net/NetworkInterface;

    .line 191
    if-eqz v1, :cond_77

    invoke-virtual {v1}, Ljava/net/NetworkInterface;->isUp()Z

    move-result v2

    if-eqz v2, :cond_77

    invoke-virtual {v1}, Ljava/net/NetworkInterface;->isLoopback()Z

    move-result v2

    if-eqz v2, :cond_94

    goto :goto_77

    .line 192
    :cond_94
    invoke-virtual {v1}, Ljava/net/NetworkInterface;->getInetAddresses()Ljava/util/Enumeration;

    move-result-object v1

    .line 193
    :goto_98
    if-eqz v1, :cond_c4

    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_c4

    .line 194
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/net/InetAddress;

    .line 195
    instance-of v3, v2, Ljava/net/Inet4Address;

    if-eqz v3, :cond_c3

    invoke-virtual {v2}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    move-result v3

    if-nez v3, :cond_c3

    .line 196
    invoke-virtual {v2}, Ljava/net/InetAddress;->isSiteLocalAddress()Z

    move-result v3

    if-eqz v3, :cond_c3

    .line 197
    invoke-virtual {v2}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v2

    .line 198
    if-eqz v2, :cond_c3

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3
    :try_end_c0
    .catchall {:try_start_73 .. :try_end_c0} :catchall_c6

    if-lez v3, :cond_c3

    return-object v2

    .line 200
    :cond_c3
    goto :goto_98

    .line 201
    :cond_c4
    goto :goto_77

    .line 204
    :cond_c5
    goto :goto_dd

    .line 202
    :catchall_c6
    move-exception p0

    .line 203
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Network interface IP lookup failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    :goto_dd
    const-string p0, ""

    return-object p0
.end method

.method private static postError(Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;Ljava/lang/String;)V
    .registers 4

    .line 225
    sget-object v0, Lde/telekom/epub/ui/manga/AniListAuth;->MAIN:Landroid/os/Handler;

    new-instance v1, Lde/telekom/epub/ui/manga/AniListAuth$2;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/manga/AniListAuth$2;-><init>(Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 231
    return-void
.end method

.method static startLogin(Landroid/content/Context;Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;)Lde/telekom/epub/ui/manga/AniListAuth$Session;
    .registers 5

    .line 210
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListAuth;->clientId()Ljava/lang/String;

    move-result-object v0

    .line 211
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_11

    .line 212
    const-string p0, "AniList Client ID is not set.\n\nAdd your public Client ID to anilist_config.json as client_id or set PUBLIC_CLIENT_ID in the app."

    invoke-static {p1, p0}, Lde/telekom/epub/ui/manga/AniListAuth;->postError(Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;Ljava/lang/String;)V

    .line 215
    return-object v2

    .line 217
    :cond_11
    if-nez p0, :cond_14

    goto :goto_18

    :cond_14
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 218
    :goto_18
    invoke-static {v2}, Lde/telekom/epub/ui/manga/AniListStore;->init(Landroid/content/Context;)V

    .line 219
    new-instance p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;

    invoke-direct {p0, v2, v0, p1}, Lde/telekom/epub/ui/manga/AniListAuth$Session;-><init>(Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;)V

    .line 220
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->start()V

    .line 221
    return-object p0
.end method
