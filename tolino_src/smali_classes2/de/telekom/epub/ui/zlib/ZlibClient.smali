.class final Lde/telekom/epub/ui/zlib/ZlibClient;
.super Ljava/lang/Object;
.source "ZlibClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/zlib/ZlibClient$Resp;,
        Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;,
        Lde/telekom/epub/ui/zlib/ZlibClient$SearchResult;,
        Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;,
        Lde/telekom/epub/ui/zlib/ZlibClient$Progress;
    }
.end annotation


# static fields
.field static final BOOKS_DIR:Ljava/lang/String; = "/storage/sdcard1/Books"

.field private static final DOMAIN_LISTS:[Ljava/lang/String;

.field private static final EAPI_SOURCE:Ljava/lang/String; = "zlibrary.koplugin"

.field private static final MAX_BODY:I = 0x600000

.field private static final MAX_REDIRECTS:I = 0x5

.field private static final SEEDS:[Ljava/lang/String;

.field private static final USER_AGENT:Ljava/lang/String; = "zlibrary.koplugin/1.0 (TolinoLaunchpad; Android 4.4.2)"


# direct methods
.method static constructor <clinit>()V
    .registers 14

    .line 35
    const-string v0, "https://z-lib.fo"

    const-string v1, "https://library-oceania.sk"

    const-string v2, "https://library-latin.sk"

    const-string v3, "https://z-lib.fm"

    const-string v4, "https://library-asia.sk"

    const-string v5, "https://lib-africa.sk"

    const-string v6, "https://z-library.do"

    const-string v7, "https://z-lib.gd"

    const-string v8, "https://1lib.sk"

    const-string v9, "https://z-lib.gl"

    const-string v10, "https://z-library.rs"

    const-string v11, "https://z-lib.do"

    const-string v12, "https://z-lib.gs"

    const-string v13, "https://z-library.sk"

    filled-new-array/range {v0 .. v13}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/zlib/ZlibClient;->SEEDS:[Ljava/lang/String;

    .line 52
    const-string v0, "https://cdn.jsdelivr.net/gh/ZlibraryKO/zlibrary.koplugin@main/assets/domains.json"

    const-string v1, "https://raw.githubusercontent.com/ZlibraryKO/zlibrary.koplugin/main/assets/domains.json"

    const-string v2, "https://fastly.jsdelivr.net/gh/ZlibraryKO/zlibrary.koplugin@main/assets/domains.json"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/zlib/ZlibClient;->DOMAIN_LISTS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 89
    return-void
.end method

.method private static applyTls(Ljava/net/HttpURLConnection;)V
    .registers 7

    .line 117
    instance-of v0, p0, Ljavax/net/ssl/HttpsURLConnection;

    if-nez v0, :cond_5

    return-void

    .line 119
    :cond_5
    :try_start_5
    const-string v0, "de.telekom.epub.ui.news.Tls12SocketFactory"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 120
    const-string v1, "apply"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljavax/net/ssl/HttpsURLConnection;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    check-cast p0, Ljavax/net/ssl/HttpsURLConnection;

    aput-object p0, v1, v5

    .line 121
    const/4 p0, 0x0

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_23
    .catchall {:try_start_5 .. :try_end_23} :catchall_24

    .line 124
    goto :goto_3d

    .line 122
    :catchall_24
    move-exception p0

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "TLS 1.2 helper unavailable: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "TOLINO_ZLIB"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 125
    :goto_3d
    return-void
.end method

.method static download(Landroid/content/Context;Lorg/json/JSONObject;Lde/telekom/epub/ui/zlib/ZlibClient$Progress;)Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;
    .registers 28

    .line 547
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const-string v2, "allowDownload"

    new-instance v3, Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;

    invoke-direct {v3}, Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;-><init>()V

    .line 548
    const-string v4, "id"

    const-string v5, ""

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 549
    const-string v6, "hash"

    invoke-virtual {v0, v6, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 550
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    if-eqz v7, :cond_4b8

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_27

    goto/16 :goto_4b8

    .line 554
    :cond_27
    invoke-static/range {p0 .. p0}, Lde/telekom/epub/ui/zlib/ZlibPrefs;->base(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lde/telekom/epub/ui/zlib/ZlibClient;->trimBase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 555
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_39

    invoke-static/range {p0 .. p0}, Lde/telekom/epub/ui/zlib/ZlibClient;->resolveBase(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    .line 556
    :cond_39
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_44

    .line 557
    const-string v0, "Could not find a working Z-Library server."

    iput-object v0, v3, Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;->error:Ljava/lang/String;

    .line 558
    return-object v3

    .line 560
    :cond_44
    const-string v8, "extension"

    invoke-virtual {v0, v8, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lde/telekom/epub/ui/zlib/ZlibClient;->usableFormat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 561
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    const-string v11, "title"

    if-nez v10, :cond_81

    .line 562
    invoke-static/range {p0 .. p1}, Lde/telekom/epub/ui/zlib/ZlibClient;->fetchBookDetails(Landroid/content/Context;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v10

    .line 563
    if-eqz v10, :cond_81

    .line 564
    invoke-virtual {v10, v8, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lde/telekom/epub/ui/zlib/ZlibClient;->usableFormat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 565
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v12

    if-nez v12, :cond_74

    const-string v9, "format"

    invoke-virtual {v10, v9, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lde/telekom/epub/ui/zlib/ZlibClient;->usableFormat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 566
    :cond_74
    invoke-virtual {v0, v11, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    if-nez v12, :cond_7f

    .line 567
    goto :goto_82

    .line 566
    :cond_7f
    move-object v10, v0

    goto :goto_82

    .line 571
    :cond_81
    move-object v10, v0

    :goto_82
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_8d

    .line 572
    const-string v0, "This book\'s file type is unknown, so it cannot be downloaded."

    iput-object v0, v3, Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;->error:Ljava/lang/String;

    .line 573
    return-object v3

    .line 575
    :cond_8d
    const-string v12, "GET"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, "/eapi/book/"

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 576
    invoke-static {v4}, Lde/telekom/epub/ui/zlib/ZlibClient;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "/"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v6}, Lde/telekom/epub/ui/zlib/ZlibClient;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "/file"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    const/4 v14, 0x0

    .line 577
    invoke-static/range {p0 .. p0}, Lde/telekom/epub/ui/zlib/ZlibClient;->sessionCookie(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v15

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x3a98

    const/16 v20, 0x3a98

    .line 575
    invoke-static/range {v12 .. v20}, Lde/telekom/epub/ui/zlib/ZlibClient;->request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Lde/telekom/epub/ui/zlib/ZlibClient$Resp;

    move-result-object v0

    .line 578
    iget-object v6, v0, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->error:Ljava/lang/String;

    if-eqz v6, :cond_f1

    iget-object v6, v0, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->error:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_f1

    .line 579
    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->error:Ljava/lang/String;

    iput-object v0, v3, Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;->error:Ljava/lang/String;

    .line 580
    return-object v3

    .line 582
    :cond_f1
    nop

    .line 584
    const/4 v6, 0x1

    :try_start_f3
    new-instance v12, Lorg/json/JSONObject;

    iget-object v13, v0, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->body:Ljava/lang/String;

    if-nez v13, :cond_fb

    move-object v0, v5

    goto :goto_fd

    :cond_fb
    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->body:Ljava/lang/String;

    :goto_fd
    invoke-direct {v12, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 585
    const-string v0, "file"

    invoke-virtual {v12, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 586
    if-eqz v0, :cond_139

    .line 587
    const-string v12, "downloadLink"

    invoke-virtual {v0, v12, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12
    :try_end_10e
    .catchall {:try_start_f3 .. :try_end_10e} :catchall_13a

    .line 588
    :try_start_10e
    invoke-virtual {v0, v8, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lde/telekom/epub/ui/zlib/ZlibClient;->usableFormat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 589
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_11d

    move-object v9, v5

    .line 590
    :cond_11d
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_134

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_134

    .line 591
    invoke-virtual {v0, v2, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_134

    .line 592
    const-string v0, "Download limit reached. Please try again later."

    iput-object v0, v3, Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;->error:Ljava/lang/String;
    :try_end_133
    .catchall {:try_start_10e .. :try_end_133} :catchall_136

    .line 593
    return-object v3

    .line 597
    :cond_134
    move-object v5, v12

    goto :goto_139

    .line 596
    :catchall_136
    move-exception v0

    move-object v5, v12

    goto :goto_13b

    .line 597
    :cond_139
    :goto_139
    goto :goto_13b

    .line 596
    :catchall_13a
    move-exception v0

    .line 598
    :goto_13b
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_146

    .line 599
    const-string v0, "No download link in the server response. The daily limit may be used up."

    iput-object v0, v3, Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;->error:Ljava/lang/String;

    .line 600
    return-object v3

    .line 603
    :cond_146
    const-string v0, "Unknown Title"

    invoke-virtual {v10, v11, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 604
    const-string v8, "author"

    const-string v11, "Unknown Author"

    invoke-virtual {v10, v8, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 605
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v10

    if-nez v10, :cond_163

    goto :goto_164

    :cond_163
    move-object v0, v2

    .line 606
    :goto_164
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_16b

    goto :goto_16c

    :cond_16b
    move-object v11, v8

    .line 607
    :goto_16c
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " - "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v8, 0xc8

    invoke-static {v0, v8}, Lde/telekom/epub/ui/zlib/ZlibClient;->safeName(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 608
    new-instance v9, Ljava/io/File;

    const-string v10, "/storage/sdcard1/Books"

    invoke-direct {v9, v10}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 609
    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v10

    if-nez v10, :cond_1ab

    invoke-virtual {v9}, Ljava/io/File;->mkdirs()Z

    move-result v10

    if-nez v10, :cond_1ab

    .line 610
    const-string v0, "Cannot create the Books folder."

    iput-object v0, v3, Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;->error:Ljava/lang/String;

    .line 611
    return-object v3

    .line 613
    :cond_1ab
    invoke-static {v9, v0}, Lde/telekom/epub/ui/zlib/ZlibClient;->uniqueFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v10

    .line 614
    new-instance v11, Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v12, ".part"

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v11, v9, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 615
    invoke-virtual {v11}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1d4

    invoke-virtual {v11}, Ljava/io/File;->delete()Z

    .line 617
    :cond_1d4
    nop

    .line 618
    invoke-static {v7}, Lde/telekom/epub/ui/zlib/ZlibClient;->hostOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 619
    invoke-static {v5}, Lde/telekom/epub/ui/zlib/ZlibClient;->hostOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 620
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v12

    const/4 v13, 0x0

    if-lez v12, :cond_220

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v12

    if-lez v12, :cond_220

    .line 621
    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_21e

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_21e

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 622
    invoke-virtual {v9, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_220

    :cond_21e
    const/4 v12, 0x1

    goto :goto_221

    :cond_220
    const/4 v12, 0x0

    .line 623
    :goto_221
    const-wide/16 v14, 0x0

    if-eqz v1, :cond_228

    invoke-interface {v1, v13, v14, v15}, Lde/telekom/epub/ui/zlib/ZlibClient$Progress;->onProgress(IJ)V

    .line 624
    :cond_228
    const/4 v6, 0x0

    :goto_229
    const/4 v0, 0x5

    if-gt v6, v0, :cond_4b0

    .line 625
    nop

    .line 626
    nop

    .line 628
    const/16 v16, 0x0

    :try_start_230
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, v5}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 629
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v17

    move-object/from16 v14, v17

    check-cast v14, Ljava/net/HttpURLConnection;
    :try_end_23d
    .catchall {:try_start_230 .. :try_end_23d} :catchall_47f

    .line 630
    :try_start_23d
    invoke-static {v14}, Lde/telekom/epub/ui/zlib/ZlibClient;->applyTls(Ljava/net/HttpURLConnection;)V

    .line 631
    invoke-virtual {v14, v13}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 632
    const/16 v15, 0x3a98

    invoke-virtual {v14, v15}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 633
    const/16 v15, 0x7530

    invoke-virtual {v14, v15}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 634
    const-string v15, "User-Agent"

    const-string v13, "zlibrary.koplugin/1.0 (TolinoLaunchpad; Android 4.4.2)"

    invoke-virtual {v14, v15, v13}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 635
    const-string v13, "Accept"

    const-string v15, "*/*"

    invoke-virtual {v14, v13, v15}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 636
    invoke-static {v5}, Lde/telekom/epub/ui/zlib/ZlibClient;->hostOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 637
    if-eqz v12, :cond_28d

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v13

    if-lez v13, :cond_28d

    invoke-virtual {v5, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_284

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 638
    invoke-virtual {v5, v13}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_28d

    .line 639
    :cond_284
    const-string v5, "Cookie"

    invoke-static/range {p0 .. p0}, Lde/telekom/epub/ui/zlib/ZlibClient;->sessionCookie(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v14, v5, v13}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 641
    :cond_28d
    const-string v5, "Referer"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v14, v5, v13}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 642
    invoke-virtual {v14}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v5

    .line 643
    const/16 v13, 0x12d

    if-eq v5, v13, :cond_43b

    const/16 v13, 0x12e

    if-eq v5, v13, :cond_43b

    const/16 v13, 0x12f

    if-eq v5, v13, :cond_43b

    const/16 v13, 0x133

    if-eq v5, v13, :cond_43b

    const/16 v13, 0x134

    if-ne v5, v13, :cond_2c2

    move-object v13, v9

    move-object v5, v10

    const-wide/16 v9, 0x0

    const/4 v15, 0x0

    goto/16 :goto_440

    .line 652
    :cond_2c2
    if-eq v5, v8, :cond_2ee

    const/16 v0, 0xce

    if-eq v5, v0, :cond_2ee

    .line 653
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Download failed (HTTP "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;->error:Ljava/lang/String;
    :try_end_2e3
    .catchall {:try_start_23d .. :try_end_2e3} :catchall_47d

    .line 654
    nop

    .line 743
    nop

    .line 745
    nop

    .line 746
    if-eqz v14, :cond_2ed

    .line 748
    :try_start_2e8
    invoke-virtual {v14}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_2eb
    .catchall {:try_start_2e8 .. :try_end_2eb} :catchall_2ec

    .line 750
    goto :goto_2ed

    .line 749
    :catchall_2ec
    move-exception v0

    .line 654
    :cond_2ed
    :goto_2ed
    return-object v3

    .line 656
    :cond_2ee
    :try_start_2ee
    invoke-virtual {v14}, Ljava/net/HttpURLConnection;->getContentType()Ljava/lang/String;

    move-result-object v0
    :try_end_2f2
    .catchall {:try_start_2ee .. :try_end_2f2} :catchall_47d

    .line 657
    const-string v2, "Download limit reached or the server sent a web page."

    if-eqz v0, :cond_30f

    :try_start_2f6
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v4, "text/html"

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_30f

    .line 658
    iput-object v2, v3, Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;->error:Ljava/lang/String;
    :try_end_304
    .catchall {:try_start_2f6 .. :try_end_304} :catchall_47d

    .line 659
    nop

    .line 743
    nop

    .line 745
    nop

    .line 746
    if-eqz v14, :cond_30e

    .line 748
    :try_start_309
    invoke-virtual {v14}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_30c
    .catchall {:try_start_309 .. :try_end_30c} :catchall_30d

    .line 750
    goto :goto_30e

    .line 749
    :catchall_30d
    move-exception v0

    .line 659
    :cond_30e
    :goto_30e
    return-object v3

    .line 661
    :cond_30f
    :try_start_30f
    invoke-virtual {v14}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v0

    int-to-long v4, v0

    .line 662
    invoke-virtual {v14}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 663
    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v11}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_31d
    .catchall {:try_start_30f .. :try_end_31d} :catchall_47d

    .line 664
    const/16 v7, 0x4000

    :try_start_31f
    new-array v8, v7, [B

    .line 665
    nop

    .line 666
    const-wide/16 v12, 0x0

    const/4 v15, -0x1

    .line 668
    :goto_325
    invoke-virtual {v0, v8}, Ljava/io/InputStream;->read([B)I

    move-result v7

    if-lez v7, :cond_3ac

    .line 669
    const-wide/16 v18, 0x0

    cmp-long v21, v12, v18

    if-nez v21, :cond_359

    const/4 v9, 0x1

    if-lt v7, v9, :cond_359

    const/16 v17, 0x0

    aget-byte v9, v8, v17
    :try_end_338
    .catchall {:try_start_31f .. :try_end_338} :catchall_437

    move-object/from16 v22, v10

    const/16 v10, 0x3c

    if-ne v9, v10, :cond_35b

    .line 672
    :try_start_33e
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_341
    .catchall {:try_start_33e .. :try_end_341} :catchall_342

    .line 674
    goto :goto_343

    .line 673
    :catchall_342
    move-exception v0

    .line 676
    :goto_343
    :try_start_343
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_346
    .catchall {:try_start_343 .. :try_end_346} :catchall_347

    .line 678
    goto :goto_348

    .line 677
    :catchall_347
    move-exception v0

    .line 679
    :goto_348
    nop

    .line 680
    :try_start_349
    invoke-virtual {v11}, Ljava/io/File;->delete()Z

    .line 681
    iput-object v2, v3, Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;->error:Ljava/lang/String;
    :try_end_34e
    .catchall {:try_start_349 .. :try_end_34e} :catchall_47d

    .line 682
    nop

    .line 743
    nop

    .line 745
    nop

    .line 746
    if-eqz v14, :cond_358

    .line 748
    :try_start_353
    invoke-virtual {v14}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_356
    .catchall {:try_start_353 .. :try_end_356} :catchall_357

    .line 750
    goto :goto_358

    .line 749
    :catchall_357
    move-exception v0

    .line 682
    :cond_358
    :goto_358
    return-object v3

    .line 669
    :cond_359
    move-object/from16 v22, v10

    .line 684
    :cond_35b
    const/4 v9, 0x0

    :try_start_35c
    invoke-virtual {v6, v8, v9, v7}, Ljava/io/FileOutputStream;->write([BII)V

    .line 685
    int-to-long v9, v7

    add-long/2addr v12, v9

    .line 686
    if-eqz v1, :cond_3a5

    .line 687
    const-wide/16 v9, 0x0

    cmp-long v7, v4, v9

    if-lez v7, :cond_370

    const-wide/16 v9, 0x64

    mul-long v9, v9, v12

    div-long/2addr v9, v4

    long-to-int v7, v9

    goto :goto_371

    :cond_370
    const/4 v7, -0x1

    .line 688
    :goto_371
    const-wide/16 v9, 0x0

    cmp-long v23, v4, v9

    if-gtz v23, :cond_38f

    .line 689
    const-wide/32 v9, 0x10000

    div-long v23, v12, v9

    int-to-long v9, v15

    cmp-long v7, v23, v9

    if-eqz v7, :cond_38d

    .line 690
    const-wide/32 v9, 0x10000

    div-long v9, v12, v9

    long-to-int v7, v9

    .line 691
    const/4 v9, -0x1

    invoke-interface {v1, v9, v12, v13}, Lde/telekom/epub/ui/zlib/ZlibClient$Progress;->onProgress(IJ)V

    move v15, v7

    goto :goto_3a0

    .line 689
    :cond_38d
    const/4 v9, -0x1

    goto :goto_3a0

    .line 693
    :cond_38f
    const/4 v9, -0x1

    div-int/lit8 v10, v7, 0x4

    if-eq v10, v15, :cond_3a0

    .line 694
    div-int/lit8 v10, v7, 0x4

    .line 695
    const/16 v15, 0x64

    invoke-static {v7, v15}, Ljava/lang/Math;->min(II)I

    move-result v7

    invoke-interface {v1, v7, v12, v13}, Lde/telekom/epub/ui/zlib/ZlibClient$Progress;->onProgress(IJ)V

    move v15, v10

    .line 697
    :cond_3a0
    :goto_3a0
    move-object/from16 v10, v22

    const/16 v7, 0x4000

    goto :goto_325

    .line 686
    :cond_3a5
    const/4 v9, -0x1

    move-object/from16 v10, v22

    const/16 v7, 0x4000

    goto/16 :goto_325

    .line 699
    :cond_3ac
    move-object/from16 v22, v10

    invoke-virtual {v6}, Ljava/io/FileOutputStream;->flush()V

    .line 700
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_3b4
    .catchall {:try_start_35c .. :try_end_3b4} :catchall_437

    .line 702
    :try_start_3b4
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_3bb
    .catchall {:try_start_3b4 .. :try_end_3bb} :catchall_3bc

    .line 704
    goto :goto_3bd

    .line 703
    :catchall_3bc
    move-exception v0

    .line 705
    :goto_3bd
    :try_start_3bd
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_3c0
    .catchall {:try_start_3bd .. :try_end_3c0} :catchall_437

    .line 706
    nop

    .line 707
    const-wide/16 v9, 0x0

    cmp-long v0, v12, v9

    if-gtz v0, :cond_3d9

    .line 708
    :try_start_3c7
    invoke-virtual {v11}, Ljava/io/File;->delete()Z

    .line 709
    const-string v0, "The downloaded file is empty."

    iput-object v0, v3, Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;->error:Ljava/lang/String;
    :try_end_3ce
    .catchall {:try_start_3c7 .. :try_end_3ce} :catchall_47d

    .line 710
    nop

    .line 743
    nop

    .line 745
    nop

    .line 746
    if-eqz v14, :cond_3d8

    .line 748
    :try_start_3d3
    invoke-virtual {v14}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_3d6
    .catchall {:try_start_3d3 .. :try_end_3d6} :catchall_3d7

    .line 750
    goto :goto_3d8

    .line 749
    :catchall_3d7
    move-exception v0

    .line 710
    :cond_3d8
    :goto_3d8
    return-object v3

    .line 712
    :cond_3d9
    move-object/from16 v5, v22

    :try_start_3db
    invoke-virtual {v11, v5}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_419

    .line 714
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 715
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v11}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_3eb
    .catchall {:try_start_3db .. :try_end_3eb} :catchall_47d

    .line 717
    const/16 v6, 0x4000

    :try_start_3ed
    new-array v0, v6, [B

    .line 719
    :goto_3ef
    invoke-virtual {v4, v0}, Ljava/io/FileInputStream;->read([B)I

    move-result v6

    if-lez v6, :cond_3fa

    const/4 v15, 0x0

    invoke-virtual {v2, v0, v15, v6}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_3ef

    .line 720
    :cond_3fa
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->flush()V
    :try_end_3fd
    .catchall {:try_start_3ed .. :try_end_3fd} :catchall_40c

    .line 723
    :try_start_3fd
    invoke-virtual {v4}, Ljava/io/FileInputStream;->close()V
    :try_end_400
    .catchall {:try_start_3fd .. :try_end_400} :catchall_401

    .line 725
    goto :goto_402

    .line 724
    :catchall_401
    move-exception v0

    .line 727
    :goto_402
    :try_start_402
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_405
    .catchall {:try_start_402 .. :try_end_405} :catchall_406

    .line 729
    goto :goto_408

    .line 728
    :catchall_406
    move-exception v0

    .line 730
    nop

    .line 731
    :goto_408
    :try_start_408
    invoke-virtual {v11}, Ljava/io/File;->delete()Z
    :try_end_40b
    .catchall {:try_start_408 .. :try_end_40b} :catchall_47d

    goto :goto_419

    .line 722
    :catchall_40c
    move-exception v0

    move-object v1, v0

    .line 723
    :try_start_40e
    invoke-virtual {v4}, Ljava/io/FileInputStream;->close()V
    :try_end_411
    .catchall {:try_start_40e .. :try_end_411} :catchall_412

    .line 725
    goto :goto_413

    .line 724
    :catchall_412
    move-exception v0

    .line 727
    :goto_413
    :try_start_413
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_416
    .catchall {:try_start_413 .. :try_end_416} :catchall_417

    .line 729
    goto :goto_418

    .line 728
    :catchall_417
    move-exception v0

    .line 730
    :goto_418
    :try_start_418
    throw v1

    .line 733
    :cond_419
    :goto_419
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;->path:Ljava/lang/String;

    .line 734
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;->filename:Ljava/lang/String;

    .line 735
    if-eqz v1, :cond_42c

    const/16 v2, 0x64

    invoke-interface {v1, v2, v12, v13}, Lde/telekom/epub/ui/zlib/ZlibClient$Progress;->onProgress(IJ)V
    :try_end_42c
    .catchall {:try_start_418 .. :try_end_42c} :catchall_47d

    .line 736
    :cond_42c
    nop

    .line 743
    nop

    .line 745
    nop

    .line 746
    if-eqz v14, :cond_436

    .line 748
    :try_start_431
    invoke-virtual {v14}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_434
    .catchall {:try_start_431 .. :try_end_434} :catchall_435

    .line 750
    goto :goto_436

    .line 749
    :catchall_435
    move-exception v0

    .line 736
    :cond_436
    :goto_436
    return-object v3

    .line 737
    :catchall_437
    move-exception v0

    move-object/from16 v16, v6

    goto :goto_482

    .line 643
    :cond_43b
    move-object v13, v9

    move-object v5, v10

    const-wide/16 v9, 0x0

    const/4 v15, 0x0

    .line 644
    :goto_440
    :try_start_440
    const-string v8, "Location"

    invoke-virtual {v14, v8}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 645
    if-eqz v8, :cond_46e

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v18

    if-nez v18, :cond_44f

    goto :goto_46e

    .line 649
    :cond_44f
    new-instance v9, Ljava/net/URL;

    invoke-direct {v9, v0, v8}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v8
    :try_end_458
    .catchall {:try_start_440 .. :try_end_458} :catchall_47d

    .line 743
    nop

    .line 745
    nop

    .line 746
    if-eqz v14, :cond_462

    .line 748
    :try_start_45c
    invoke-virtual {v14}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_45f
    .catchall {:try_start_45c .. :try_end_45f} :catchall_460

    .line 750
    :goto_45f
    goto :goto_462

    .line 749
    :catchall_460
    move-exception v0

    goto :goto_45f

    .line 624
    :cond_462
    :goto_462
    add-int/lit8 v6, v6, 0x1

    move-object v10, v5

    move-object v5, v8

    move-object v9, v13

    const/16 v8, 0xc8

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    goto/16 :goto_229

    .line 646
    :cond_46e
    :goto_46e
    :try_start_46e
    const-string v0, "Redirect without location"

    iput-object v0, v3, Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;->error:Ljava/lang/String;
    :try_end_472
    .catchall {:try_start_46e .. :try_end_472} :catchall_47d

    .line 647
    nop

    .line 743
    nop

    .line 745
    nop

    .line 746
    if-eqz v14, :cond_47c

    .line 748
    :try_start_477
    invoke-virtual {v14}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_47a
    .catchall {:try_start_477 .. :try_end_47a} :catchall_47b

    .line 750
    goto :goto_47c

    .line 749
    :catchall_47b
    move-exception v0

    .line 647
    :cond_47c
    :goto_47c
    return-object v3

    .line 737
    :catchall_47d
    move-exception v0

    goto :goto_482

    :catchall_47f
    move-exception v0

    move-object/from16 v14, v16

    .line 738
    :goto_482
    :try_start_482
    invoke-virtual {v11}, Ljava/io/File;->delete()Z

    .line 739
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibClient;->networkError(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;->error:Ljava/lang/String;
    :try_end_48b
    .catchall {:try_start_482 .. :try_end_48b} :catchall_49d

    .line 740
    nop

    .line 743
    if-eqz v16, :cond_494

    :try_start_48e
    invoke-virtual/range {v16 .. v16}, Ljava/io/FileOutputStream;->close()V
    :try_end_491
    .catchall {:try_start_48e .. :try_end_491} :catchall_492

    goto :goto_494

    .line 744
    :catchall_492
    move-exception v0

    goto :goto_495

    .line 745
    :cond_494
    :goto_494
    nop

    .line 746
    :goto_495
    if-eqz v14, :cond_49c

    .line 748
    :try_start_497
    invoke-virtual {v14}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_49a
    .catchall {:try_start_497 .. :try_end_49a} :catchall_49b

    .line 750
    goto :goto_49c

    .line 749
    :catchall_49b
    move-exception v0

    .line 740
    :cond_49c
    :goto_49c
    return-object v3

    .line 742
    :catchall_49d
    move-exception v0

    move-object v1, v0

    .line 743
    if-eqz v16, :cond_4a7

    :try_start_4a1
    invoke-virtual/range {v16 .. v16}, Ljava/io/FileOutputStream;->close()V
    :try_end_4a4
    .catchall {:try_start_4a1 .. :try_end_4a4} :catchall_4a5

    goto :goto_4a7

    .line 744
    :catchall_4a5
    move-exception v0

    goto :goto_4a8

    .line 745
    :cond_4a7
    :goto_4a7
    nop

    .line 746
    :goto_4a8
    if-eqz v14, :cond_4af

    .line 748
    :try_start_4aa
    invoke-virtual {v14}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_4ad
    .catchall {:try_start_4aa .. :try_end_4ad} :catchall_4ae

    .line 750
    goto :goto_4af

    .line 749
    :catchall_4ae
    move-exception v0

    .line 752
    :cond_4af
    :goto_4af
    throw v1

    .line 754
    :cond_4b0
    const-string v0, "Too many redirects"

    iput-object v0, v3, Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;->error:Ljava/lang/String;

    .line 755
    invoke-virtual {v11}, Ljava/io/File;->delete()Z

    .line 756
    return-object v3

    .line 551
    :cond_4b8
    :goto_4b8
    const-string v0, "Book identifiers are missing."

    iput-object v0, v3, Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;->error:Ljava/lang/String;

    .line 552
    return-object v3
.end method

.method static enc(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 93
    const-string v0, ""

    if-nez p0, :cond_5

    move-object p0, v0

    :cond_5
    :try_start_5
    const-string v1, "UTF-8"

    invoke-static {p0, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_b
    .catchall {:try_start_5 .. :try_end_b} :catchall_c

    return-object p0

    .line 94
    :catchall_c
    move-exception p0

    .line 95
    return-object v0
.end method

.method static fetchBookDetails(Landroid/content/Context;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 16

    .line 484
    const-string v0, "id"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 485
    const-string v2, "hash"

    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 486
    invoke-static {p0}, Lde/telekom/epub/ui/zlib/ZlibPrefs;->base(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lde/telekom/epub/ui/zlib/ZlibClient;->trimBase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 487
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_97

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_97

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_2a

    goto :goto_97

    .line 488
    :cond_2a
    const-string v5, "GET"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "/eapi/book/"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibClient;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "/"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lde/telekom/epub/ui/zlib/ZlibClient;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    .line 489
    invoke-static {p0}, Lde/telekom/epub/ui/zlib/ZlibClient;->sessionCookie(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v12, 0x3a98

    const/16 v13, 0x3a98

    .line 488
    invoke-static/range {v5 .. v13}, Lde/telekom/epub/ui/zlib/ZlibClient;->request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Lde/telekom/epub/ui/zlib/ZlibClient$Resp;

    move-result-object p0

    .line 490
    iget-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->error:Ljava/lang/String;

    if-eqz p1, :cond_82

    iget-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->error:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_82

    return-object v4

    .line 492
    :cond_82
    :try_start_82
    new-instance p1, Lorg/json/JSONObject;

    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->body:Ljava/lang/String;

    if-nez v0, :cond_89

    goto :goto_8b

    :cond_89
    iget-object v1, p0, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->body:Ljava/lang/String;

    :goto_8b
    invoke-direct {p1, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 493
    const-string p0, "book"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_94
    .catchall {:try_start_82 .. :try_end_94} :catchall_95

    return-object p0

    .line 494
    :catchall_95
    move-exception p0

    .line 495
    return-object v4

    .line 487
    :cond_97
    :goto_97
    return-object v4
.end method

.method static healthCheck(Ljava/lang/String;)Z
    .registers 12

    .line 302
    invoke-static {p0}, Lde/telekom/epub/ui/zlib/ZlibClient;->trimBase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 303
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return v1

    .line 304
    :cond_c
    const-string v2, "GET"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/eapi/info/ok"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x1388

    const/16 v10, 0x2328

    invoke-static/range {v2 .. v10}, Lde/telekom/epub/ui/zlib/ZlibClient;->request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Lde/telekom/epub/ui/zlib/ZlibClient$Resp;

    move-result-object p0

    .line 306
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->error:Ljava/lang/String;

    if-eqz v0, :cond_3b

    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->error:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_3b

    return v1

    .line 308
    :cond_3b
    :try_start_3b
    new-instance v0, Lorg/json/JSONObject;

    iget-object v2, p0, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->body:Ljava/lang/String;

    if-nez v2, :cond_44

    const-string p0, ""

    goto :goto_46

    :cond_44
    iget-object p0, p0, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->body:Ljava/lang/String;

    :goto_46
    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 309
    const-string p0, "success"

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_4f
    .catchall {:try_start_3b .. :try_end_4f} :catchall_54

    const/4 v0, 0x1

    if-ne p0, v0, :cond_53

    const/4 v1, 0x1

    :cond_53
    return v1

    .line 310
    :catchall_54
    move-exception p0

    .line 311
    return v1
.end method

.method private static hostOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 761
    const-string v0, ""

    :try_start_2
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object p0

    .line 762
    if-nez p0, :cond_e

    goto :goto_12

    :cond_e
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0
    :try_end_12
    .catchall {:try_start_2 .. :try_end_12} :catchall_13

    :goto_12
    return-object v0

    .line 763
    :catchall_13
    move-exception p0

    .line 764
    return-object v0
.end method

.method private static jsonError(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 269
    const-string v0, "error"

    const-string v1, ""

    :try_start_4
    new-instance v2, Lorg/json/JSONObject;

    if-nez p0, :cond_9

    move-object p0, v1

    :cond_9
    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 270
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0
    :try_end_10
    .catchall {:try_start_4 .. :try_end_10} :catchall_6c

    const-string v3, "message"

    if-eqz p0, :cond_34

    .line 271
    :try_start_14
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 272
    instance-of v4, p0, Lorg/json/JSONObject;

    if-eqz v4, :cond_29

    .line 273
    check-cast p0, Lorg/json/JSONObject;

    invoke-virtual {p0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 274
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_29

    return-object p0

    .line 276
    :cond_29
    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 277
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_34

    return-object p0

    .line 279
    :cond_34
    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 280
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_3f

    return-object p0

    .line 281
    :cond_3f
    const-string p0, "errors"

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 282
    if-eqz p0, :cond_6b

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-lez v0, :cond_6b

    .line 283
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object p0

    .line 284
    instance-of v0, p0, Lorg/json/JSONObject;

    if-eqz v0, :cond_63

    .line 285
    check-cast p0, Lorg/json/JSONObject;

    invoke-virtual {p0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 286
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_6a

    return-object p0

    .line 287
    :cond_63
    if-eqz p0, :cond_6a

    .line 288
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0
    :try_end_69
    .catchall {:try_start_14 .. :try_end_69} :catchall_6c

    return-object p0

    .line 287
    :cond_6a
    nop

    .line 292
    :cond_6b
    goto :goto_6d

    .line 291
    :catchall_6c
    move-exception p0

    .line 293
    :goto_6d
    return-object v1
.end method

.method static login(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;
    .registers 16

    .line 354
    new-instance v0, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;

    invoke-direct {v0}, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;-><init>()V

    .line 355
    iput-object p1, v0, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->email:Ljava/lang/String;

    .line 356
    invoke-static {p0}, Lde/telekom/epub/ui/zlib/ZlibClient;->resolveBase(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 357
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_16

    .line 358
    const-string p0, "Could not find a working Z-Library server. Check Wi-Fi and try again."

    iput-object p0, v0, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->error:Ljava/lang/String;

    .line 359
    return-object v0

    .line 361
    :cond_16
    iput-object p0, v0, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->base:Ljava/lang/String;

    .line 362
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isModal=true&email="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 363
    invoke-static {p1}, Lde/telekom/epub/ui/zlib/ZlibClient;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v10, "&password="

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 364
    invoke-static {p2}, Lde/telekom/epub/ui/zlib/ZlibClient;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "&site_mode=books&action=login&gg_json_mode=1&redirectUrl="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v11, "/"

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 368
    invoke-static {v2}, Lde/telekom/epub/ui/zlib/ZlibClient;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 369
    const-string v1, "POST"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "/rpc.php"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x0

    const/16 v8, 0x2710

    const/16 v9, 0x3a98

    move-object v6, p0

    invoke-static/range {v1 .. v9}, Lde/telekom/epub/ui/zlib/ZlibClient;->request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Lde/telekom/epub/ui/zlib/ZlibClient$Resp;

    move-result-object v1

    .line 371
    iget-object v2, v1, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->body:Ljava/lang/String;

    invoke-static {v2}, Lde/telekom/epub/ui/zlib/ZlibClient;->parseLogin(Ljava/lang/String;)Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;

    move-result-object v2

    .line 372
    if-eqz v2, :cond_c2

    iget-object v3, v2, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->userId:Ljava/lang/String;

    if-eqz v3, :cond_c2

    iget-object v3, v2, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->userId:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_c2

    iget-object v3, v2, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->userKey:Ljava/lang/String;

    if-eqz v3, :cond_c2

    iget-object v3, v2, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->userKey:Ljava/lang/String;

    .line 373
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_c2

    .line 374
    iget-object p2, v1, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->origin:Ljava/lang/String;

    if-eqz p2, :cond_bd

    iget-object p2, v1, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->origin:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_bd

    iget-object p0, v1, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->origin:Ljava/lang/String;

    :cond_bd
    iput-object p0, v2, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->base:Ljava/lang/String;

    .line 375
    iput-object p1, v2, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->email:Ljava/lang/String;

    .line 376
    return-object v2

    .line 378
    :cond_c2
    if-eqz v2, :cond_cb

    iget-object v3, v2, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->error:Ljava/lang/String;

    if-eqz v3, :cond_cb

    iget-object v2, v2, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->error:Ljava/lang/String;

    goto :goto_cd

    :cond_cb
    const-string v2, ""

    .line 379
    :goto_cd
    const-string v3, "Too many logins"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_d8

    .line 380
    iput-object v2, v0, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->error:Ljava/lang/String;

    .line 381
    return-object v0

    .line 383
    :cond_d8
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_e6

    iget-object v3, v1, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->error:Ljava/lang/String;

    if-eqz v3, :cond_e6

    iget-object v2, v1, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->error:Ljava/lang/String;

    move-object v12, v2

    goto :goto_e7

    .line 386
    :cond_e6
    move-object v12, v2

    :goto_e7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "email="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Lde/telekom/epub/ui/zlib/ZlibClient;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p2}, Lde/telekom/epub/ui/zlib/ZlibClient;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 387
    const-string v1, "POST"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, "/eapi/user/login"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x0

    const/16 v8, 0x2710

    const/16 v9, 0x3a98

    move-object v6, p0

    invoke-static/range {v1 .. v9}, Lde/telekom/epub/ui/zlib/ZlibClient;->request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Lde/telekom/epub/ui/zlib/ZlibClient$Resp;

    move-result-object p2

    .line 389
    iget-object v1, p2, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->body:Ljava/lang/String;

    invoke-static {v1}, Lde/telekom/epub/ui/zlib/ZlibClient;->parseLogin(Ljava/lang/String;)Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;

    move-result-object v1

    .line 390
    if-eqz v1, :cond_16e

    iget-object v2, v1, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->userId:Ljava/lang/String;

    if-eqz v2, :cond_16e

    iget-object v2, v1, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->userId:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_16e

    iget-object v2, v1, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->userKey:Ljava/lang/String;

    if-eqz v2, :cond_16e

    iget-object v2, v1, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->userKey:Ljava/lang/String;

    .line 391
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_16e

    .line 392
    iget-object v0, p2, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->origin:Ljava/lang/String;

    if-eqz v0, :cond_169

    iget-object v0, p2, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->origin:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_169

    iget-object p0, p2, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->origin:Ljava/lang/String;

    :cond_169
    iput-object p0, v1, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->base:Ljava/lang/String;

    .line 393
    iput-object p1, v1, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->email:Ljava/lang/String;

    .line 394
    return-object v1

    .line 396
    :cond_16e
    if-eqz v1, :cond_181

    iget-object p0, v1, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->error:Ljava/lang/String;

    if-eqz p0, :cond_181

    iget-object p0, v1, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->error:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_181

    .line 397
    iget-object p0, v1, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->error:Ljava/lang/String;

    iput-object p0, v0, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->error:Ljava/lang/String;

    goto :goto_18e

    .line 398
    :cond_181
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_18a

    .line 399
    iput-object v12, v0, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->error:Ljava/lang/String;

    goto :goto_18e

    .line 401
    :cond_18a
    const-string p0, "Login failed. Check your email and password."

    iput-object p0, v0, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->error:Ljava/lang/String;

    .line 403
    :goto_18e
    return-object v0
.end method

.method private static networkError(Ljava/lang/Throwable;)Ljava/lang/String;
    .registers 3

    .line 128
    instance-of v0, p0, Ljava/net/UnknownHostException;

    if-eqz v0, :cond_7

    .line 129
    const-string p0, "Could not find the server address."

    return-object p0

    .line 131
    :cond_7
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 132
    if-nez v0, :cond_11

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    .line 133
    :cond_11
    const-string p0, "timeout"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_36

    const-string p0, "timed out"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_22

    goto :goto_36

    .line 136
    :cond_22
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Network request failed: "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 134
    :cond_36
    :goto_36
    const-string p0, "Request timed out. Check the connection and try again."

    return-object p0
.end method

.method private static originOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 108
    const-string v0, ""

    :try_start_2
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 109
    invoke-virtual {v1}, Ljava/net/URL;->getPort()I

    move-result p0

    if-lez p0, :cond_25

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ":"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v1}, Ljava/net/URL;->getPort()I

    move-result v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_26

    :cond_25
    move-object p0, v0

    .line 110
    :goto_26
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "://"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_49
    .catchall {:try_start_2 .. :try_end_49} :catchall_4a

    return-object p0

    .line 111
    :catchall_4a
    move-exception p0

    .line 112
    return-object v0
.end method

.method private static parseLogin(Ljava/lang/String;)Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;
    .registers 6

    .line 408
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;
    :try_end_2
    .catchall {:try_start_0 .. :try_end_2} :catchall_81

    const-string v1, ""

    if-nez p0, :cond_8

    move-object v2, v1

    goto :goto_9

    :cond_8
    move-object v2, p0

    :goto_9
    :try_start_9
    invoke-direct {v0, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 409
    const-string v2, "response"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 410
    if-nez v2, :cond_1a

    const-string v2, "user"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 411
    :cond_1a
    if-nez v2, :cond_28

    .line 412
    new-instance v0, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;

    invoke-direct {v0}, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;-><init>()V

    .line 413
    invoke-static {p0}, Lde/telekom/epub/ui/zlib/ZlibClient;->jsonError(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->error:Ljava/lang/String;

    .line 414
    return-object v0

    .line 416
    :cond_28
    const-string v0, "user_id"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 417
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_3a

    const-string v0, "id"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 418
    :cond_3a
    const-string v3, "user_key"

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 419
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_4c

    const-string v3, "remix_userkey"

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 420
    :cond_4c
    new-instance v4, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;

    invoke-direct {v4}, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;-><init>()V

    .line 421
    iput-object v0, v4, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->userId:Ljava/lang/String;

    .line 422
    iput-object v3, v4, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->userKey:Ljava/lang/String;

    .line 423
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_61

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_80

    .line 424
    :cond_61
    const-string v0, "message"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 425
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_6e

    goto :goto_72

    :cond_6e
    invoke-static {p0}, Lde/telekom/epub/ui/zlib/ZlibClient;->jsonError(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_72
    iput-object v0, v4, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->error:Ljava/lang/String;

    .line 426
    iget-object v0, v4, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->error:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_80

    .line 427
    const-string v0, "Incorrect email or password."

    iput-object v0, v4, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->error:Ljava/lang/String;
    :try_end_80
    .catchall {:try_start_9 .. :try_end_80} :catchall_81

    .line 430
    :cond_80
    return-object v4

    .line 431
    :catchall_81
    move-exception v0

    .line 432
    new-instance v0, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;

    invoke-direct {v0}, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;-><init>()V

    .line 433
    invoke-static {p0}, Lde/telekom/epub/ui/zlib/ZlibClient;->jsonError(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->error:Ljava/lang/String;

    .line 434
    iget-object p0, v0, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->error:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_99

    const-string p0, "Unexpected server response."

    iput-object p0, v0, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->error:Ljava/lang/String;

    .line 435
    :cond_99
    return-object v0
.end method

.method private static readStream(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 249
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 250
    :cond_5
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 251
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 254
    :cond_e
    :try_start_e
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_20

    .line 255
    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 256
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v2
    :try_end_1c
    .catchall {:try_start_e .. :try_end_1c} :catchall_32

    const/high16 v3, 0x600000

    if-le v2, v3, :cond_e

    .line 260
    :cond_20
    :try_start_20
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_23
    .catchall {:try_start_20 .. :try_end_23} :catchall_24

    .line 262
    goto :goto_26

    .line 261
    :catchall_24
    move-exception p0

    .line 263
    nop

    .line 264
    :goto_26
    new-instance p0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object p0

    .line 259
    :catchall_32
    move-exception v0

    .line 260
    :try_start_33
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_36
    .catchall {:try_start_33 .. :try_end_36} :catchall_37

    .line 262
    goto :goto_38

    .line 261
    :catchall_37
    move-exception p0

    .line 263
    :goto_38
    goto :goto_3a

    :goto_39
    throw v0

    :goto_3a
    goto :goto_39
.end method

.method static request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Lde/telekom/epub/ui/zlib/ZlibClient$Resp;
    .registers 26

    .line 146
    move-object/from16 v1, p3

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    const-string v4, "https"

    const-string v5, "POST"

    const-string v6, ""

    new-instance v7, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;

    invoke-direct {v7}, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;-><init>()V

    .line 147
    nop

    .line 148
    nop

    .line 149
    nop

    .line 150
    const/4 v8, 0x0

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    const/4 v12, 0x0

    :goto_1c
    const/4 v0, 0x5

    if-gt v12, v0, :cond_1cb

    .line 151
    nop

    .line 153
    :try_start_20
    new-instance v14, Ljava/net/URL;

    invoke-direct {v14, v10}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 154
    invoke-virtual {v14}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Ljava/net/HttpURLConnection;
    :try_end_2c
    .catchall {:try_start_20 .. :try_end_2c} :catchall_1ae

    .line 155
    :try_start_2c
    invoke-static {v15}, Lde/telekom/epub/ui/zlib/ZlibClient;->applyTls(Ljava/net/HttpURLConnection;)V

    .line 156
    invoke-virtual {v15, v8}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 157
    move/from16 v13, p7

    invoke-virtual {v15, v13}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 158
    move/from16 v8, p8

    invoke-virtual {v15, v8}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 159
    const/4 v8, 0x0

    invoke-virtual {v15, v8}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 160
    invoke-virtual {v15, v9}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 161
    const-string v0, "User-Agent"

    const-string v8, "zlibrary.koplugin/1.0 (TolinoLaunchpad; Android 4.4.2)"

    invoke-virtual {v15, v0, v8}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 162
    invoke-virtual {v14}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_52

    move-object v0, v6

    goto :goto_56

    :cond_52
    invoke-virtual {v14}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 163
    :goto_56
    const-string v8, "/eapi/"

    invoke-virtual {v0, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_65

    .line 164
    const-string v0, "source"

    const-string v8, "zlibrary.koplugin"

    invoke-virtual {v15, v0, v8}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 166
    :cond_65
    if-eqz v1, :cond_72

    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_72

    .line 167
    const-string v0, "Cookie"

    invoke-virtual {v15, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    :cond_72
    if-eqz v2, :cond_7f

    invoke-virtual/range {p4 .. p4}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_7f

    .line 170
    const-string v0, "Referer"

    invoke-virtual {v15, v0, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 172
    :cond_7f
    if-eqz v3, :cond_8c

    invoke-virtual/range {p5 .. p5}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_8c

    .line 173
    const-string v0, "Origin"

    invoke-virtual {v15, v0, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 175
    :cond_8c
    invoke-virtual {v5, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_90
    .catchall {:try_start_2c .. :try_end_90} :catchall_1ab

    const-string v8, "Accept"

    if-eqz v0, :cond_d7

    .line 176
    :try_start_94
    const-string v0, "Content-Type"

    .line 177
    if-eqz p6, :cond_9b

    move-object/from16 v1, p6

    goto :goto_9f

    .line 178
    :cond_9b
    const-string v16, "application/x-www-form-urlencoded; charset=UTF-8"

    move-object/from16 v1, v16

    .line 176
    :goto_9f
    invoke-virtual {v15, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 179
    const-string v0, "application/json, text/javascript, */*; q=0.01"

    invoke-virtual {v15, v8, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 181
    const-string v0, "X-Requested-With"

    const-string v1, "XMLHttpRequest"

    invoke-virtual {v15, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    if-eqz v11, :cond_dc

    .line 183
    const-string v0, "UTF-8"

    invoke-virtual {v11, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    .line 184
    const/4 v1, 0x1

    invoke-virtual {v15, v1}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 185
    array-length v1, v0

    invoke-virtual {v15, v1}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 186
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1
    :try_end_c2
    .catchall {:try_start_94 .. :try_end_c2} :catchall_1ab

    .line 188
    :try_start_c2
    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write([B)V

    .line 189
    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V
    :try_end_c8
    .catchall {:try_start_c2 .. :try_end_c8} :catchall_cf

    .line 192
    :try_start_c8
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_cb
    .catchall {:try_start_c8 .. :try_end_cb} :catchall_cc

    .line 194
    goto :goto_ce

    .line 193
    :catchall_cc
    move-exception v0

    .line 195
    nop

    .line 196
    :goto_ce
    goto :goto_dc

    .line 191
    :catchall_cf
    move-exception v0

    move-object v2, v0

    .line 192
    :try_start_d1
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_d4
    .catchall {:try_start_d1 .. :try_end_d4} :catchall_d5

    .line 194
    goto :goto_d6

    .line 193
    :catchall_d5
    move-exception v0

    .line 195
    :goto_d6
    :try_start_d6
    throw v2

    .line 198
    :cond_d7
    const-string v0, "application/json, */*"

    invoke-virtual {v15, v8, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 200
    :cond_dc
    :goto_dc
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    .line 201
    iput v0, v7, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->code:I

    .line 202
    const/16 v1, 0x12d

    const/16 v8, 0x133

    if-eq v0, v1, :cond_146

    const/16 v1, 0x12e

    if-eq v0, v1, :cond_146

    const/16 v1, 0x12f

    if-eq v0, v1, :cond_146

    if-eq v0, v8, :cond_146

    const/16 v1, 0x134

    if-ne v0, v1, :cond_f7

    goto :goto_146

    .line 222
    :cond_f7
    const/16 v1, 0x190

    if-lt v0, v1, :cond_100

    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v1

    goto :goto_104

    :cond_100
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    .line 223
    :goto_104
    invoke-static {v1}, Lde/telekom/epub/ui/zlib/ZlibClient;->readStream(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v7, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->body:Ljava/lang/String;

    .line 224
    invoke-static {v10}, Lde/telekom/epub/ui/zlib/ZlibClient;->originOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v7, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->origin:Ljava/lang/String;

    .line 225
    const/16 v1, 0xc8

    if-lt v0, v1, :cond_118

    const/16 v1, 0x12c

    if-lt v0, v1, :cond_13d

    .line 226
    :cond_118
    iget-object v1, v7, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->body:Ljava/lang/String;

    invoke-static {v1}, Lde/telekom/epub/ui/zlib/ZlibClient;->jsonError(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 227
    if-eqz v1, :cond_127

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_127

    .line 228
    :goto_126
    goto :goto_13b

    :cond_127
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HTTP error "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_126

    :goto_13b
    iput-object v1, v7, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->error:Ljava/lang/String;
    :try_end_13d
    .catchall {:try_start_d6 .. :try_end_13d} :catchall_1ab

    .line 230
    :cond_13d
    nop

    .line 236
    if-eqz v15, :cond_145

    .line 238
    :try_start_140
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_143
    .catchall {:try_start_140 .. :try_end_143} :catchall_144

    .line 240
    goto :goto_145

    .line 239
    :catchall_144
    move-exception v0

    .line 230
    :cond_145
    :goto_145
    return-object v7

    .line 203
    :cond_146
    :goto_146
    :try_start_146
    const-string v1, "Location"

    invoke-virtual {v15, v1}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 204
    if-eqz v1, :cond_19e

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v10

    if-nez v10, :cond_155

    goto :goto_19e

    .line 208
    :cond_155
    new-instance v10, Ljava/net/URL;

    invoke-direct {v10, v14, v1}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    .line 210
    invoke-virtual {v14}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_17b

    .line 211
    invoke-virtual {v10}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_17b

    .line 212
    const-string v0, "Server redirected to an unsafe address"

    iput-object v0, v7, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->error:Ljava/lang/String;
    :try_end_172
    .catchall {:try_start_146 .. :try_end_172} :catchall_1ab

    .line 213
    nop

    .line 236
    if-eqz v15, :cond_17a

    .line 238
    :try_start_175
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_178
    .catchall {:try_start_175 .. :try_end_178} :catchall_179

    .line 240
    goto :goto_17a

    .line 239
    :catchall_179
    move-exception v0

    .line 213
    :cond_17a
    :goto_17a
    return-object v7

    .line 215
    :cond_17b
    :try_start_17b
    invoke-virtual {v10}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v10

    .line 216
    if-eq v0, v8, :cond_18f

    const/16 v1, 0x134

    if-eq v0, v1, :cond_18f

    invoke-virtual {v5, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18f

    .line 217
    const-string v0, "GET"
    :try_end_18d
    .catchall {:try_start_17b .. :try_end_18d} :catchall_1ab

    .line 218
    move-object v9, v0

    const/4 v11, 0x0

    .line 236
    :cond_18f
    if-eqz v15, :cond_197

    .line 238
    :try_start_191
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_194
    .catchall {:try_start_191 .. :try_end_194} :catchall_195

    .line 240
    :goto_194
    goto :goto_197

    .line 239
    :catchall_195
    move-exception v0

    goto :goto_194

    .line 150
    :cond_197
    :goto_197
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v1, p3

    const/4 v8, 0x0

    goto/16 :goto_1c

    .line 205
    :cond_19e
    :goto_19e
    :try_start_19e
    const-string v0, "Redirect without location"

    iput-object v0, v7, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->error:Ljava/lang/String;
    :try_end_1a2
    .catchall {:try_start_19e .. :try_end_1a2} :catchall_1ab

    .line 206
    nop

    .line 236
    if-eqz v15, :cond_1aa

    .line 238
    :try_start_1a5
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1a8
    .catchall {:try_start_1a5 .. :try_end_1a8} :catchall_1a9

    .line 240
    goto :goto_1aa

    .line 239
    :catchall_1a9
    move-exception v0

    .line 206
    :cond_1aa
    :goto_1aa
    return-object v7

    .line 231
    :catchall_1ab
    move-exception v0

    move-object v13, v15

    goto :goto_1b0

    :catchall_1ae
    move-exception v0

    const/4 v13, 0x0

    .line 232
    :goto_1b0
    :try_start_1b0
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibClient;->networkError(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v7, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->error:Ljava/lang/String;

    .line 233
    iput-object v6, v7, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->body:Ljava/lang/String;
    :try_end_1b8
    .catchall {:try_start_1b0 .. :try_end_1b8} :catchall_1c1

    .line 234
    nop

    .line 236
    if-eqz v13, :cond_1c0

    .line 238
    :try_start_1bb
    invoke-virtual {v13}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1be
    .catchall {:try_start_1bb .. :try_end_1be} :catchall_1bf

    .line 240
    goto :goto_1c0

    .line 239
    :catchall_1bf
    move-exception v0

    .line 234
    :cond_1c0
    :goto_1c0
    return-object v7

    .line 236
    :catchall_1c1
    move-exception v0

    move-object v1, v0

    if-eqz v13, :cond_1ca

    .line 238
    :try_start_1c5
    invoke-virtual {v13}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1c8
    .catchall {:try_start_1c5 .. :try_end_1c8} :catchall_1c9

    .line 240
    goto :goto_1ca

    .line 239
    :catchall_1c9
    move-exception v0

    .line 242
    :cond_1ca
    :goto_1ca
    throw v1

    .line 244
    :cond_1cb
    const-string v0, "Too many redirects"

    iput-object v0, v7, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->error:Ljava/lang/String;

    .line 245
    return-object v7
.end method

.method static resolveBase(Landroid/content/Context;)Ljava/lang/String;
    .registers 16

    .line 317
    invoke-static {p0}, Lde/telekom/epub/ui/zlib/ZlibPrefs;->base(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibClient;->trimBase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 318
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_15

    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibClient;->healthCheck(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_15

    return-object v0

    .line 319
    :cond_15
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_17
    sget-object v3, Lde/telekom/epub/ui/zlib/ZlibClient;->SEEDS:[Ljava/lang/String;

    array-length v4, v3

    if-ge v2, v4, :cond_32

    .line 320
    aget-object v3, v3, v2

    .line 321
    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_25

    goto :goto_2f

    .line 322
    :cond_25
    invoke-static {v3}, Lde/telekom/epub/ui/zlib/ZlibClient;->healthCheck(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2f

    .line 323
    invoke-static {p0, v3}, Lde/telekom/epub/ui/zlib/ZlibPrefs;->setBase(Landroid/content/Context;Ljava/lang/String;)V

    .line 324
    return-object v3

    .line 319
    :cond_2f
    :goto_2f
    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    .line 328
    :cond_32
    const/4 v2, 0x0

    :goto_33
    sget-object v3, Lde/telekom/epub/ui/zlib/ZlibClient;->DOMAIN_LISTS:[Ljava/lang/String;

    array-length v4, v3

    const-string v5, ""

    if-ge v2, v4, :cond_b7

    .line 329
    const-string v6, "GET"

    aget-object v7, v3, v2

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v13, 0x1388

    const/16 v14, 0x2328

    invoke-static/range {v6 .. v14}, Lde/telekom/epub/ui/zlib/ZlibClient;->request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Lde/telekom/epub/ui/zlib/ZlibClient$Resp;

    move-result-object v3

    .line 331
    iget-object v4, v3, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->error:Ljava/lang/String;

    if-eqz v4, :cond_58

    iget-object v4, v3, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->error:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_58

    goto :goto_b3

    .line 333
    :cond_58
    :try_start_58
    new-instance v4, Lorg/json/JSONObject;

    iget-object v6, v3, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->body:Ljava/lang/String;

    if-nez v6, :cond_60

    move-object v3, v5

    goto :goto_62

    :cond_60
    iget-object v3, v3, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->body:Ljava/lang/String;

    :goto_62
    invoke-direct {v4, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 334
    const-string v3, "domains"

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 335
    if-nez v3, :cond_6e

    goto :goto_b3

    .line 336
    :cond_6e
    const/4 v4, 0x0

    :goto_6f
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v4, v6, :cond_b1

    .line 337
    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 338
    if-nez v6, :cond_7d

    move-object v6, v5

    goto :goto_83

    :cond_7d
    const-string v7, "domain"

    invoke-virtual {v6, v7, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 339
    :goto_83
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_8a

    goto :goto_ae

    .line 340
    :cond_8a
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "https://"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 341
    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_a4

    goto :goto_ae

    .line 342
    :cond_a4
    invoke-static {v6}, Lde/telekom/epub/ui/zlib/ZlibClient;->healthCheck(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_ae

    .line 343
    invoke-static {p0, v6}, Lde/telekom/epub/ui/zlib/ZlibPrefs;->setBase(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_ad
    .catchall {:try_start_58 .. :try_end_ad} :catchall_b2

    .line 344
    return-object v6

    .line 336
    :cond_ae
    :goto_ae
    add-int/lit8 v4, v4, 0x1

    goto :goto_6f

    .line 348
    :cond_b1
    goto :goto_b3

    .line 347
    :catchall_b2
    move-exception v3

    .line 328
    :goto_b3
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_33

    .line 350
    :cond_b7
    return-object v5
.end method

.method private static safeName(Ljava/lang/String;I)Ljava/lang/String;
    .registers 7

    .line 512
    if-nez p0, :cond_4

    const-string p0, ""

    .line 513
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 514
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_2e

    .line 515
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 516
    const/16 v4, 0x20

    if-ge v3, v4, :cond_1a

    goto :goto_2b

    .line 517
    :cond_1a
    const-string v4, "\\/:*?\"<>|"

    invoke-virtual {v4, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-ltz v4, :cond_28

    const/16 v3, 0x5f

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2b

    .line 518
    :cond_28
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 514
    :goto_2b
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 520
    :cond_2e
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 521
    :goto_36
    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_71

    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_48

    goto :goto_71

    .line 524
    :cond_48
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_50

    const-string p0, "Unknown Book"

    .line 526
    :cond_50
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 527
    :goto_58
    if-le v0, v2, :cond_68

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    array-length v3, v3

    if-le v3, p1, :cond_68

    .line 528
    add-int/lit8 v0, v0, -0x1

    goto :goto_58

    .line 530
    :cond_68
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 522
    :cond_71
    :goto_71
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v2

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_36
.end method

.method static search(Landroid/content/Context;Ljava/lang/String;I)Lde/telekom/epub/ui/zlib/ZlibClient$SearchResult;
    .registers 14

    .line 440
    new-instance v0, Lde/telekom/epub/ui/zlib/ZlibClient$SearchResult;

    invoke-direct {v0}, Lde/telekom/epub/ui/zlib/ZlibClient$SearchResult;-><init>()V

    .line 441
    invoke-static {p0}, Lde/telekom/epub/ui/zlib/ZlibPrefs;->base(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/ui/zlib/ZlibClient;->trimBase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 442
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_17

    invoke-static {p0}, Lde/telekom/epub/ui/zlib/ZlibClient;->resolveBase(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 443
    :cond_17
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_22

    .line 444
    const-string p0, "Could not find a working Z-Library server."

    iput-object p0, v0, Lde/telekom/epub/ui/zlib/ZlibClient$SearchResult;->error:Ljava/lang/String;

    .line 445
    return-object v0

    .line 447
    :cond_22
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "message="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {p1}, Lde/telekom/epub/ui/zlib/ZlibClient;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "&page="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "&limit=30"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 448
    const-string v2, "POST"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "/eapi/book/search"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 449
    invoke-static {p0}, Lde/telekom/epub/ui/zlib/ZlibClient;->sessionCookie(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "/"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v8, 0x0

    const/16 v9, 0x3a98

    const/16 v10, 0x4e20

    .line 448
    move-object v7, v1

    invoke-static/range {v2 .. v10}, Lde/telekom/epub/ui/zlib/ZlibClient;->request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Lde/telekom/epub/ui/zlib/ZlibClient$Resp;

    move-result-object p1

    .line 450
    iget-object p2, p1, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->origin:Ljava/lang/String;

    if-eqz p2, :cond_a2

    iget-object p2, p1, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->origin:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_a2

    iget-object p2, p1, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->origin:Ljava/lang/String;

    .line 451
    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_a2

    iget-object p2, p1, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->origin:Ljava/lang/String;

    const-string v1, "://"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_a2

    .line 452
    iget-object p2, p1, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->origin:Ljava/lang/String;

    invoke-static {p0, p2}, Lde/telekom/epub/ui/zlib/ZlibPrefs;->setBase(Landroid/content/Context;Ljava/lang/String;)V

    .line 454
    :cond_a2
    iget p0, p1, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->code:I

    const/16 p2, 0x1ad

    if-ne p0, p2, :cond_ad

    .line 455
    const-string p0, "Z-Library is limiting searches right now. Please try again later."

    iput-object p0, v0, Lde/telekom/epub/ui/zlib/ZlibClient$SearchResult;->error:Ljava/lang/String;

    .line 456
    return-object v0

    .line 458
    :cond_ad
    iget-object p0, p1, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->error:Ljava/lang/String;

    if-eqz p0, :cond_d1

    iget-object p0, p1, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->error:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_d1

    .line 459
    iget-object p0, p1, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->body:Ljava/lang/String;

    if-eqz p0, :cond_cc

    iget-object p0, p1, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->body:Ljava/lang/String;

    const-string p2, "Access denied"

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_cc

    .line 460
    const-string p0, "Z-Library refused the search. Sign out and sign in again."

    iput-object p0, v0, Lde/telekom/epub/ui/zlib/ZlibClient$SearchResult;->error:Ljava/lang/String;

    goto :goto_d0

    .line 462
    :cond_cc
    iget-object p0, p1, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->error:Ljava/lang/String;

    iput-object p0, v0, Lde/telekom/epub/ui/zlib/ZlibClient$SearchResult;->error:Ljava/lang/String;

    .line 464
    :goto_d0
    return-object v0

    .line 467
    :cond_d1
    :try_start_d1
    new-instance p0, Lorg/json/JSONObject;

    iget-object p2, p1, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->body:Ljava/lang/String;

    if-nez p2, :cond_da

    const-string p2, ""

    goto :goto_dc

    :cond_da
    iget-object p2, p1, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->body:Ljava/lang/String;

    :goto_dc
    invoke-direct {p0, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 468
    const-string p2, "books"

    invoke-virtual {p0, p2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 469
    if-nez p0, :cond_f9

    .line 470
    iget-object p0, p1, Lde/telekom/epub/ui/zlib/ZlibClient$Resp;->body:Ljava/lang/String;

    invoke-static {p0}, Lde/telekom/epub/ui/zlib/ZlibClient;->jsonError(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 471
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_f4

    goto :goto_f6

    :cond_f4
    const-string p0, "No results returned."

    :goto_f6
    iput-object p0, v0, Lde/telekom/epub/ui/zlib/ZlibClient$SearchResult;->error:Ljava/lang/String;

    .line 472
    return-object v0

    .line 474
    :cond_f9
    iput-object p0, v0, Lde/telekom/epub/ui/zlib/ZlibClient$SearchResult;->books:Lorg/json/JSONArray;
    :try_end_fb
    .catchall {:try_start_d1 .. :try_end_fb} :catchall_fc

    .line 475
    return-object v0

    .line 476
    :catchall_fc
    move-exception p0

    .line 477
    const-string p0, "Could not read search results."

    iput-object p0, v0, Lde/telekom/epub/ui/zlib/ZlibClient$SearchResult;->error:Ljava/lang/String;

    .line 478
    return-object v0
.end method

.method private static sessionCookie(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 297
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "remix_userid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lde/telekom/epub/ui/zlib/ZlibPrefs;->userId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "; remix_userkey="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 298
    invoke-static {p0}, Lde/telekom/epub/ui/zlib/ZlibPrefs;->userKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 297
    return-object p0
.end method

.method private static trimBase(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 100
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 101
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 102
    :goto_9
    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_9

    .line 103
    :cond_1d
    return-object p0
.end method

.method private static uniqueFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .registers 8

    .line 534
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 535
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_c

    return-object v0

    .line 536
    :cond_c
    const/16 v0, 0x2e

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 537
    if-lez v0, :cond_1a

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_1b

    :cond_1a
    move-object v1, p1

    .line 538
    :goto_1b
    if-lez v0, :cond_22

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_24

    :cond_22
    const-string p1, ""

    .line 539
    :goto_24
    const/4 v0, 0x2

    :goto_25
    const/16 v2, 0x3e8

    const-string v3, ")"

    const-string v4, " ("

    if-ge v0, v2, :cond_59

    .line 540
    new-instance v2, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 541
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_56

    return-object v2

    .line 539
    :cond_56
    add-int/lit8 v0, v0, 0x1

    goto :goto_25

    .line 543
    :cond_59
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static usableFormat(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 500
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 501
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 502
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_3b

    const-string v1, "N/A"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_18

    goto :goto_3b

    .line 503
    :cond_18
    const/4 v1, 0x0

    :goto_19
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_2d

    .line 504
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 505
    invoke-static {v2}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v2

    if-nez v2, :cond_2a

    return-object v0

    .line 503
    :cond_2a
    add-int/lit8 v1, v1, 0x1

    goto :goto_19

    .line 507
    :cond_2d
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x8

    if-le v1, v2, :cond_36

    return-object v0

    .line 508
    :cond_36
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 502
    :cond_3b
    :goto_3b
    return-object v0
.end method
