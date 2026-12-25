.class final Lde/telekom/epub/ui/manga/RakuBridge;
.super Ljava/lang/Object;
.source "RakuBridge.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/manga/RakuBridge$Callback;,
        Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;,
        Lde/telekom/epub/ui/manga/RakuBridge$HttpResponse;
    }
.end annotation


# static fields
.field private static final BLOCKED_SOURCES:[Ljava/lang/String;

.field private static final HELPER_APK:Ljava/lang/String; = "RakuyomiBridgeHeadless-tolino.apk"

.field private static final HELPER_URL:Ljava/lang/String; = "https://github.com/xiiixviiixi/Tolino-Launchpad/releases/latest/download/RakuyomiBridgeHeadless.apk"

.field private static final MAIN:Landroid/os/Handler;

.field private static final MAX_APK_BYTES:J = 0x5000000L

.field private static final TAG:Ljava/lang/String; = "TOLINO_RAKU"

.field private static final UPSTREAM_HELPER_CERT_SHA256:Ljava/lang/String; = "00bc5ecaaca3aa481b2431e60c1af6793bd18b3e1173534e949823f940738c9a"


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 49
    const-string v0, "multi.ehentai"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/manga/RakuBridge;->BLOCKED_SOURCES:[Ljava/lang/String;

    .line 58
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lde/telekom/epub/ui/manga/RakuBridge;->MAIN:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;)J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    invoke-static {p0}, Lde/telekom/epub/ui/manga/RakuBridge;->fetchRemoteModified(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;)V
    .registers 1

    .line 45
    invoke-static {p0}, Lde/telekom/epub/ui/manga/RakuBridge;->postUpdateAvailable(Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;)V

    return-void
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;)V
    .registers 1

    .line 45
    invoke-static {p0}, Lde/telekom/epub/ui/manga/RakuBridge;->postUpToDate(Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;)V

    return-void
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;Ljava/lang/String;)V
    .registers 2

    .line 45
    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/RakuBridge;->postUpdateError(Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/manga/RakuBridge$Callback;Ljava/lang/String;)V
    .registers 2

    .line 45
    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/RakuBridge;->postStatus(Lde/telekom/epub/ui/manga/RakuBridge$Callback;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/manga/RakuBridge$Callback;Ljava/io/File;)V
    .registers 2

    .line 45
    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/RakuBridge;->postReady(Lde/telekom/epub/ui/manga/RakuBridge$Callback;Ljava/io/File;)V

    return-void
.end method

.method static synthetic access$600(Ljava/lang/String;Ljava/io/File;Lde/telekom/epub/ui/manga/RakuBridge$Callback;)J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    invoke-static {p0, p1, p2}, Lde/telekom/epub/ui/manga/RakuBridge;->downloadFile(Ljava/lang/String;Ljava/io/File;Lde/telekom/epub/ui/manga/RakuBridge$Callback;)J

    move-result-wide p0

    return-wide p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/manga/RakuBridge$Callback;Ljava/lang/String;)V
    .registers 2

    .line 45
    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/RakuBridge;->postError(Lde/telekom/epub/ui/manga/RakuBridge$Callback;Ljava/lang/String;)V

    return-void
.end method

.method static checkForUpdate(Landroid/content/Context;Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;)V
    .registers 4

    .line 245
    if-eqz p0, :cond_1d

    if-nez p1, :cond_5

    goto :goto_1d

    .line 246
    :cond_5
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 247
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lde/telekom/epub/ui/manga/RakuBridge$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/manga/RakuBridge$1;-><init>(Landroid/content/Context;Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;)V

    const-string p0, "RakuBridgeUpdate"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 268
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 269
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 270
    return-void

    .line 245
    :cond_1d
    :goto_1d
    return-void
.end method

.method private static downloadFile(Ljava/lang/String;Ljava/io/File;Lde/telekom/epub/ui/manga/RakuBridge$Callback;)J
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 653
    const-string v0, "application/octet-stream, */*"

    const/16 v1, 0x7530

    const-string v2, "GET"

    move-object v3, p0

    invoke-static {p0, v2, v0, v1}, Lde/telekom/epub/ui/manga/RakuBridge;->request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lde/telekom/epub/ui/manga/RakuBridge$HttpResponse;

    move-result-object v1

    .line 654
    nop

    .line 656
    const/4 v2, 0x0

    :try_start_d
    iget v0, v1, Lde/telekom/epub/ui/manga/RakuBridge$HttpResponse;->code:I

    const/16 v3, 0x194

    if-eq v0, v3, :cond_fb

    .line 659
    iget v0, v1, Lde/telekom/epub/ui/manga/RakuBridge$HttpResponse;->code:I

    const/16 v3, 0xc8

    if-ne v0, v3, :cond_da

    .line 662
    iget-wide v3, v1, Lde/telekom/epub/ui/manga/RakuBridge$HttpResponse;->contentLength:J
    :try_end_1b
    .catchall {:try_start_d .. :try_end_1b} :catchall_103

    .line 663
    const-string v0, "File too large"

    const-wide/32 v5, 0x5000000

    cmp-long v7, v3, v5

    if-gtz v7, :cond_d4

    .line 664
    :try_start_24
    iget-object v7, v1, Lde/telekom/epub/ui/manga/RakuBridge$HttpResponse;->in:Ljava/io/InputStream;

    .line 665
    new-instance v8, Ljava/io/FileOutputStream;

    move-object/from16 v9, p1

    invoke-direct {v8, v9}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2d
    .catchall {:try_start_24 .. :try_end_2d} :catchall_103

    .line 666
    const/16 v2, 0x4000

    :try_start_2f
    new-array v2, v2, [B

    .line 667
    nop

    .line 668
    const/4 v11, -0x1

    const-wide/16 v12, 0x0

    .line 670
    :goto_35
    invoke-virtual {v7, v2}, Ljava/io/InputStream;->read([B)I

    move-result v14

    if-lez v14, :cond_89

    .line 671
    int-to-long v9, v14

    add-long/2addr v12, v9

    .line 672
    cmp-long v9, v12, v5

    if-gtz v9, :cond_83

    .line 673
    const/4 v9, 0x0

    invoke-virtual {v8, v2, v9, v14}, Ljava/io/FileOutputStream;->write([BII)V

    .line 674
    const-wide/16 v9, 0x0

    cmp-long v14, v3, v9

    if-lez v14, :cond_80

    .line 675
    const-wide/16 v9, 0x64

    mul-long v9, v9, v12

    div-long/2addr v9, v3

    long-to-int v10, v9

    .line 676
    const/16 v9, 0x64

    if-le v10, v9, :cond_57

    const/16 v10, 0x64

    .line 677
    :cond_57
    div-int/lit8 v9, v10, 0x5

    if-eq v9, v11, :cond_7d

    .line 678
    div-int/lit8 v9, v10, 0x5

    .line 679
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Downloading helper... "

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "%"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    move-object/from16 v14, p2

    invoke-static {v14, v10}, Lde/telekom/epub/ui/manga/RakuBridge;->postStatus(Lde/telekom/epub/ui/manga/RakuBridge$Callback;Ljava/lang/String;)V

    move v11, v9

    goto :goto_7f

    .line 677
    :cond_7d
    move-object/from16 v14, p2

    .line 681
    :goto_7f
    goto :goto_35

    .line 674
    :cond_80
    move-object/from16 v14, p2

    goto :goto_35

    .line 672
    :cond_83
    new-instance v2, Ljava/io/IOException;

    invoke-direct {v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 683
    :cond_89
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->flush()V

    .line 684
    const-wide/16 v5, 0x0

    cmp-long v0, v12, v5

    if-lez v0, :cond_c8

    .line 685
    cmp-long v0, v3, v5

    if-lez v0, :cond_be

    cmp-long v0, v12, v3

    if-nez v0, :cond_9b

    goto :goto_be

    .line 686
    :cond_9b
    new-instance v0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Download incomplete: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "/"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_be
    .catchall {:try_start_2f .. :try_end_be} :catchall_d0

    .line 688
    :cond_be
    :goto_be
    nop

    .line 690
    :try_start_bf
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V
    :try_end_c2
    .catchall {:try_start_bf .. :try_end_c2} :catchall_c3

    goto :goto_c4

    :catchall_c3
    move-exception v0

    .line 691
    :goto_c4
    invoke-virtual {v1}, Lde/telekom/epub/ui/manga/RakuBridge$HttpResponse;->close()V

    .line 688
    return-wide v12

    .line 684
    :cond_c8
    :try_start_c8
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Empty file"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_d0
    .catchall {:try_start_c8 .. :try_end_d0} :catchall_d0

    .line 690
    :catchall_d0
    move-exception v0

    move-object v3, v0

    move-object v2, v8

    goto :goto_105

    .line 663
    :cond_d4
    :try_start_d4
    new-instance v3, Ljava/io/IOException;

    invoke-direct {v3, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 660
    :cond_da
    new-instance v0, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Download failed (HTTP "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v1, Lde/telekom/epub/ui/manga/RakuBridge$HttpResponse;->code:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 657
    :cond_fb
    new-instance v0, Ljava/io/IOException;

    const-string v3, "The helper file is not on GitHub yet (HTTP 404)."

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_103
    .catchall {:try_start_d4 .. :try_end_103} :catchall_103

    .line 690
    :catchall_103
    move-exception v0

    move-object v3, v0

    :goto_105
    if-eqz v2, :cond_10c

    :try_start_107
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_10a
    .catchall {:try_start_107 .. :try_end_10a} :catchall_10b

    goto :goto_10c

    :catchall_10b
    move-exception v0

    .line 691
    :cond_10c
    :goto_10c
    invoke-virtual {v1}, Lde/telekom/epub/ui/manga/RakuBridge$HttpResponse;->close()V

    .line 692
    goto :goto_111

    :goto_110
    throw v3

    :goto_111
    goto :goto_110
.end method

.method static downloadFolder(Landroid/content/Context;)Ljava/io/File;
    .registers 4

    .line 345
    nop

    .line 347
    const/4 v0, 0x0

    :try_start_2
    sget-object v1, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v1}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1
    :try_end_8
    .catchall {:try_start_2 .. :try_end_8} :catchall_9

    .line 349
    goto :goto_b

    .line 348
    :catchall_9
    move-exception v1

    move-object v1, v0

    .line 350
    :goto_b
    if-nez v1, :cond_14

    new-instance v1, Ljava/io/File;

    const-string v2, "/storage/sdcard1/Download"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 351
    :cond_14
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_26

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v2

    if-nez v2, :cond_26

    .line 353
    :try_start_20
    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1
    :try_end_24
    .catchall {:try_start_20 .. :try_end_24} :catchall_25

    .line 355
    goto :goto_26

    .line 354
    :catchall_25
    move-exception p0

    .line 357
    :cond_26
    :goto_26
    if-eqz v1, :cond_36

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_35

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result p0

    if-nez p0, :cond_35

    goto :goto_36

    .line 360
    :cond_35
    return-object v1

    .line 358
    :cond_36
    :goto_36
    new-instance p0, Ljava/io/File;

    const-string v0, "/data/local/tmp"

    invoke-direct {p0, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object p0
.end method

.method private static fetchRemoteModified(Ljava/lang/String;)J
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 621
    const-string v0, "*/*"

    const/16 v1, 0x4e20

    const-string v2, "HEAD"

    invoke-static {p0, v2, v0, v1}, Lde/telekom/epub/ui/manga/RakuBridge;->request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lde/telekom/epub/ui/manga/RakuBridge$HttpResponse;

    move-result-object p0

    .line 623
    :try_start_a
    iget v0, p0, Lde/telekom/epub/ui/manga/RakuBridge$HttpResponse;->code:I

    const/16 v1, 0x194

    if-eq v0, v1, :cond_50

    .line 626
    iget v0, p0, Lde/telekom/epub/ui/manga/RakuBridge$HttpResponse;->code:I

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_2f

    .line 629
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuBridge$HttpResponse;->lastModified:Ljava/lang/String;

    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuBridge;->parseHttpDate(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_1c
    .catchall {:try_start_a .. :try_end_1c} :catchall_58

    .line 630
    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_27

    .line 633
    nop

    .line 635
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuBridge$HttpResponse;->close()V

    .line 633
    return-wide v0

    .line 631
    :cond_27
    :try_start_27
    new-instance v0, Ljava/io/IOException;

    const-string v1, "GitHub did not send the helper file date."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 627
    :cond_2f
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Update check failed (HTTP "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lde/telekom/epub/ui/manga/RakuBridge$HttpResponse;->code:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 624
    :cond_50
    new-instance v0, Ljava/io/IOException;

    const-string v1, "The helper file is not on GitHub yet (HTTP 404)."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_58
    .catchall {:try_start_27 .. :try_end_58} :catchall_58

    .line 635
    :catchall_58
    move-exception v0

    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/RakuBridge$HttpResponse;->close()V

    .line 636
    throw v0
.end method

.method static findLocalHelper(Landroid/content/Context;)Ljava/io/File;
    .registers 9

    .line 322
    const-string v0, "/storage/sdcard1/RakuyomiBridgeHeadless-tolino.apk"

    const-string v1, "/sdcard/RakuyomiBridgeHeadless-tolino.apk"

    const-string v2, "/storage/sdcard1/Download/RakuyomiBridgeHeadless-tolino.apk"

    const-string v3, "/sdcard/Download/RakuyomiBridgeHeadless-tolino.apk"

    const-string v4, "/storage/sdcard1/Download/RakuyomiBridgeHeadless.apk"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 329
    const/4 v1, 0x0

    :goto_f
    const-wide/32 v2, 0x100000

    const/4 v4, 0x5

    if-ge v1, v4, :cond_2e

    .line 330
    new-instance v4, Ljava/io/File;

    aget-object v5, v0, v1

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 331
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_2b

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v5

    cmp-long v7, v5, v2

    if-lez v7, :cond_2b

    return-object v4

    .line 329
    :cond_2b
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 334
    :cond_2e
    const/4 v0, 0x0

    :try_start_2f
    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 335
    if-eqz p0, :cond_4b

    .line 336
    new-instance v1, Ljava/io/File;

    const-string v4, "RakuyomiBridgeHeadless-tolino.apk"

    invoke-direct {v1, p0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 337
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_4b

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v4
    :try_end_46
    .catchall {:try_start_2f .. :try_end_46} :catchall_4c

    cmp-long p0, v4, v2

    if-lez p0, :cond_4b

    return-object v1

    .line 340
    :cond_4b
    goto :goto_4d

    .line 339
    :catchall_4c
    move-exception p0

    .line 341
    :goto_4d
    return-object v0
.end method

.method static isBlockedSource(Ljava/lang/String;)Z
    .registers 5

    .line 94
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 95
    :cond_4
    const/4 v1, 0x0

    :goto_5
    sget-object v2, Lde/telekom/epub/ui/manga/RakuBridge;->BLOCKED_SOURCES:[Ljava/lang/String;

    array-length v3, v2

    if-ge v1, v3, :cond_17

    .line 96
    aget-object v2, v2, v1

    invoke-virtual {v2, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_14

    const/4 p0, 0x1

    return p0

    .line 95
    :cond_14
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 98
    :cond_17
    return v0
.end method

.method static isInstalled(Landroid/content/Context;)Z
    .registers 3

    .line 76
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 78
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v1, "git.shin.rakuyomi_bridge.headless"

    invoke-virtual {p0, v1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_d
    .catchall {:try_start_4 .. :try_end_d} :catchall_f

    .line 79
    const/4 p0, 0x1

    return p0

    .line 80
    :catchall_f
    move-exception p0

    .line 81
    return v0
.end method

.method static launchInstaller(Landroid/app/Activity;Ljava/io/File;)Z
    .registers 9

    .line 391
    const-string v0, "Cannot install"

    const-string v1, "TOLINO_RAKU"

    const/4 v2, 0x0

    if-eqz p0, :cond_97

    if-eqz p1, :cond_97

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v3

    if-nez v3, :cond_11

    goto/16 :goto_97

    .line 392
    :cond_11
    invoke-static {p0}, Lde/telekom/epub/ui/manga/RakuBridge;->unknownSourcesEnabled(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_1b

    .line 393
    invoke-static {p0}, Lde/telekom/epub/ui/manga/RakuBridge;->showAllowUnknownSources(Landroid/app/Activity;)V

    .line 394
    return v2

    .line 397
    :cond_1b
    const/4 v3, 0x1

    :try_start_1c
    invoke-virtual {p1, v3, v2}, Ljava/io/File;->setReadable(ZZ)Z

    .line 398
    new-instance v4, Landroid/content/Intent;

    const-string v5, "android.intent.action.VIEW"

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 399
    invoke-static {p1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v5

    const-string v6, "application/vnd.android.package-archive"

    invoke-virtual {v4, v5, v6}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 401
    const/high16 v5, 0x10000000

    invoke-virtual {v4, v5}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 402
    invoke-virtual {v4, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 403
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    invoke-virtual {v5, v4, v2}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_4b

    .line 404
    const-string p1, "The Android package installer was not found on this device."

    invoke-static {p0, v0, p1}, Lde/telekom/epub/ui/manga/RakuBridge;->showDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 406
    return v2

    .line 408
    :cond_4b
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "starting helper installer "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 409
    invoke-virtual {p0, v4}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_68
    .catchall {:try_start_1c .. :try_end_68} :catchall_69

    .line 410
    return v3

    .line 411
    :catchall_69
    move-exception p1

    .line 412
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "installer launch failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 413
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Could not open the installer: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, v0, p1}, Lde/telekom/epub/ui/manga/RakuBridge;->showDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 414
    return v2

    .line 391
    :cond_97
    :goto_97
    return v2
.end method

.method private static parseHttpDate(Ljava/lang/String;)J
    .registers 6

    .line 640
    const-wide/16 v0, 0x0

    if-eqz p0, :cond_2a

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_f

    goto :goto_2a

    .line 642
    :cond_f
    :try_start_f
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "EEE, dd MMM yyyy HH:mm:ss zzz"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 644
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    .line 645
    if-nez p0, :cond_23

    goto :goto_27

    :cond_23
    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide v0
    :try_end_27
    .catchall {:try_start_f .. :try_end_27} :catchall_28

    :goto_27
    return-wide v0

    .line 646
    :catchall_28
    move-exception p0

    .line 647
    return-wide v0

    .line 640
    :cond_2a
    :goto_2a
    return-wide v0
.end method

.method private static postError(Lde/telekom/epub/ui/manga/RakuBridge$Callback;Ljava/lang/String;)V
    .registers 4

    .line 720
    sget-object v0, Lde/telekom/epub/ui/manga/RakuBridge;->MAIN:Landroid/os/Handler;

    new-instance v1, Lde/telekom/epub/ui/manga/RakuBridge$6;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/manga/RakuBridge$6;-><init>(Lde/telekom/epub/ui/manga/RakuBridge$Callback;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 729
    return-void
.end method

.method private static postReady(Lde/telekom/epub/ui/manga/RakuBridge$Callback;Ljava/io/File;)V
    .registers 4

    .line 708
    sget-object v0, Lde/telekom/epub/ui/manga/RakuBridge;->MAIN:Landroid/os/Handler;

    new-instance v1, Lde/telekom/epub/ui/manga/RakuBridge$5;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/manga/RakuBridge$5;-><init>(Lde/telekom/epub/ui/manga/RakuBridge$Callback;Ljava/io/File;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 717
    return-void
.end method

.method private static postStatus(Lde/telekom/epub/ui/manga/RakuBridge$Callback;Ljava/lang/String;)V
    .registers 4

    .line 696
    sget-object v0, Lde/telekom/epub/ui/manga/RakuBridge;->MAIN:Landroid/os/Handler;

    new-instance v1, Lde/telekom/epub/ui/manga/RakuBridge$4;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/manga/RakuBridge$4;-><init>(Lde/telekom/epub/ui/manga/RakuBridge$Callback;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 705
    return-void
.end method

.method private static postUpToDate(Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;)V
    .registers 3

    .line 744
    sget-object v0, Lde/telekom/epub/ui/manga/RakuBridge;->MAIN:Landroid/os/Handler;

    new-instance v1, Lde/telekom/epub/ui/manga/RakuBridge$8;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/RakuBridge$8;-><init>(Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 753
    return-void
.end method

.method private static postUpdateAvailable(Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;)V
    .registers 3

    .line 732
    sget-object v0, Lde/telekom/epub/ui/manga/RakuBridge;->MAIN:Landroid/os/Handler;

    new-instance v1, Lde/telekom/epub/ui/manga/RakuBridge$7;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/RakuBridge$7;-><init>(Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 741
    return-void
.end method

.method private static postUpdateError(Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;Ljava/lang/String;)V
    .registers 4

    .line 756
    sget-object v0, Lde/telekom/epub/ui/manga/RakuBridge;->MAIN:Landroid/os/Handler;

    new-instance v1, Lde/telekom/epub/ui/manga/RakuBridge$9;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/manga/RakuBridge$9;-><init>(Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 765
    return-void
.end method

.method static prepareHelper(Landroid/app/Activity;Lde/telekom/epub/ui/manga/RakuBridge$Callback;)V
    .registers 3

    .line 274
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/manga/RakuBridge;->prepareHelper(Landroid/app/Activity;Lde/telekom/epub/ui/manga/RakuBridge$Callback;Z)V

    .line 275
    return-void
.end method

.method private static prepareHelper(Landroid/app/Activity;Lde/telekom/epub/ui/manga/RakuBridge$Callback;Z)V
    .registers 5

    .line 284
    if-eqz p0, :cond_1d

    if-nez p1, :cond_5

    goto :goto_1d

    .line 285
    :cond_5
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 286
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lde/telekom/epub/ui/manga/RakuBridge$2;

    invoke-direct {v1, p2, p0, p1}, Lde/telekom/epub/ui/manga/RakuBridge$2;-><init>(ZLandroid/content/Context;Lde/telekom/epub/ui/manga/RakuBridge$Callback;)V

    const-string p0, "RakuBridgeHelper"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 317
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 318
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 319
    return-void

    .line 284
    :cond_1d
    :goto_1d
    return-void
.end method

.method static prepareRemoteHelper(Landroid/app/Activity;Lde/telekom/epub/ui/manga/RakuBridge$Callback;)V
    .registers 3

    .line 279
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/manga/RakuBridge;->prepareHelper(Landroid/app/Activity;Lde/telekom/epub/ui/manga/RakuBridge$Callback;Z)V

    .line 280
    return-void
.end method

.method private static readLine(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 513
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 515
    :cond_5
    :goto_5
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_21

    .line 516
    const/16 v3, 0xa

    if-ne v1, v3, :cond_11

    goto :goto_21

    .line 517
    :cond_11
    const/16 v2, 0xd

    if-eq v1, v2, :cond_5

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v2

    const/16 v3, 0x2000

    if-ge v2, v3, :cond_5

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_5

    .line 519
    :cond_21
    :goto_21
    if-ne v1, v2, :cond_2b

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result p0

    if-nez p0, :cond_2b

    const/4 p0, 0x0

    return-object p0

    .line 520
    :cond_2b
    new-instance p0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    const-string v1, "ISO-8859-1"

    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object p0
.end method

.method static repairSettings(Landroid/content/Context;)Z
    .registers 7

    .line 140
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 141
    const-string v0, "/storage/sdcard1/koreader/rakuyomi/settings.json"

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 142
    const-string v0, "/sdcard/koreader/rakuyomi/settings.json"

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 144
    :try_start_f
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    .line 145
    if-eqz v0, :cond_23

    .line 146
    new-instance v1, Ljava/io/File;

    const-string v2, "koreader/rakuyomi/settings.json"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_23
    .catchall {:try_start_f .. :try_end_23} :catchall_24

    .line 149
    :cond_23
    goto :goto_25

    .line 148
    :catchall_24
    move-exception v0

    .line 150
    :goto_25
    nop

    .line 151
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_28
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    const-string v3, "TOLINO_RAKU"

    if-ge v0, v2, :cond_73

    .line 153
    :try_start_30
    new-instance v2, Ljava/io/File;

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-direct {v2, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 154
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_48

    invoke-static {v2}, Lde/telekom/epub/ui/manga/RakuBridge;->sanitizeSettingsFile(Ljava/io/File;)Z

    move-result v2
    :try_end_45
    .catchall {:try_start_30 .. :try_end_45} :catchall_49

    if-eqz v2, :cond_48

    const/4 v1, 0x1

    .line 157
    :cond_48
    goto :goto_70

    .line 155
    :catchall_49
    move-exception v2

    .line 156
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "settings repair failed "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ": "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 151
    :goto_70
    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    .line 159
    :cond_73
    if-eqz v1, :cond_7a

    const-string p0, "removed dead source list from Bridge settings"

    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 160
    :cond_7a
    return v1
.end method

.method static repairSources(Landroid/content/Context;)Z
    .registers 11

    .line 106
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 107
    const-string v0, "/storage/sdcard1/koreader/rakuyomi/sources"

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 108
    const-string v0, "/sdcard/koreader/rakuyomi/sources"

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 110
    :try_start_f
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    .line 111
    if-eqz v0, :cond_23

    .line 112
    new-instance v1, Ljava/io/File;

    const-string v2, "koreader/rakuyomi/sources"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_23
    .catchall {:try_start_f .. :try_end_23} :catchall_24

    .line 115
    :cond_23
    goto :goto_25

    .line 114
    :catchall_24
    move-exception v0

    .line 116
    :goto_25
    nop

    .line 117
    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_29
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    const-string v4, "TOLINO_RAKU"

    if-ge v1, v3, :cond_b5

    .line 118
    const/4 v3, 0x0

    :goto_32
    sget-object v5, Lde/telekom/epub/ui/manga/RakuBridge;->BLOCKED_SOURCES:[Ljava/lang/String;

    array-length v6, v5

    if-ge v3, v6, :cond_b1

    .line 119
    aget-object v5, v5, v3

    .line 120
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ".aix"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, ".source"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    filled-new-array {v6, v5}, [Ljava/lang/String;

    move-result-object v5

    .line 121
    const/4 v6, 0x0

    :goto_6a
    const/4 v7, 0x2

    if-ge v6, v7, :cond_ae

    .line 123
    :try_start_6d
    new-instance v7, Ljava/io/File;

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    aget-object v9, v5, v6

    invoke-direct {v7, v8, v9}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 124
    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_87

    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    move-result v7
    :try_end_84
    .catchall {:try_start_6d .. :try_end_84} :catchall_88

    if-eqz v7, :cond_87

    const/4 v2, 0x1

    .line 127
    :cond_87
    goto :goto_ab

    .line 125
    :catchall_88
    move-exception v7

    .line 126
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "source cleanup failed "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    aget-object v9, v5, v6

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ": "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    :goto_ab
    add-int/lit8 v6, v6, 0x1

    goto :goto_6a

    .line 118
    :cond_ae
    add-int/lit8 v3, v3, 0x1

    goto :goto_32

    .line 117
    :cond_b1
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_29

    .line 131
    :cond_b5
    if-eqz v2, :cond_bc

    const-string p0, "removed incompatible source files from Bridge sources"

    invoke-static {v4, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    :cond_bc
    return v2
.end method

.method private static request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lde/telekom/epub/ui/manga/RakuBridge$HttpResponse;
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 530
    const-string v0, " "

    .line 531
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_4
    const/16 v3, 0x8

    if-ge v2, v3, :cond_233

    .line 532
    new-instance v3, Ljava/net/URL;

    invoke-direct {v3, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 533
    invoke-virtual {v3}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v4

    .line 534
    const-string v5, "https"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    .line 535
    if-nez v5, :cond_3b

    const-string v6, "http"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_22

    goto :goto_3b

    .line 536
    :cond_22
    new-instance p1, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Not HTTP: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 538
    :cond_3b
    :goto_3b
    invoke-virtual {v3}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object p0

    .line 539
    invoke-virtual {v3}, Ljava/net/URL;->getPort()I

    move-result v4

    const/4 v6, -0x1

    if-ne v4, v6, :cond_4e

    if-eqz v5, :cond_4b

    const/16 v4, 0x1bb

    goto :goto_52

    :cond_4b
    const/16 v4, 0x50

    goto :goto_52

    :cond_4e
    invoke-virtual {v3}, Ljava/net/URL;->getPort()I

    move-result v4

    .line 540
    :goto_52
    invoke-virtual {v3}, Ljava/net/URL;->getFile()Ljava/lang/String;

    move-result-object v7

    .line 541
    if-eqz v7, :cond_5e

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_60

    :cond_5e
    const-string v7, "/"

    .line 542
    :cond_60
    nop

    .line 544
    const/4 v8, 0x0

    if-eqz v5, :cond_9d

    .line 545
    :try_start_64
    invoke-static {}, Lde/telekom/epub/ui/manga/RakuBridge;->tlsFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v5

    invoke-virtual {v5, p0, v4}, Ljavax/net/ssl/SSLSocketFactory;->createSocket(Ljava/lang/String;I)Ljava/net/Socket;

    move-result-object v5

    check-cast v5, Ljavax/net/ssl/SSLSocket;

    .line 546
    invoke-virtual {v5, p3}, Ljavax/net/ssl/SSLSocket;->setSoTimeout(I)V

    .line 547
    invoke-virtual {v5}, Ljavax/net/ssl/SSLSocket;->startHandshake()V

    .line 548
    invoke-static {}, Ljavax/net/ssl/HttpsURLConnection;->getDefaultHostnameVerifier()Ljavax/net/ssl/HostnameVerifier;

    move-result-object v9

    .line 549
    invoke-virtual {v5}, Ljavax/net/ssl/SSLSocket;->getSession()Ljavax/net/ssl/SSLSession;

    move-result-object v10

    invoke-interface {v9, p0, v10}, Ljavax/net/ssl/HostnameVerifier;->verify(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z

    move-result v9

    if-eqz v9, :cond_84

    .line 552
    nop

    .line 553
    goto :goto_af

    .line 550
    :cond_84
    new-instance p1, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Certificate does not match "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 554
    :cond_9d
    new-instance v5, Ljava/net/Socket;

    invoke-direct {v5}, Ljava/net/Socket;-><init>()V
    :try_end_a2
    .catch Ljava/io/IOException; {:try_start_64 .. :try_end_a2} :catch_22a
    .catchall {:try_start_64 .. :try_end_a2} :catchall_20d

    .line 555
    :try_start_a2
    new-instance v9, Ljava/net/InetSocketAddress;

    invoke-direct {v9, p0, v4}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v10, 0x3a98

    invoke-virtual {v5, v9, v10}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 556
    invoke-virtual {v5, p3}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 558
    :goto_af
    invoke-virtual {v5}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v9

    .line 559
    invoke-virtual {v3}, Ljava/net/URL;->getPort()I

    move-result v10

    if-ne v10, v6, :cond_ba

    :goto_b9
    goto :goto_d2

    :cond_ba
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v6, ":"

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_b9

    .line 560
    :goto_d2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " HTTP/1.1\r\nHost: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v4, "\r\nUser-Agent: TolinoLaunchpad-Helper/1.0 (Android 4.4.2)\r\nAccept: "

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v4, "\r\nAccept-Encoding: identity\r\nConnection: close\r\n\r\n"

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 566
    const-string v4, "ISO-8859-1"

    invoke-virtual {p0, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v9, p0}, Ljava/io/OutputStream;->write([B)V

    .line 567
    invoke-virtual {v9}, Ljava/io/OutputStream;->flush()V

    .line 568
    new-instance p0, Ljava/io/BufferedInputStream;

    invoke-virtual {v5}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    const/16 v6, 0x4000

    invoke-direct {p0, v4, v6}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 569
    new-instance v4, Lde/telekom/epub/ui/manga/RakuBridge$HttpResponse;

    invoke-direct {v4, v8}, Lde/telekom/epub/ui/manga/RakuBridge$HttpResponse;-><init>(Lde/telekom/epub/ui/manga/RakuBridge$1;)V

    .line 570
    iput-object v5, v4, Lde/telekom/epub/ui/manga/RakuBridge$HttpResponse;->socket:Ljava/net/Socket;

    .line 571
    iput-object p0, v4, Lde/telekom/epub/ui/manga/RakuBridge$HttpResponse;->in:Ljava/io/InputStream;

    .line 572
    invoke-static {p0}, Lde/telekom/epub/ui/manga/RakuBridge;->readLine(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v6

    .line 573
    if-eqz v6, :cond_1ff

    .line 574
    invoke-virtual {v6, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    .line 575
    array-length v9, v7
    :try_end_12c
    .catch Ljava/io/IOException; {:try_start_a2 .. :try_end_12c} :catch_20a
    .catchall {:try_start_a2 .. :try_end_12c} :catchall_207

    const/4 v10, 0x2

    const-string v11, "Bad HTTP response: "

    if-lt v9, v10, :cond_1e8

    .line 577
    const/4 v9, 0x1

    :try_start_132
    aget-object v7, v7, v9

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    iput v7, v4, Lde/telekom/epub/ui/manga/RakuBridge$HttpResponse;->code:I
    :try_end_13e
    .catch Ljava/lang/NumberFormatException; {:try_start_132 .. :try_end_13e} :catch_1d0
    .catch Ljava/io/IOException; {:try_start_132 .. :try_end_13e} :catch_20a
    .catchall {:try_start_132 .. :try_end_13e} :catchall_207

    .line 580
    nop

    .line 581
    move-object v6, v8

    .line 583
    :goto_140
    :try_start_140
    invoke-static {p0}, Lde/telekom/epub/ui/manga/RakuBridge;->readLine(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v7

    .line 584
    if-eqz v7, :cond_194

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_14d

    goto :goto_194

    .line 585
    :cond_14d
    const/16 v9, 0x3a

    invoke-virtual {v7, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v9

    .line 586
    if-gtz v9, :cond_156

    goto :goto_140

    .line 587
    :cond_156
    invoke-virtual {v7, v1, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    sget-object v11, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v10, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    .line 588
    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v7, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 589
    const-string v9, "location"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_178

    .line 590
    move-object v6, v7

    goto :goto_193

    .line 591
    :cond_178
    const-string v9, "last-modified"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_183

    .line 592
    iput-object v7, v4, Lde/telekom/epub/ui/manga/RakuBridge$HttpResponse;->lastModified:Ljava/lang/String;

    goto :goto_193

    .line 593
    :cond_183
    const-string v9, "content-length"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9
    :try_end_189
    .catch Ljava/io/IOException; {:try_start_140 .. :try_end_189} :catch_20a
    .catchall {:try_start_140 .. :try_end_189} :catchall_207

    if-eqz v9, :cond_193

    .line 595
    :try_start_18b
    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v9

    iput-wide v9, v4, Lde/telekom/epub/ui/manga/RakuBridge$HttpResponse;->contentLength:J
    :try_end_191
    .catch Ljava/lang/NumberFormatException; {:try_start_18b .. :try_end_191} :catch_192
    .catch Ljava/io/IOException; {:try_start_18b .. :try_end_191} :catch_20a
    .catchall {:try_start_18b .. :try_end_191} :catchall_207

    .line 597
    goto :goto_193

    .line 596
    :catch_192
    move-exception v7

    .line 599
    :cond_193
    :goto_193
    goto :goto_140

    .line 600
    :cond_194
    :goto_194
    :try_start_194
    iget p0, v4, Lde/telekom/epub/ui/manga/RakuBridge$HttpResponse;->code:I

    const/16 v7, 0x12d

    if-eq p0, v7, :cond_1b4

    iget p0, v4, Lde/telekom/epub/ui/manga/RakuBridge$HttpResponse;->code:I

    const/16 v7, 0x12e

    if-eq p0, v7, :cond_1b4

    iget p0, v4, Lde/telekom/epub/ui/manga/RakuBridge$HttpResponse;->code:I

    const/16 v7, 0x12f

    if-eq p0, v7, :cond_1b4

    iget p0, v4, Lde/telekom/epub/ui/manga/RakuBridge$HttpResponse;->code:I

    const/16 v7, 0x133

    if-eq p0, v7, :cond_1b4

    iget p0, v4, Lde/telekom/epub/ui/manga/RakuBridge$HttpResponse;->code:I

    const/16 v7, 0x134

    if-ne p0, v7, :cond_1b3

    goto :goto_1b4

    .line 608
    :cond_1b3
    return-object v4

    .line 602
    :cond_1b4
    :goto_1b4
    invoke-virtual {v4}, Lde/telekom/epub/ui/manga/RakuBridge$HttpResponse;->close()V
    :try_end_1b7
    .catch Ljava/io/IOException; {:try_start_194 .. :try_end_1b7} :catch_20a
    .catchall {:try_start_194 .. :try_end_1b7} :catchall_207

    .line 603
    nop

    .line 604
    if-eqz v6, :cond_1c8

    .line 605
    :try_start_1ba
    new-instance p0, Ljava/net/URL;

    invoke-direct {p0, v3, v6}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object p0

    .line 606
    nop

    .line 531
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_4

    .line 604
    :cond_1c8
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Redirect without location"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_1d0
    .catch Ljava/io/IOException; {:try_start_1ba .. :try_end_1d0} :catch_22a
    .catchall {:try_start_1ba .. :try_end_1d0} :catchall_20d

    .line 578
    :catch_1d0
    move-exception p0

    .line 579
    :try_start_1d1
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 575
    :cond_1e8
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 573
    :cond_1ff
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Empty HTTP response"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_207
    .catch Ljava/io/IOException; {:try_start_1d1 .. :try_end_207} :catch_20a
    .catchall {:try_start_1d1 .. :try_end_207} :catchall_207

    .line 612
    :catchall_207
    move-exception p0

    move-object v8, v5

    goto :goto_20e

    .line 609
    :catch_20a
    move-exception p0

    move-object v8, v5

    goto :goto_22b

    .line 612
    :catchall_20d
    move-exception p0

    .line 613
    :goto_20e
    if-eqz v8, :cond_215

    :try_start_210
    invoke-virtual {v8}, Ljava/net/Socket;->close()V
    :try_end_213
    .catchall {:try_start_210 .. :try_end_213} :catchall_214

    goto :goto_215

    :catchall_214
    move-exception p1

    .line 614
    :cond_215
    :goto_215
    new-instance p1, Ljava/io/IOException;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_222

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_226

    :cond_222
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    :goto_226
    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 609
    :catch_22a
    move-exception p0

    .line 610
    :goto_22b
    if-eqz v8, :cond_232

    :try_start_22d
    invoke-virtual {v8}, Ljava/net/Socket;->close()V
    :try_end_230
    .catchall {:try_start_22d .. :try_end_230} :catchall_231

    goto :goto_232

    :catchall_231
    move-exception p1

    .line 611
    :cond_232
    :goto_232
    throw p0

    .line 617
    :cond_233
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Too many redirects"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_23c

    :goto_23b
    throw p0

    :goto_23c
    goto :goto_23b
.end method

.method private static sameSignatures([Landroid/content/pm/Signature;[Landroid/content/pm/Signature;)Z
    .registers 7

    .line 481
    const/4 v0, 0x0

    if-eqz p0, :cond_4e

    if-eqz p1, :cond_4e

    array-length v1, p0

    if-eqz v1, :cond_4e

    array-length v1, p1

    if-nez v1, :cond_c

    goto :goto_4e

    .line 482
    :cond_c
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 483
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 484
    const/4 v3, 0x0

    :goto_17
    array-length v4, p0

    if-ge v3, v4, :cond_26

    aget-object v4, p0, v3

    invoke-virtual {v4}, Landroid/content/pm/Signature;->toCharsString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    .line 485
    :cond_26
    const/4 p0, 0x0

    :goto_27
    array-length v3, p1

    if-ge p0, v3, :cond_36

    aget-object v3, p1, p0

    invoke-virtual {v3}, Landroid/content/pm/Signature;->toCharsString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p0, p0, 0x1

    goto :goto_27

    .line 486
    :cond_36
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p0

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result p1

    if-ne p0, p1, :cond_4d

    invoke-interface {v1, v2}, Ljava/util/List;->containsAll(Ljava/util/Collection;)Z

    move-result p0

    if-eqz p0, :cond_4d

    invoke-interface {v2, v1}, Ljava/util/List;->containsAll(Ljava/util/Collection;)Z

    move-result p0

    if-eqz p0, :cond_4d

    const/4 v0, 0x1

    :cond_4d
    return v0

    .line 481
    :cond_4e
    :goto_4e
    return v0
.end method

.method private static sanitizeSettingsFile(Ljava/io/File;)Z
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 165
    const-string v0, "source_lists"

    const-string v1, "UTF-8"

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 167
    :try_start_9
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 168
    const/16 v4, 0x1000

    new-array v4, v4, [B

    .line 170
    :goto_12
    invoke-virtual {v2, v4}, Ljava/io/FileInputStream;->read([B)I

    move-result v5

    const/4 v6, 0x0

    if-lez v5, :cond_1d

    invoke-virtual {v3, v4, v6, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_12

    .line 171
    :cond_1d
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3
    :try_end_21
    .catchall {:try_start_9 .. :try_end_21} :catchall_146

    .line 173
    :try_start_21
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_24
    .catchall {:try_start_21 .. :try_end_24} :catchall_25

    goto :goto_27

    :catchall_25
    move-exception v2

    .line 174
    nop

    .line 176
    :goto_27
    :try_start_27
    new-instance v2, Lorg/json/JSONObject;

    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, v3, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v2, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 177
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 178
    if-nez v3, :cond_38

    return v6

    .line 179
    :cond_38
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    .line 180
    nop

    .line 181
    const/4 v5, 0x0

    const/4 v7, 0x0

    :goto_40
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v8
    :try_end_44
    .catchall {:try_start_27 .. :try_end_44} :catchall_12c

    const-string v9, "url"

    const/4 v10, 0x1

    if-ge v5, v8, :cond_7b

    .line 182
    :try_start_49
    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8
    :try_end_4d
    .catchall {:try_start_49 .. :try_end_4d} :catchall_12c

    .line 183
    const-string v11, ""

    if-eqz v8, :cond_56

    :try_start_51
    invoke-virtual {v8, v9, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    goto :goto_5a

    :cond_56
    invoke-virtual {v3, v5, v11}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 184
    :goto_5a
    const-string v11, "tachibana-shin.github.io/aidoku-sources-next"

    invoke-virtual {v9, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_76

    const-string v11, "aidoku-sources-next/index.min.json"

    .line 185
    invoke-virtual {v9, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_6b

    goto :goto_76

    .line 189
    :cond_6b
    if-eqz v8, :cond_6e

    goto :goto_72

    :cond_6e
    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v8

    :goto_72
    invoke-virtual {v4, v8}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_78

    .line 186
    :cond_76
    :goto_76
    nop

    .line 187
    const/4 v7, 0x1

    .line 181
    :goto_78
    add-int/lit8 v5, v5, 0x1

    goto :goto_40

    .line 191
    :cond_7b
    if-nez v7, :cond_7e

    return v6

    .line 192
    :cond_7e
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-nez v3, :cond_98

    .line 193
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 194
    const-string v5, "https://aidoku-community.github.io/sources/index.min.json"

    invoke-virtual {v3, v9, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 195
    const-string v5, "type"

    const-string v7, "aidoku"

    invoke-virtual {v3, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 196
    invoke-virtual {v4, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 198
    :cond_98
    invoke-virtual {v2, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 199
    const/4 v0, 0x2

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    .line 200
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".fix"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 201
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_c5
    .catchall {:try_start_51 .. :try_end_c5} :catchall_12c

    .line 203
    :try_start_c5
    invoke-virtual {v2, v0}, Ljava/io/FileOutputStream;->write([B)V

    .line 204
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->flush()V
    :try_end_cb
    .catchall {:try_start_c5 .. :try_end_cb} :catchall_125

    .line 206
    :try_start_cb
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_ce
    .catchall {:try_start_cb .. :try_end_ce} :catchall_cf

    goto :goto_d1

    :catchall_cf
    move-exception v2

    .line 207
    nop

    .line 208
    :goto_d1
    :try_start_d1
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".bak"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 209
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_f6

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 210
    :cond_f6
    invoke-virtual {p0, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v3

    if-eqz v3, :cond_109

    .line 211
    invoke-virtual {v1, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v3

    if-eqz v3, :cond_106

    .line 212
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 213
    return v10

    .line 215
    :cond_106
    invoke-virtual {v2, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 217
    :cond_109
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_10e
    .catchall {:try_start_d1 .. :try_end_10e} :catchall_12c

    .line 219
    :try_start_10e
    invoke-virtual {v2, v0}, Ljava/io/FileOutputStream;->write([B)V

    .line 220
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->flush()V
    :try_end_114
    .catchall {:try_start_10e .. :try_end_114} :catchall_11e

    .line 222
    :try_start_114
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_117
    .catchall {:try_start_114 .. :try_end_117} :catchall_118

    goto :goto_11a

    :catchall_118
    move-exception p0

    .line 223
    nop

    .line 224
    :goto_11a
    :try_start_11a
    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_11d
    .catchall {:try_start_11a .. :try_end_11d} :catchall_12c

    .line 225
    return v10

    .line 222
    :catchall_11e
    move-exception p0

    :try_start_11f
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_122
    .catchall {:try_start_11f .. :try_end_122} :catchall_123

    goto :goto_124

    :catchall_123
    move-exception v0

    .line 223
    :goto_124
    :try_start_124
    throw p0
    :try_end_125
    .catchall {:try_start_124 .. :try_end_125} :catchall_12c

    .line 206
    :catchall_125
    move-exception p0

    :try_start_126
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_129
    .catchall {:try_start_126 .. :try_end_129} :catchall_12a

    goto :goto_12b

    :catchall_12a
    move-exception v0

    .line 207
    :goto_12b
    :try_start_12b
    throw p0
    :try_end_12c
    .catchall {:try_start_12b .. :try_end_12c} :catchall_12c

    .line 226
    :catchall_12c
    move-exception p0

    .line 227
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "settings file not repairable: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "TOLINO_RAKU"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    return v6

    .line 173
    :catchall_146
    move-exception p0

    :try_start_147
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_14a
    .catchall {:try_start_147 .. :try_end_14a} :catchall_14b

    goto :goto_14c

    :catchall_14b
    move-exception v0

    .line 174
    :goto_14c
    goto :goto_14e

    :goto_14d
    throw p0

    :goto_14e
    goto :goto_14d
.end method

.method private static sendLink(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5

    .line 233
    if-nez p0, :cond_3

    return-void

    .line 235
    :cond_3
    :try_start_3
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 236
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 237
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_17

    .line 240
    goto :goto_3a

    .line 238
    :catchall_17
    move-exception p0

    .line 239
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "bridge link failed "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ": "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TOLINO_RAKU"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 241
    :goto_3a
    return-void
.end method

.method private static showAllowUnknownSources(Landroid/app/Activity;)V
    .registers 4

    .line 429
    :try_start_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Allow installation"

    .line 430
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "To install the online manga helper, turn on \"Unknown sources\" in Settings > Security. Tap Open settings, turn it on, then return and tap INSTALL HELPER again."

    .line 431
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Open settings"

    new-instance v2, Lde/telekom/epub/ui/manga/RakuBridge$3;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/manga/RakuBridge$3;-><init>(Landroid/app/Activity;)V

    .line 434
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string v0, "Later"

    .line 445
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 446
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_26
    .catchall {:try_start_0 .. :try_end_26} :catchall_27

    .line 449
    goto :goto_40

    .line 447
    :catchall_27
    move-exception p0

    .line 448
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "allow sources dialog failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "TOLINO_RAKU"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 450
    :goto_40
    return-void
.end method

.method private static showDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 454
    :try_start_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 455
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 456
    invoke-virtual {p0, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "OK"

    .line 457
    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 458
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_17
    .catchall {:try_start_0 .. :try_end_17} :catchall_18

    .line 460
    goto :goto_19

    .line 459
    :catchall_18
    move-exception p0

    .line 461
    :goto_19
    return-void
.end method

.method private static signedByUpstreamHelper([Landroid/content/pm/Signature;)Z
    .registers 6

    .line 464
    const/4 v0, 0x0

    if-eqz p0, :cond_44

    array-length v1, p0

    if-nez v1, :cond_7

    goto :goto_44

    .line 466
    :cond_7
    :try_start_7
    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    .line 467
    aget-object p0, p0, v0

    invoke-virtual {p0}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 468
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 469
    const/4 v2, 0x0

    :goto_1d
    array-length v3, p0

    if-ge v2, v3, :cond_37

    .line 470
    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    .line 471
    const/16 v4, 0x10

    if-ge v3, v4, :cond_2d

    const/16 v4, 0x30

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 472
    :cond_2d
    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 469
    add-int/lit8 v2, v2, 0x1

    goto :goto_1d

    .line 474
    :cond_37
    const-string p0, "00bc5ecaaca3aa481b2431e60c1af6793bd18b3e1173534e949823f940738c9a"

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_41
    .catchall {:try_start_7 .. :try_end_41} :catchall_42

    return p0

    .line 475
    :catchall_42
    move-exception p0

    .line 476
    return v0

    .line 464
    :cond_44
    :goto_44
    return v0
.end method

.method static start(Landroid/content/Context;)V
    .registers 2

    .line 86
    const-string v0, "rakuyomi_bridge://start"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/RakuBridge;->sendLink(Landroid/content/Context;Ljava/lang/String;)V

    .line 87
    return-void
.end method

.method static stop(Landroid/content/Context;)V
    .registers 2

    .line 90
    const-string v0, "rakuyomi_bridge://stop"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/RakuBridge;->sendLink(Landroid/content/Context;Ljava/lang/String;)V

    .line 91
    return-void
.end method

.method private static tlsFactory()Ljavax/net/ssl/SSLSocketFactory;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 505
    :try_start_0
    const-string v0, "de.telekom.epub.ui.news.Tls12SocketFactory"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 506
    const-string v1, "get"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljavax/net/ssl/SSLSocketFactory;
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_19

    return-object v0

    .line 507
    :catchall_19
    move-exception v0

    .line 508
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "TLS setup failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static unknownSourcesEnabled(Landroid/content/Context;)Z
    .registers 4

    .line 420
    const/4 v0, 0x1

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "install_non_market_apps"

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_11

    if-eqz p0, :cond_f

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    return v0

    .line 422
    :catchall_11
    move-exception p0

    .line 423
    return v0
.end method

.method static validateApk(Landroid/content/Context;Ljava/io/File;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 366
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 367
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    const/16 v1, 0x40

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    .line 369
    if-eqz p1, :cond_47

    .line 372
    const-string v2, "git.shin.rakuyomi_bridge.headless"

    iget-object v3, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3f

    .line 375
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 377
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    iget-object v0, p1, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/RakuBridge;->sameSignatures([Landroid/content/pm/Signature;[Landroid/content/pm/Signature;)Z

    move-result p0

    if-nez p0, :cond_3d

    iget-object p0, p1, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    .line 378
    invoke-static {p0}, Lde/telekom/epub/ui/manga/RakuBridge;->signedByUpstreamHelper([Landroid/content/pm/Signature;)Z

    move-result p0

    if-eqz p0, :cond_35

    goto :goto_3d

    .line 379
    :cond_35
    new-instance p0, Ljava/io/IOException;

    const-string p1, "The helper file is not signed with a trusted key. Use the Tolino helper build or the official RakuYomi Bridge helper."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 386
    :cond_3d
    :goto_3d
    nop

    .line 387
    return-void

    .line 373
    :cond_3f
    new-instance p0, Ljava/io/IOException;

    const-string p1, "The helper file has the wrong package name."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 370
    :cond_47
    new-instance p0, Ljava/io/IOException;

    const-string p1, "The helper file is not a valid app."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_4f
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_4f} :catch_69
    .catchall {:try_start_0 .. :try_end_4f} :catchall_4f

    .line 384
    :catchall_4f
    move-exception p0

    .line 385
    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Could not read helper file: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 382
    :catch_69
    move-exception p0

    .line 383
    throw p0
.end method
