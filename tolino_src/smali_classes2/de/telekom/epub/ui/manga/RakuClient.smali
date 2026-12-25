.class final Lde/telekom/epub/ui/manga/RakuClient;
.super Ljava/lang/Object;
.source "RakuClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/manga/RakuClient$Resp;
    }
.end annotation


# static fields
.field private static final BASE:Ljava/lang/String; = "http://127.0.0.1:8787"

.field static final BRIDGE_PKG:Ljava/lang/String; = "git.shin.rakuyomi_bridge.headless"

.field static final DEFAULT_DOWNLOAD_DIR:Ljava/lang/String; = "/storage/sdcard1/koreader/rakuyomi/downloads"

.field private static final MAX_BODY:I = 0x300000

.field static final START_URI:Ljava/lang/String; = "rakuyomi_bridge://start"

.field static final STOP_URI:Ljava/lang/String; = "rakuyomi_bridge://stop"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    return-void
.end method

.method static addToLibrary(Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;
    .registers 4

    .line 203
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/mangas/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lde/telekom/epub/ui/manga/RakuClient;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p1}, Lde/telekom/epub/ui/manga/RakuClient;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "/add-to-library"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    const/16 v0, 0x61a8

    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/manga/RakuClient;->post(Ljava/lang/String;Ljava/lang/String;I)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object p0

    return-object p0
.end method

.method static availableSources()Lde/telekom/epub/ui/manga/RakuClient$Resp;
    .registers 2

    .line 175
    const-string v0, "/available-sources"

    const v1, 0x15f90

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuClient;->get(Ljava/lang/String;I)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object v0

    return-object v0
.end method

.method private static base64UrlNoPad([B)Ljava/lang/String;
    .registers 10

    .line 316
    nop

    .line 317
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 318
    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 319
    :goto_8
    array-length v3, p0

    if-ge v2, v3, :cond_68

    .line 320
    add-int/lit8 v3, v2, 0x1

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    .line 321
    array-length v4, p0

    const/4 v5, -0x1

    if-ge v3, v4, :cond_1c

    add-int/lit8 v4, v3, 0x1

    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    goto :goto_1e

    :cond_1c
    move v4, v3

    const/4 v3, -0x1

    .line 322
    :goto_1e
    array-length v6, p0

    if-ge v4, v6, :cond_2a

    add-int/lit8 v5, v4, 0x1

    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    move v8, v5

    move v5, v4

    move v4, v8

    .line 323
    :cond_2a
    shr-int/lit8 v6, v2, 0x2

    const-string v7, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_"

    invoke-virtual {v7, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 324
    and-int/lit8 v2, v2, 0x3

    shl-int/lit8 v2, v2, 0x4

    if-gez v3, :cond_3d

    const/4 v6, 0x0

    goto :goto_3f

    :cond_3d
    shr-int/lit8 v6, v3, 0x4

    :goto_3f
    or-int/2addr v2, v6

    invoke-virtual {v7, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 325
    if-ltz v3, :cond_5b

    .line 326
    and-int/lit8 v2, v3, 0xf

    shl-int/lit8 v2, v2, 0x2

    if-gez v5, :cond_51

    const/4 v3, 0x0

    goto :goto_53

    :cond_51
    shr-int/lit8 v3, v5, 0x6

    :goto_53
    or-int/2addr v2, v3

    invoke-virtual {v7, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 328
    :cond_5b
    if-ltz v5, :cond_66

    .line 329
    and-int/lit8 v2, v5, 0x3f

    invoke-virtual {v7, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 331
    :cond_66
    move v2, v4

    goto :goto_8

    .line 332
    :cond_68
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static cancelJob(Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;
    .registers 3

    .line 242
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/jobs/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lde/telekom/epub/ui/manga/RakuClient;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x3a98

    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/RakuClient;->delete(Ljava/lang/String;I)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object p0

    return-object p0
.end method

.method static chapterHash(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 305
    const-string v0, "UTF-8"

    :try_start_2
    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1
    :try_end_8
    .catchall {:try_start_2 .. :try_end_8} :catchall_31

    .line 306
    const-string v2, ""

    if-nez p0, :cond_d

    move-object p0, v2

    :cond_d
    :try_start_d
    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/security/MessageDigest;->update([B)V

    .line 307
    if-nez p1, :cond_17

    move-object p1, v2

    :cond_17
    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/security/MessageDigest;->update([B)V

    .line 308
    if-nez p2, :cond_21

    move-object p2, v2

    :cond_21
    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/security/MessageDigest;->update([B)V

    .line 309
    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    invoke-static {p0}, Lde/telekom/epub/ui/manga/RakuClient;->base64UrlNoPad([B)Ljava/lang/String;

    move-result-object p0
    :try_end_30
    .catchall {:try_start_d .. :try_end_30} :catchall_31

    return-object p0

    .line 310
    :catchall_31
    move-exception p0

    .line 311
    const/4 p0, 0x0

    return-object p0
.end method

.method static chapterPath(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 291
    if-eqz p0, :cond_8

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_a

    :cond_8
    const-string p0, "/storage/sdcard1/koreader/rakuyomi/downloads"

    .line 292
    :cond_a
    const/4 v0, 0x0

    if-eqz p1, :cond_89

    if-eqz p2, :cond_89

    if-nez p3, :cond_12

    goto :goto_89

    .line 293
    :cond_12
    invoke-static {p1, p2, p3}, Lde/telekom/epub/ui/manga/RakuClient;->chapterHash(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 294
    if-nez p1, :cond_19

    return-object v0

    .line 295
    :cond_19
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, "/"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 296
    new-instance p1, Ljava/io/File;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ".cbz"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 297
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p2

    const-wide/16 v1, 0x0

    if-eqz p2, :cond_5d

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide p2

    cmp-long v3, p2, v1

    if-lez v3, :cond_5d

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 298
    :cond_5d
    new-instance p1, Ljava/io/File;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, ".epub"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 299
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_88

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide p2

    cmp-long p0, p2, v1

    if-lez p0, :cond_88

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 300
    :cond_88
    return-object v0

    .line 292
    :cond_89
    :goto_89
    return-object v0
.end method

.method static chapters(Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;
    .registers 4

    .line 191
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/mangas/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lde/telekom/epub/ui/manga/RakuClient;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p1}, Lde/telekom/epub/ui/manga/RakuClient;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "/chapters"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0x61a8

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/RakuClient;->get(Ljava/lang/String;I)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object p0

    return-object p0
.end method

.method static createDownloadJob(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;
    .registers 5

    .line 226
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 228
    :try_start_5
    const-string v1, "source_id"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 229
    const-string p0, "manga_id"

    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 230
    const-string p0, "chapter_id"

    invoke-virtual {v0, p0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 231
    const-string p0, "current_chapter_id"

    invoke-virtual {v0, p0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_19
    .catchall {:try_start_5 .. :try_end_19} :catchall_1a

    .line 233
    goto :goto_1b

    .line 232
    :catchall_1a
    move-exception p0

    .line 234
    :goto_1b
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0x4e20

    const-string p2, "/jobs/download-chapter"

    invoke-static {p2, p0, p1}, Lde/telekom/epub/ui/manga/RakuClient;->post(Ljava/lang/String;Ljava/lang/String;I)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object p0

    return-object p0
.end method

.method static delete(Ljava/lang/String;I)Lde/telekom/epub/ui/manga/RakuClient$Resp;
    .registers 4

    .line 163
    const-string v0, "DELETE"

    const/4 v1, 0x0

    invoke-static {v0, p0, v1, p1}, Lde/telekom/epub/ui/manga/RakuClient;->request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object p0

    return-object p0
.end method

.method static details(Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;
    .registers 4

    .line 187
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/mangas/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lde/telekom/epub/ui/manga/RakuClient;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p1}, Lde/telekom/epub/ui/manga/RakuClient;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "/details"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const p1, 0x15f90

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/RakuClient;->get(Ljava/lang/String;I)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object p0

    return-object p0
.end method

.method static downloadDir()Ljava/lang/String;
    .registers 3

    .line 278
    invoke-static {}, Lde/telekom/epub/ui/manga/RakuClient;->settings()Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object v0

    .line 279
    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->ok()Z

    move-result v1

    if-eqz v1, :cond_31

    .line 280
    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->obj()Lorg/json/JSONObject;

    move-result-object v0

    .line 281
    if-eqz v0, :cond_31

    const-string v1, "storage_path"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_31

    .line 282
    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 283
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_31

    const-string v1, "null"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_31

    return-object v0

    .line 286
    :cond_31
    const-string v0, "/storage/sdcard1/koreader/rakuyomi/downloads"

    return-object v0
.end method

.method static enc(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 82
    const-string v0, ""

    if-nez p0, :cond_5

    move-object p0, v0

    :cond_5
    :try_start_5
    const-string v1, "UTF-8"

    invoke-static {p0, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "+"

    const-string v2, "%20"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0
    :try_end_13
    .catchall {:try_start_5 .. :try_end_13} :catchall_14

    return-object p0

    .line 83
    :catchall_14
    move-exception p0

    .line 84
    return-object v0
.end method

.method static get(Ljava/lang/String;I)Lde/telekom/epub/ui/manga/RakuClient$Resp;
    .registers 4

    .line 151
    const-string v0, "GET"

    const/4 v1, 0x0

    invoke-static {v0, p0, v1, p1}, Lde/telekom/epub/ui/manga/RakuClient;->request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object p0

    return-object p0
.end method

.method static installSource(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;)Lde/telekom/epub/ui/manga/RakuClient$Resp;
    .registers 5

    .line 246
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 248
    if-eqz p1, :cond_15

    :try_start_7
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_15

    .line 249
    const-string v1, "source_of_source"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_15

    .line 254
    :catchall_13
    move-exception p1

    goto :goto_23

    .line 251
    :cond_15
    :goto_15
    if-eqz p2, :cond_22

    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result p1

    if-lez p1, :cond_22

    .line 252
    const-string p1, "languages"

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_22
    .catchall {:try_start_7 .. :try_end_22} :catchall_13

    .line 255
    :cond_22
    nop

    .line 256
    :goto_23
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "/available-sources/"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p0}, Lde/telekom/epub/ui/manga/RakuClient;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "/install"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const p2, 0x2bf20

    invoke-static {p0, p1, p2}, Lde/telekom/epub/ui/manga/RakuClient;->post(Ljava/lang/String;Ljava/lang/String;I)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object p0

    return-object p0
.end method

.method static installedSources()Lde/telekom/epub/ui/manga/RakuClient$Resp;
    .registers 2

    .line 171
    const-string v0, "/installed-sources"

    const/16 v1, 0x3a98

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuClient;->get(Ljava/lang/String;I)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object v0

    return-object v0
.end method

.method static job(Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;
    .registers 3

    .line 238
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/jobs/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lde/telekom/epub/ui/manga/RakuClient;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x4e20

    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/RakuClient;->get(Ljava/lang/String;I)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object p0

    return-object p0
.end method

.method static markChapterRead(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Lde/telekom/epub/ui/manga/RakuClient$Resp;
    .registers 6

    .line 216
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 218
    :try_start_5
    const-string v1, "state"

    invoke-virtual {v0, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_a
    .catchall {:try_start_5 .. :try_end_a} :catchall_b

    .line 220
    goto :goto_c

    .line 219
    :catchall_b
    move-exception p3

    .line 221
    :goto_c
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/mangas/"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-static {p0}, Lde/telekom/epub/ui/manga/RakuClient;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p3, "/"

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p1}, Lde/telekom/epub/ui/manga/RakuClient;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "/chapters/"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p2}, Lde/telekom/epub/ui/manga/RakuClient;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "/mark-as-read"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 222
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    .line 221
    const/16 p2, 0x4e20

    invoke-static {p0, p1, p2}, Lde/telekom/epub/ui/manga/RakuClient;->post(Ljava/lang/String;Ljava/lang/String;I)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object p0

    return-object p0
.end method

.method static ping()Z
    .registers 2

    .line 167
    const-string v0, "/health-check"

    const/16 v1, 0x5dc

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuClient;->get(Ljava/lang/String;I)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->ok()Z

    move-result v0

    return v0
.end method

.method static post(Ljava/lang/String;Ljava/lang/String;I)Lde/telekom/epub/ui/manga/RakuClient$Resp;
    .registers 4

    .line 155
    const-string v0, "POST"

    invoke-static {v0, p0, p1, p2}, Lde/telekom/epub/ui/manga/RakuClient;->request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object p0

    return-object p0
.end method

.method static put(Ljava/lang/String;Ljava/lang/String;I)Lde/telekom/epub/ui/manga/RakuClient$Resp;
    .registers 4

    .line 159
    const-string v0, "PUT"

    invoke-static {v0, p0, p1, p2}, Lde/telekom/epub/ui/manga/RakuClient;->request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object p0

    return-object p0
.end method

.method private static readStream(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 132
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 133
    :cond_5
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 135
    const/16 v1, 0x2000

    :try_start_c
    new-array v1, v1, [B

    .line 137
    :cond_e
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_20

    .line 138
    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 139
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v2
    :try_end_1c
    .catchall {:try_start_c .. :try_end_1c} :catchall_32

    const/high16 v3, 0x300000

    if-le v2, v3, :cond_e

    .line 143
    :cond_20
    :try_start_20
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_23
    .catchall {:try_start_20 .. :try_end_23} :catchall_24

    .line 145
    goto :goto_26

    .line 144
    :catchall_24
    move-exception p0

    .line 146
    nop

    .line 147
    :goto_26
    new-instance p0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object p0

    .line 142
    :catchall_32
    move-exception v0

    .line 143
    :try_start_33
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_36
    .catchall {:try_start_33 .. :try_end_36} :catchall_37

    .line 145
    goto :goto_38

    .line 144
    :catchall_37
    move-exception p0

    .line 146
    :goto_38
    goto :goto_3a

    :goto_39
    throw v0

    :goto_3a
    goto :goto_39
.end method

.method static refreshChapters(Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;
    .registers 4

    .line 195
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/mangas/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lde/telekom/epub/ui/manga/RakuClient;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p1}, Lde/telekom/epub/ui/manga/RakuClient;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "/refresh-chapters"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "0"

    const v0, 0x15f90

    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/manga/RakuClient;->post(Ljava/lang/String;Ljava/lang/String;I)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object p0

    return-object p0
.end method

.method static refreshDetails(Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;
    .registers 4

    .line 199
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/mangas/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lde/telekom/epub/ui/manga/RakuClient;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p1}, Lde/telekom/epub/ui/manga/RakuClient;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "/refresh-details"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "0"

    const v0, 0x15f90

    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/manga/RakuClient;->post(Ljava/lang/String;Ljava/lang/String;I)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object p0

    return-object p0
.end method

.method static removeFromLibrary(Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;
    .registers 4

    .line 207
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/mangas/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lde/telekom/epub/ui/manga/RakuClient;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p1}, Lde/telekom/epub/ui/manga/RakuClient;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "/remove-from-library"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    const/16 v0, 0x61a8

    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/manga/RakuClient;->post(Ljava/lang/String;Ljava/lang/String;I)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object p0

    return-object p0
.end method

.method static request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lde/telekom/epub/ui/manga/RakuClient$Resp;
    .registers 9

    .line 89
    const-string v0, "application/json"

    .line 91
    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Ljava/net/URL;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "http://127.0.0.1:8787"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 92
    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;
    :try_end_21
    .catchall {:try_start_3 .. :try_end_21} :catchall_86

    .line 93
    const/16 v2, 0x9c4

    :try_start_23
    invoke-virtual {p1, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 94
    invoke-virtual {p1, p3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 95
    invoke-virtual {p1, p0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 96
    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 97
    const-string p0, "Accept"

    invoke-virtual {p1, p0, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    if-eqz p2, :cond_61

    .line 99
    const-string p0, "UTF-8"

    invoke-virtual {p2, p0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    .line 100
    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 101
    const-string p2, "Content-Type"

    invoke-virtual {p1, p2, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    array-length p2, p0

    invoke-virtual {p1, p2}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 103
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p2
    :try_end_4e
    .catchall {:try_start_23 .. :try_end_4e} :catchall_83

    .line 105
    :try_start_4e
    invoke-virtual {p2, p0}, Ljava/io/OutputStream;->write([B)V

    .line 106
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V
    :try_end_54
    .catchall {:try_start_4e .. :try_end_54} :catchall_5a

    .line 109
    :try_start_54
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_57
    .catchall {:try_start_54 .. :try_end_57} :catchall_58

    .line 111
    goto :goto_61

    .line 110
    :catchall_58
    move-exception p0

    .line 112
    goto :goto_61

    .line 108
    :catchall_5a
    move-exception p0

    .line 109
    :try_start_5b
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_5e
    .catchall {:try_start_5b .. :try_end_5e} :catchall_5f

    .line 111
    goto :goto_60

    .line 110
    :catchall_5f
    move-exception p2

    .line 112
    :goto_60
    :try_start_60
    throw p0

    .line 114
    :cond_61
    :goto_61
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p0

    .line 115
    const/16 p2, 0x190

    if-lt p0, p2, :cond_6e

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p2

    goto :goto_72

    :cond_6e
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p2

    .line 116
    :goto_72
    invoke-static {p2}, Lde/telekom/epub/ui/manga/RakuClient;->readStream(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p2

    .line 117
    new-instance p3, Lde/telekom/epub/ui/manga/RakuClient$Resp;

    invoke-direct {p3, p0, p2, v1}, Lde/telekom/epub/ui/manga/RakuClient$Resp;-><init>(ILjava/lang/String;Ljava/lang/String;)V
    :try_end_7b
    .catchall {:try_start_60 .. :try_end_7b} :catchall_83

    .line 122
    if-eqz p1, :cond_82

    .line 124
    :try_start_7d
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_80
    .catchall {:try_start_7d .. :try_end_80} :catchall_81

    .line 126
    goto :goto_82

    .line 125
    :catchall_81
    move-exception p0

    .line 117
    :cond_82
    :goto_82
    return-object p3

    .line 118
    :catchall_83
    move-exception p0

    move-object v1, p1

    goto :goto_87

    :catchall_86
    move-exception p0

    .line 119
    :goto_87
    :try_start_87
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_92

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_96

    :cond_92
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    .line 120
    :goto_96
    new-instance p1, Lde/telekom/epub/ui/manga/RakuClient$Resp;

    const-string p2, ""

    const/4 p3, -0x1

    invoke-direct {p1, p3, p2, p0}, Lde/telekom/epub/ui/manga/RakuClient$Resp;-><init>(ILjava/lang/String;Ljava/lang/String;)V
    :try_end_9e
    .catchall {:try_start_87 .. :try_end_9e} :catchall_a6

    .line 122
    if-eqz v1, :cond_a5

    .line 124
    :try_start_a0
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_a3
    .catchall {:try_start_a0 .. :try_end_a3} :catchall_a4

    .line 126
    goto :goto_a5

    .line 125
    :catchall_a4
    move-exception p0

    .line 120
    :cond_a5
    :goto_a5
    return-object p1

    .line 122
    :catchall_a6
    move-exception p0

    if-eqz v1, :cond_ae

    .line 124
    :try_start_a9
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_ac
    .catchall {:try_start_a9 .. :try_end_ac} :catchall_ad

    .line 126
    goto :goto_ae

    .line 125
    :catchall_ad
    move-exception p1

    .line 128
    :cond_ae
    :goto_ae
    throw p0
.end method

.method static search(Ljava/lang/String;I)Lde/telekom/epub/ui/manga/RakuClient$Resp;
    .registers 4

    .line 179
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/mangas?q="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lde/telekom/epub/ui/manga/RakuClient;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "&page="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const p1, 0x15f90

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/RakuClient;->get(Ljava/lang/String;I)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object p0

    return-object p0
.end method

.method static settings()Lde/telekom/epub/ui/manga/RakuClient$Resp;
    .registers 2

    .line 183
    const-string v0, "/settings"

    const/16 v1, 0x2710

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuClient;->get(Ljava/lang/String;I)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object v0

    return-object v0
.end method

.method static settingsLanguages()Lorg/json/JSONArray;
    .registers 2

    .line 264
    invoke-static {}, Lde/telekom/epub/ui/manga/RakuClient;->settings()Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object v0

    .line 265
    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->ok()Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 266
    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->obj()Lorg/json/JSONObject;

    move-result-object v0

    .line 267
    if-eqz v0, :cond_1f

    .line 268
    const-string v1, "languages"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 269
    if-eqz v0, :cond_1f

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_1f

    return-object v0

    .line 272
    :cond_1f
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 273
    const-string v1, "en"

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 274
    return-object v0
.end method

.method static str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 75
    if-eqz p0, :cond_12

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_12

    .line 76
    :cond_9
    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 77
    if-nez p0, :cond_10

    goto :goto_11

    :cond_10
    move-object p2, p0

    :goto_11
    return-object p2

    .line 75
    :cond_12
    :goto_12
    return-object p2
.end method

.method static uninstallSource(Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;
    .registers 3

    .line 260
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/installed-sources/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lde/telekom/epub/ui/manga/RakuClient;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x7530

    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/RakuClient;->delete(Ljava/lang/String;I)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object p0

    return-object p0
.end method

.method static updateLastRead(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;
    .registers 5

    .line 211
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/mangas/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lde/telekom/epub/ui/manga/RakuClient;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p1}, Lde/telekom/epub/ui/manga/RakuClient;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "/chapters/"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p2}, Lde/telekom/epub/ui/manga/RakuClient;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "/update-last-read"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    const/16 p2, 0x4e20

    invoke-static {p0, p1, p2}, Lde/telekom/epub/ui/manga/RakuClient;->post(Ljava/lang/String;Ljava/lang/String;I)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object p0

    return-object p0
.end method
