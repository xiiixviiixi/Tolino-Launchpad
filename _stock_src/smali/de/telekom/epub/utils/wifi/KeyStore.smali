.class public Lde/telekom/epub/utils/wifi/KeyStore;
.super Ljava/lang/Object;
.source "KeyStore.java"


# static fields
.field public static final KEY_NOT_FOUND:I = 0x7

.field public static final LOCKED:I = 0x2

.field public static final NO_ERROR:I = 0x1

.field public static final PERMISSION_DENIED:I = 0x6

.field public static final PROTOCOL_ERROR:I = 0x5

.field public static final SYSTEM_ERROR:I = 0x4

.field public static final UNDEFINED_ACTION:I = 0x9

.field public static final UNINITIALIZED:I = 0x3

.field public static final VALUE_CORRUPTED:I = 0x8

.field public static final WRONG_PASSWORD:I = 0xa

.field private static final sAddress:Landroid/net/LocalSocketAddress;


# instance fields
.field private mError:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 46
    new-instance v0, Landroid/net/LocalSocketAddress;

    sget-object v1, Landroid/net/LocalSocketAddress$Namespace;->RESERVED:Landroid/net/LocalSocketAddress$Namespace;

    const-string v2, "keystore"

    invoke-direct {v0, v2, v1}, Landroid/net/LocalSocketAddress;-><init>(Ljava/lang/String;Landroid/net/LocalSocketAddress$Namespace;)V

    sput-object v0, Lde/telekom/epub/utils/wifi/KeyStore;->sAddress:Landroid/net/LocalSocketAddress;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 74
    iput v0, p0, Lde/telekom/epub/utils/wifi/KeyStore;->mError:I

    return-void
.end method

.method private varargs execute(I[[B)Ljava/util/ArrayList;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[[B)",
            "Ljava/util/ArrayList<",
            "[B>;"
        }
    .end annotation

    const/4 v0, 0x5

    .line 104
    iput v0, p0, Lde/telekom/epub/utils/wifi/KeyStore;->mError:I

    .line 106
    array-length v0, p2

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x0

    if-ge v2, v0, :cond_2

    aget-object v4, p2, v2

    if-eqz v4, :cond_1

    .line 107
    array-length v4, v4

    const v5, 0xffff

    if-le v4, v5, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-object v3

    .line 112
    :cond_2
    new-instance v0, Landroid/net/LocalSocket;

    invoke-direct {v0}, Landroid/net/LocalSocket;-><init>()V

    .line 114
    :try_start_0
    sget-object v2, Lde/telekom/epub/utils/wifi/KeyStore;->sAddress:Landroid/net/LocalSocketAddress;

    invoke-virtual {v0, v2}, Landroid/net/LocalSocket;->connect(Landroid/net/LocalSocketAddress;)V

    .line 116
    invoke-virtual {v0}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    .line 117
    invoke-virtual {v2, p1}, Ljava/io/OutputStream;->write(I)V

    .line 118
    array-length p1, p2

    const/4 v4, 0x0

    :goto_2
    if-ge v4, p1, :cond_3

    aget-object v5, p2, v4

    .line 119
    array-length v6, v5

    shr-int/lit8 v6, v6, 0x8

    invoke-virtual {v2, v6}, Ljava/io/OutputStream;->write(I)V

    .line 120
    array-length v6, v5

    invoke-virtual {v2, v6}, Ljava/io/OutputStream;->write(I)V

    .line 121
    invoke-virtual {v2, v5}, Ljava/io/OutputStream;->write([B)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 123
    :cond_3
    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V

    .line 124
    invoke-virtual {v0}, Landroid/net/LocalSocket;->shutdownOutput()V

    .line 126
    invoke-virtual {v0}, Landroid/net/LocalSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    .line 127
    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result p2

    const/4 v2, -0x1

    const/4 v4, 0x1

    if-eq p2, v4, :cond_5

    if-eq p2, v2, :cond_4

    .line 129
    iput p2, p0, Lde/telekom/epub/utils/wifi/KeyStore;->mError:I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_5
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 157
    :cond_4
    :try_start_1
    invoke-virtual {v0}, Landroid/net/LocalSocket;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    return-object v3

    .line 134
    :cond_5
    :try_start_2
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 137
    :goto_3
    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result v5

    if-ne v5, v2, :cond_6

    .line 151
    iput v4, p0, Lde/telekom/epub/utils/wifi/KeyStore;->mError:I
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_5
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 157
    :try_start_3
    invoke-virtual {v0}, Landroid/net/LocalSocket;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    :catch_1
    return-object p2

    .line 140
    :cond_6
    :try_start_4
    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result v6
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_5
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-ne v6, v2, :cond_7

    .line 157
    :try_start_5
    invoke-virtual {v0}, Landroid/net/LocalSocket;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2

    :catch_2
    return-object v3

    :cond_7
    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v5, v6

    .line 143
    :try_start_6
    new-array v6, v5, [B

    const/4 v7, 0x0

    :goto_4
    if-ge v7, v5, :cond_9

    sub-int v8, v5, v7

    .line 145
    invoke-virtual {p1, v6, v7, v8}, Ljava/io/InputStream;->read([BII)I

    move-result v8
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_5
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    if-ne v8, v2, :cond_8

    .line 157
    :try_start_7
    invoke-virtual {v0}, Landroid/net/LocalSocket;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_3

    :catch_3
    return-object v3

    :cond_8
    add-int/2addr v7, v8

    goto :goto_4

    .line 149
    :cond_9
    :try_start_8
    invoke-virtual {p2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_5
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception p1

    .line 157
    :try_start_9
    invoke-virtual {v0}, Landroid/net/LocalSocket;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_4

    .line 160
    :catch_4
    throw p1

    .line 157
    :catch_5
    :try_start_a
    invoke-virtual {v0}, Landroid/net/LocalSocket;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_6

    :catch_6
    return-object v3
.end method

.method private static getBytes(Ljava/lang/String;)[B
    .locals 1

    :try_start_0
    const-string v0, "UTF-8"

    .line 52
    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 55
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static getInstance()Lde/telekom/epub/utils/wifi/KeyStore;
    .locals 1

    .line 61
    new-instance v0, Lde/telekom/epub/utils/wifi/KeyStore;

    invoke-direct {v0}, Lde/telekom/epub/utils/wifi/KeyStore;-><init>()V

    return-object v0
.end method

.method private static toString([B)Ljava/lang/String;
    .locals 2

    .line 67
    :try_start_0
    new-instance v0, Ljava/lang/String;

    const-string v1, "UTF-8"

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p0

    .line 70
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method


# virtual methods
.method public contains(Ljava/lang/String;)Z
    .locals 0

    .line 88
    invoke-static {p1}, Lde/telekom/epub/utils/wifi/KeyStore;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/utils/wifi/KeyStore;->contains([B)Z

    move-result p1

    return p1
.end method

.method public contains([B)Z
    .locals 3

    const/4 v0, 0x1

    new-array v1, v0, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/16 p1, 0x65

    .line 82
    invoke-direct {p0, p1, v1}, Lde/telekom/epub/utils/wifi/KeyStore;->execute(I[[B)Ljava/util/ArrayList;

    .line 83
    iget p1, p0, Lde/telekom/epub/utils/wifi/KeyStore;->mError:I

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public delete(Ljava/lang/String;)Z
    .locals 0

    .line 99
    invoke-static {p1}, Lde/telekom/epub/utils/wifi/KeyStore;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/utils/wifi/KeyStore;->delete([B)Z

    move-result p1

    return p1
.end method

.method public delete([B)Z
    .locals 3

    const/4 v0, 0x1

    new-array v1, v0, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/16 p1, 0x64

    .line 93
    invoke-direct {p0, p1, v1}, Lde/telekom/epub/utils/wifi/KeyStore;->execute(I[[B)Ljava/util/ArrayList;

    .line 94
    iget p1, p0, Lde/telekom/epub/utils/wifi/KeyStore;->mError:I

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public get(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 172
    invoke-static {p1}, Lde/telekom/epub/utils/wifi/KeyStore;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/utils/wifi/KeyStore;->get([B)[B

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 173
    :cond_0
    invoke-static {p1}, Lde/telekom/epub/utils/wifi/KeyStore;->toString([B)Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public get([B)[B
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [[B

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/16 p1, 0x67

    .line 166
    invoke-direct {p0, p1, v0}, Lde/telekom/epub/utils/wifi/KeyStore;->execute(I[[B)Ljava/util/ArrayList;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 167
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    :goto_1
    return-object p1
.end method

.method public getLastError()I
    .locals 1

    .line 178
    iget v0, p0, Lde/telekom/epub/utils/wifi/KeyStore;->mError:I

    return v0
.end method

.method public lock()Z
    .locals 3

    const/4 v0, 0x0

    new-array v1, v0, [[B

    const/16 v2, 0x6c

    .line 183
    invoke-direct {p0, v2, v1}, Lde/telekom/epub/utils/wifi/KeyStore;->execute(I[[B)Ljava/util/ArrayList;

    .line 184
    iget v1, p0, Lde/telekom/epub/utils/wifi/KeyStore;->mError:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method public password(Ljava/lang/String;)Z
    .locals 0

    .line 200
    invoke-static {p1}, Lde/telekom/epub/utils/wifi/KeyStore;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/utils/wifi/KeyStore;->password([B)Z

    move-result p1

    return p1
.end method

.method public password(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    .line 205
    invoke-static {p1}, Lde/telekom/epub/utils/wifi/KeyStore;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lde/telekom/epub/utils/wifi/KeyStore;->getBytes(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/utils/wifi/KeyStore;->password([B[B)Z

    move-result p1

    return p1
.end method

.method public password([B)Z
    .locals 0

    .line 189
    invoke-virtual {p0, p1, p1}, Lde/telekom/epub/utils/wifi/KeyStore;->password([B[B)Z

    move-result p1

    return p1
.end method

.method public password([B[B)Z
    .locals 2

    const/4 v0, 0x2

    new-array v0, v0, [[B

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 p1, 0x1

    aput-object p2, v0, p1

    const/16 p2, 0x70

    .line 194
    invoke-direct {p0, p2, v0}, Lde/telekom/epub/utils/wifi/KeyStore;->execute(I[[B)Ljava/util/ArrayList;

    .line 195
    iget p2, p0, Lde/telekom/epub/utils/wifi/KeyStore;->mError:I

    if-ne p2, p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public put(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    .line 216
    invoke-static {p1}, Lde/telekom/epub/utils/wifi/KeyStore;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lde/telekom/epub/utils/wifi/KeyStore;->getBytes(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/utils/wifi/KeyStore;->put([B[B)Z

    move-result p1

    return p1
.end method

.method public put([B[B)Z
    .locals 2

    const/4 v0, 0x2

    new-array v0, v0, [[B

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 p1, 0x1

    aput-object p2, v0, p1

    const/16 p2, 0x69

    .line 210
    invoke-direct {p0, p2, v0}, Lde/telekom/epub/utils/wifi/KeyStore;->execute(I[[B)Ljava/util/ArrayList;

    .line 211
    iget p2, p0, Lde/telekom/epub/utils/wifi/KeyStore;->mError:I

    if-ne p2, p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public reset()Z
    .locals 3

    const/4 v0, 0x0

    new-array v1, v0, [[B

    const/16 v2, 0x72

    .line 221
    invoke-direct {p0, v2, v1}, Lde/telekom/epub/utils/wifi/KeyStore;->execute(I[[B)Ljava/util/ArrayList;

    .line 222
    iget v1, p0, Lde/telekom/epub/utils/wifi/KeyStore;->mError:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method public saw(Ljava/lang/String;)[Ljava/lang/String;
    .locals 3

    .line 233
    invoke-static {p1}, Lde/telekom/epub/utils/wifi/KeyStore;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/utils/wifi/KeyStore;->saw([B)[[B

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 237
    :cond_0
    array-length v0, p1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 238
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_1

    .line 239
    aget-object v2, p1, v1

    invoke-static {v2}, Lde/telekom/epub/utils/wifi/KeyStore;->toString([B)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public saw([B)[[B
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [[B

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/16 p1, 0x73

    .line 227
    invoke-direct {p0, p1, v0}, Lde/telekom/epub/utils/wifi/KeyStore;->execute(I[[B)Ljava/util/ArrayList;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 228
    :cond_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [[B

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    :goto_0
    check-cast p1, [[B

    return-object p1
.end method

.method public test()I
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [[B

    const/16 v1, 0x74

    .line 246
    invoke-direct {p0, v1, v0}, Lde/telekom/epub/utils/wifi/KeyStore;->execute(I[[B)Ljava/util/ArrayList;

    .line 247
    iget v0, p0, Lde/telekom/epub/utils/wifi/KeyStore;->mError:I

    return v0
.end method

.method public unlock(Ljava/lang/String;)Z
    .locals 0

    .line 258
    invoke-static {p1}, Lde/telekom/epub/utils/wifi/KeyStore;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/utils/wifi/KeyStore;->unlock([B)Z

    move-result p1

    return p1
.end method

.method public unlock([B)Z
    .locals 3

    const/4 v0, 0x1

    new-array v1, v0, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/16 p1, 0x75

    .line 252
    invoke-direct {p0, p1, v1}, Lde/telekom/epub/utils/wifi/KeyStore;->execute(I[[B)Ljava/util/ArrayList;

    .line 253
    iget p1, p0, Lde/telekom/epub/utils/wifi/KeyStore;->mError:I

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
