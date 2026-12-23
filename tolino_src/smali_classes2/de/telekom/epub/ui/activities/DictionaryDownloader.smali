.class final Lde/telekom/epub/ui/activities/DictionaryDownloader;
.super Ljava/lang/Object;
.source "DictionaryDownloader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;,
        Lde/telekom/epub/ui/activities/DictionaryDownloader$Listener;
    }
.end annotation


# static fields
.field private static final GITLAB:Ljava/lang/String; = "https://gitlab.com/avsej/dicts-stardict-form-xdxf/raw/d636cc5e8d4a47e22ac7466f4af6d435a8a3f650/"

.field static final ITEMS:[Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;

.field private static final TAG:Ljava/lang/String; = "TOLINO_NATIVE"


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 51
    const/16 v0, 0x9

    new-array v0, v0, [Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;

    new-instance v1, Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;

    const-string v2, "108,121 words - 15 MB"

    const-string v3, "http://build.koreader.rocks/download/dict/gcide.tar.gz"

    const-string v4, "gcide"

    const-string v5, "English dictionary (GCIDE)"

    invoke-direct {v1, v4, v5, v2, v3}, Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v1, Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;

    const-string v2, "45,897 words"

    const-string v3, "https://gitlab.com/avsej/dicts-stardict-form-xdxf/raw/d636cc5e8d4a47e22ac7466f4af6d435a8a3f650/002c/stardict-comn_sdict05_eng_eng_main-2.4.2.tar.gz"

    const-string v4, "en-en"

    const-string v5, "English explanatory dictionary"

    invoke-direct {v1, v4, v5, v2, v3}, Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    new-instance v1, Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;

    const-string v2, "128,707 words"

    const-string v3, "https://gitlab.com/avsej/dicts-stardict-form-xdxf/raw/d636cc5e8d4a47e22ac7466f4af6d435a8a3f650/002d/stardict-comn_sdict_axm05_English_German-2.4.2.tar.gz"

    const-string v4, "en-de"

    const-string v5, "English-German dictionary"

    invoke-direct {v1, v4, v5, v2, v3}, Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    new-instance v1, Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;

    const-string v2, "96,803 words"

    const-string v3, "https://gitlab.com/avsej/dicts-stardict-form-xdxf/raw/d636cc5e8d4a47e22ac7466f4af6d435a8a3f650/002c/stardict-comn_sdict05_german-english-2.4.2.tar.gz"

    const-string v4, "de-en"

    const-string v5, "German-English dictionary"

    invoke-direct {v1, v4, v5, v2, v3}, Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x3

    aput-object v1, v0, v2

    new-instance v1, Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;

    const-string v2, "22,527 words"

    const-string v3, "https://gitlab.com/avsej/dicts-stardict-form-xdxf/raw/d636cc5e8d4a47e22ac7466f4af6d435a8a3f650/002c/stardict-comn_sdict05_eng-spa-2.4.2.tar.gz"

    const-string v4, "en-es"

    const-string v5, "English-Spanish dictionary"

    invoke-direct {v1, v4, v5, v2, v3}, Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x4

    aput-object v1, v0, v2

    new-instance v1, Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;

    const-string v2, "41,398 words"

    const-string v3, "https://gitlab.com/avsej/dicts-stardict-form-xdxf/raw/d636cc5e8d4a47e22ac7466f4af6d435a8a3f650/002c/stardict-comn_sdict05_french-english-2.4.2.tar.gz"

    const-string v4, "fr-en"

    const-string v5, "French-English dictionary"

    invoke-direct {v1, v4, v5, v2, v3}, Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x5

    aput-object v1, v0, v2

    new-instance v1, Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;

    const-string v2, "12,156 words"

    const-string v3, "https://gitlab.com/avsej/dicts-stardict-form-xdxf/raw/d636cc5e8d4a47e22ac7466f4af6d435a8a3f650/002c/stardict-comn_sdict05_italian-english-2.4.2.tar.gz"

    const-string v4, "it-en"

    const-string v5, "Italian-English dictionary"

    invoke-direct {v1, v4, v5, v2, v3}, Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x6

    aput-object v1, v0, v2

    new-instance v1, Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;

    const-string v2, "6,106 words"

    const-string v3, "https://gitlab.com/avsej/dicts-stardict-form-xdxf/raw/d636cc5e8d4a47e22ac7466f4af6d435a8a3f650/002c/stardict-comn_sdict05_portuguese-english-2.4.2.tar.gz"

    const-string v4, "pt-en"

    const-string v5, "Portuguese-English dictionary"

    invoke-direct {v1, v4, v5, v2, v3}, Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x7

    aput-object v1, v0, v2

    new-instance v1, Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;

    const-string v2, "18,244 words"

    const-string v3, "https://gitlab.com/avsej/dicts-stardict-form-xdxf/raw/d636cc5e8d4a47e22ac7466f4af6d435a8a3f650/002c/stardict-comn_sdict05_dutch-english-2.4.2.tar.gz"

    const-string v4, "nl-en"

    const-string v5, "Dutch-English dictionary"

    invoke-direct {v1, v4, v5, v2, v3}, Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x8

    aput-object v1, v0, v2

    sput-object v0, Lde/telekom/epub/ui/activities/DictionaryDownloader;->ITEMS:[Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;Ljava/io/File;Lde/telekom/epub/ui/activities/DictionaryDownloader$Listener;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 27
    invoke-static {p0, p1, p2}, Lde/telekom/epub/ui/activities/DictionaryDownloader;->downloadToFile(Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;Ljava/io/File;Lde/telekom/epub/ui/activities/DictionaryDownloader$Listener;)V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;Ljava/io/File;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 27
    invoke-static {p0, p1, p2}, Lde/telekom/epub/ui/activities/DictionaryDownloader;->installTarGz(Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;Ljava/io/File;Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$200(Ljava/lang/Throwable;)Ljava/lang/String;
    .registers 1

    .line 27
    invoke-static {p0}, Lde/telekom/epub/ui/activities/DictionaryDownloader;->friendly(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static copyEntry(Ljava/io/InputStream;Ljava/io/File;J)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 260
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 262
    const/16 p1, 0x4000

    :try_start_7
    new-array v1, p1, [B

    .line 263
    nop

    .line 264
    :goto_a
    const-wide/16 v2, 0x0

    cmp-long v4, p2, v2

    if-lez v4, :cond_2b

    .line 265
    int-to-long v2, p1

    invoke-static {v2, v3, p2, p3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v3, v2

    .line 266
    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v3

    .line 267
    if-lez v3, :cond_23

    .line 268
    invoke-virtual {v0, v1, v2, v3}, Ljava/io/FileOutputStream;->write([BII)V

    .line 269
    int-to-long v2, v3

    sub-long/2addr p2, v2

    .line 270
    goto :goto_a

    .line 267
    :cond_23
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Truncated archive"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 271
    :cond_2b
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->flush()V
    :try_end_2e
    .catchall {:try_start_7 .. :try_end_2e} :catchall_35

    .line 273
    :try_start_2e
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_31
    .catch Ljava/io/IOException; {:try_start_2e .. :try_end_31} :catch_32

    goto :goto_34

    :catch_32
    move-exception p0

    .line 274
    nop

    .line 275
    :goto_34
    return-void

    .line 273
    :catchall_35
    move-exception p0

    :try_start_36
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_39
    .catch Ljava/io/IOException; {:try_start_36 .. :try_end_39} :catch_3a

    goto :goto_3b

    :catch_3a
    move-exception p1

    .line 274
    :goto_3b
    goto :goto_3d

    :goto_3c
    throw p0

    :goto_3d
    goto :goto_3c
.end method

.method private static cstr([BII)Ljava/lang/String;
    .registers 5

    .line 303
    nop

    .line 304
    array-length v0, p0

    add-int/2addr p2, p1

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    move v0, p1

    .line 305
    :goto_8
    if-ge v0, p2, :cond_11

    aget-byte v1, p0, v0

    if-eqz v1, :cond_11

    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 307
    :cond_11
    :try_start_11
    new-instance p2, Ljava/lang/String;

    sub-int/2addr v0, p1

    const-string v1, "UTF-8"

    invoke-direct {p2, p0, p1, v0, v1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    :try_end_19
    .catchall {:try_start_11 .. :try_end_19} :catchall_1a

    return-object p2

    .line 308
    :catchall_1a
    move-exception p0

    .line 309
    const-string p0, ""

    return-object p0
.end method

.method static download(Landroid/content/Context;Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;Lde/telekom/epub/ui/activities/DictionaryDownloader$Listener;)V
    .registers 6

    .line 85
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 86
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 87
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lde/telekom/epub/ui/activities/DictionaryDownloader$1;

    invoke-direct {v2, p0, p1, v0, p2}, Lde/telekom/epub/ui/activities/DictionaryDownloader$1;-><init>(Landroid/content/Context;Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;Landroid/os/Handler;Lde/telekom/epub/ui/activities/DictionaryDownloader$Listener;)V

    const-string p0, "dict-download"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 125
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 126
    return-void
.end method

.method private static downloadToFile(Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;Ljava/io/File;Lde/telekom/epub/ui/activities/DictionaryDownloader$Listener;)V
    .registers 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 129
    move-object/from16 v0, p0

    iget-object v0, v0, Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;->url:Ljava/lang/String;

    .line 130
    nop

    .line 131
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_7
    const/4 v3, 0x5

    const/4 v4, 0x0

    if-ge v2, v3, :cond_94

    .line 132
    new-instance v3, Ljava/net/URL;

    invoke-direct {v3, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 133
    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 134
    instance-of v5, v0, Ljavax/net/ssl/HttpsURLConnection;

    if-eqz v5, :cond_24

    .line 135
    move-object v5, v0

    check-cast v5, Ljavax/net/ssl/HttpsURLConnection;

    invoke-static {}, Lde/telekom/epub/ui/activities/TranslateClient;->tls12Factory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    .line 137
    :cond_24
    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 138
    const/16 v5, 0x3a98

    invoke-virtual {v0, v5}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 139
    const/16 v5, 0x7530

    invoke-virtual {v0, v5}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 140
    const-string v5, "User-Agent"

    const-string v6, "Mozilla/5.0 (Linux; Android 4.4.2)"

    invoke-virtual {v0, v5, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 141
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v5

    .line 142
    const/16 v6, 0x12d

    if-eq v5, v6, :cond_70

    const/16 v6, 0x12e

    if-eq v5, v6, :cond_70

    const/16 v6, 0x12f

    if-eq v5, v6, :cond_70

    const/16 v6, 0x133

    if-eq v5, v6, :cond_70

    const/16 v6, 0x134

    if-ne v5, v6, :cond_51

    goto :goto_70

    .line 150
    :cond_51
    const/16 v2, 0xc8

    if-ne v5, v2, :cond_57

    move-object v2, v0

    goto :goto_95

    :cond_57
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HTTP "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 143
    :cond_70
    :goto_70
    const-string v4, "Location"

    invoke-virtual {v0, v4}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 144
    :try_start_76
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_79
    .catchall {:try_start_76 .. :try_end_79} :catchall_7a

    goto :goto_7b

    :catchall_7a
    move-exception v0

    .line 145
    :goto_7b
    nop

    .line 146
    if-eqz v4, :cond_8c

    .line 147
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, v3, v4}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v0

    .line 148
    nop

    .line 131
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_7

    .line 146
    :cond_8c
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Bad redirect"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 131
    :cond_94
    move-object v2, v4

    .line 153
    :goto_95
    if-eqz v2, :cond_12e

    .line 154
    nop

    .line 155
    nop

    .line 157
    :try_start_99
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v0

    int-to-long v5, v0

    .line 158
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3
    :try_end_a2
    .catchall {:try_start_99 .. :try_end_a2} :catchall_115

    .line 159
    :try_start_a2
    new-instance v7, Ljava/io/FileOutputStream;

    move-object/from16 v8, p1

    invoke-direct {v7, v8}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_a9
    .catchall {:try_start_a2 .. :try_end_a9} :catchall_110

    .line 160
    const/16 v0, 0x4000

    :try_start_ab
    new-array v0, v0, [B

    .line 161
    nop

    .line 162
    nop

    .line 163
    const-wide/16 v8, 0x0

    const/4 v4, -0x2

    move-wide v10, v8

    move-wide v12, v10

    .line 165
    :goto_b4
    invoke-virtual {v3, v0}, Ljava/io/InputStream;->read([B)I

    move-result v14

    if-lez v14, :cond_f6

    .line 166
    invoke-virtual {v7, v0, v1, v14}, Ljava/io/FileOutputStream;->write([BII)V

    .line 167
    int-to-long v14, v14

    add-long/2addr v10, v14

    .line 168
    nop

    .line 169
    cmp-long v14, v5, v8

    if-lez v14, :cond_d0

    const-wide/16 v14, 0x64

    mul-long v16, v10, v14

    div-long v8, v16, v5

    invoke-static {v14, v15, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    long-to-int v9, v8

    goto :goto_d1

    :cond_d0
    const/4 v9, -0x1

    .line 170
    :goto_d1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    .line 171
    if-eq v9, v4, :cond_f1

    sub-long v16, v14, v12

    const-wide/16 v18, 0x12c

    cmp-long v8, v16, v18

    if-gtz v8, :cond_e7

    const/16 v8, 0x64

    if-ne v9, v8, :cond_e4

    goto :goto_e7

    :cond_e4
    move-object/from16 v8, p2

    goto :goto_f3

    .line 172
    :cond_e7
    :goto_e7
    nop

    .line 173
    nop

    .line 174
    move-object/from16 v8, p2

    invoke-interface {v8, v9}, Lde/telekom/epub/ui/activities/DictionaryDownloader$Listener;->onProgress(I)V

    move v4, v9

    move-wide v12, v14

    goto :goto_f3

    .line 171
    :cond_f1
    move-object/from16 v8, p2

    .line 176
    :goto_f3
    const-wide/16 v8, 0x0

    goto :goto_b4

    .line 177
    :cond_f6
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->flush()V
    :try_end_f9
    .catchall {:try_start_ab .. :try_end_f9} :catchall_10d

    .line 179
    if-eqz v3, :cond_100

    :try_start_fb
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_fe
    .catch Ljava/io/IOException; {:try_start_fb .. :try_end_fe} :catch_ff

    goto :goto_100

    :catch_ff
    move-exception v0

    .line 180
    :cond_100
    :goto_100
    :try_start_100
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V
    :try_end_103
    .catch Ljava/io/IOException; {:try_start_100 .. :try_end_103} :catch_104

    goto :goto_105

    :catch_104
    move-exception v0

    .line 181
    :goto_105
    if-eqz v2, :cond_10c

    :try_start_107
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_10a
    .catchall {:try_start_107 .. :try_end_10a} :catchall_10b

    goto :goto_10c

    :catchall_10b
    move-exception v0

    .line 183
    :cond_10c
    :goto_10c
    return-void

    .line 179
    :catchall_10d
    move-exception v0

    move-object v1, v0

    goto :goto_113

    :catchall_110
    move-exception v0

    move-object v1, v0

    move-object v7, v4

    :goto_113
    move-object v4, v3

    goto :goto_118

    :catchall_115
    move-exception v0

    move-object v1, v0

    move-object v7, v4

    :goto_118
    if-eqz v4, :cond_11f

    :try_start_11a
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_11d
    .catch Ljava/io/IOException; {:try_start_11a .. :try_end_11d} :catch_11e

    goto :goto_11f

    :catch_11e
    move-exception v0

    .line 180
    :cond_11f
    :goto_11f
    if-eqz v7, :cond_126

    :try_start_121
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V
    :try_end_124
    .catch Ljava/io/IOException; {:try_start_121 .. :try_end_124} :catch_125

    goto :goto_126

    :catch_125
    move-exception v0

    .line 181
    :cond_126
    :goto_126
    if-eqz v2, :cond_12d

    :try_start_128
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_12b
    .catchall {:try_start_128 .. :try_end_12b} :catchall_12c

    goto :goto_12d

    :catchall_12c
    move-exception v0

    .line 182
    :cond_12d
    :goto_12d
    throw v1

    .line 153
    :cond_12e
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Too many redirects"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_137

    :goto_136
    throw v0

    :goto_137
    goto :goto_136
.end method

.method private static friendly(Ljava/lang/Throwable;)Ljava/lang/String;
    .registers 4

    .line 329
    instance-of v0, p0, Ljava/net/UnknownHostException;

    if-nez v0, :cond_54

    instance-of v0, p0, Ljava/net/ConnectException;

    if-nez v0, :cond_54

    instance-of v0, p0, Ljava/net/SocketTimeoutException;

    if-eqz v0, :cond_d

    goto :goto_54

    .line 332
    :cond_d
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 333
    if-eqz v0, :cond_35

    const-string v1, "HTTP "

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_35

    .line 334
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Server error ("

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "). Try again later."

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 336
    :cond_35
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz v0, :cond_43

    goto :goto_4b

    :cond_43
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    :goto_4b
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 330
    :cond_54
    :goto_54
    const-string p0, "No internet connection. Turn on Wi-Fi and try again."

    return-object p0
.end method

.method private static installTarGz(Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;Ljava/io/File;Ljava/util/List;)V
    .registers 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 186
    invoke-static {}, Lde/telekom/epub/ui/activities/DictionaryStore;->dictDir()Ljava/io/File;

    move-result-object v1

    .line 187
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_2e

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_2e

    :cond_11
    new-instance v0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Cannot create "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 188
    :cond_2e
    :goto_2e
    move-object/from16 v0, p0

    iget-object v2, v0, Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;->id:Ljava/lang/String;

    .line 189
    nop

    .line 190
    nop

    .line 191
    nop

    .line 192
    nop

    .line 193
    nop

    .line 194
    new-instance v3, Ljava/util/zip/GZIPInputStream;

    new-instance v0, Ljava/io/BufferedInputStream;

    new-instance v4, Ljava/io/FileInputStream;

    move-object/from16 v5, p1

    invoke-direct {v4, v5}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v3, v0}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    .line 196
    const/16 v0, 0x200

    :try_start_4a
    new-array v4, v0, [B

    .line 197
    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    .line 198
    :goto_53
    invoke-static {v3, v4, v6, v0}, Lde/telekom/epub/ui/activities/DictionaryDownloader;->readFully(Ljava/io/InputStream;[BII)Z

    move-result v13
    :try_end_57
    .catchall {:try_start_4a .. :try_end_57} :catchall_217

    const-string v14, ".syn"

    const-string v15, ".dict"

    const-string v5, ".dict.dz"

    if-eqz v13, :cond_1a9

    .line 199
    nop

    .line 200
    const/4 v13, 0x0

    :goto_61
    const/16 v16, 0x1

    if-ge v13, v0, :cond_6e

    .line 201
    :try_start_65
    aget-byte v17, v4, v13

    if-eqz v17, :cond_6b

    const/4 v13, 0x0

    goto :goto_6f

    .line 200
    :cond_6b
    add-int/lit8 v13, v13, 0x1

    goto :goto_61

    :cond_6e
    const/4 v13, 0x1

    .line 203
    :goto_6f
    if-eqz v13, :cond_77

    move/from16 v19, v10

    move/from16 v18, v11

    goto/16 :goto_1ad

    .line 204
    :cond_77
    const/16 v13, 0x64

    invoke-static {v4, v6, v13}, Lde/telekom/epub/ui/activities/DictionaryDownloader;->cstr([BII)Ljava/lang/String;

    move-result-object v13

    .line 205
    const/16 v0, 0x159

    const/16 v6, 0x9b

    invoke-static {v4, v0, v6}, Lde/telekom/epub/ui/activities/DictionaryDownloader;->cstr([BII)Ljava/lang/String;

    move-result-object v0

    .line 206
    const/16 v6, 0x7c

    move/from16 v18, v11

    const/16 v11, 0xc

    move/from16 v19, v10

    invoke-static {v4, v6, v11}, Lde/telekom/epub/ui/activities/DictionaryDownloader;->parseOctal([BII)J

    move-result-wide v10

    .line 207
    const/16 v6, 0x9c

    aget-byte v6, v4, v6

    and-int/lit16 v6, v6, 0xff

    int-to-char v6, v6

    .line 208
    move-object/from16 v20, v4

    const/16 v4, 0x4c

    if-ne v6, v4, :cond_c4

    .line 209
    const-wide/32 v4, 0x10000

    invoke-static {v10, v11, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v0, v4

    new-array v4, v0, [B

    .line 210
    const/4 v5, 0x0

    invoke-static {v3, v4, v5, v0}, Lde/telekom/epub/ui/activities/DictionaryDownloader;->readFully(Ljava/io/InputStream;[BII)Z

    .line 211
    int-to-long v5, v0

    sub-long v5, v10, v5

    invoke-static {v3, v5, v6}, Lde/telekom/epub/ui/activities/DictionaryDownloader;->skipBytes(Ljava/io/InputStream;J)V

    .line 212
    invoke-static {v3, v10, v11}, Lde/telekom/epub/ui/activities/DictionaryDownloader;->skipPadding(Ljava/io/InputStream;J)V

    .line 213
    const/4 v5, 0x0

    invoke-static {v4, v5, v0}, Lde/telekom/epub/ui/activities/DictionaryDownloader;->cstr([BII)Ljava/lang/String;

    move-result-object v12

    .line 214
    move/from16 v11, v18

    move/from16 v10, v19

    move-object/from16 v4, v20

    const/16 v0, 0x200

    const/4 v6, 0x0

    goto :goto_53

    .line 216
    :cond_c4
    const/4 v4, 0x0

    const/16 v4, 0x78

    if-eq v6, v4, :cond_196

    const/16 v4, 0x67

    if-eq v6, v4, :cond_196

    const/16 v4, 0x4b

    if-ne v6, v4, :cond_d5

    move-object/from16 v13, p2

    goto/16 :goto_198

    .line 221
    :cond_d5
    if-eqz v6, :cond_de

    const/16 v4, 0x30

    if-ne v6, v4, :cond_dc

    goto :goto_de

    :cond_dc
    const/4 v4, 0x0

    goto :goto_df

    :cond_de
    :goto_de
    const/4 v4, 0x1

    .line 222
    :goto_df
    if-eqz v12, :cond_e2

    :goto_e1
    goto :goto_101

    :cond_e2
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_100

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "/"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    goto :goto_e1

    :cond_100
    move-object v12, v13

    .line 223
    :goto_101
    nop

    .line 224
    nop

    .line 225
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v12, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0
    :try_end_109
    .catchall {:try_start_65 .. :try_end_109} :catchall_217

    .line 226
    const-string v6, ".idx"

    const-string v12, ".ifo"

    if-eqz v4, :cond_137

    .line 227
    :try_start_10f
    invoke-virtual {v0, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_117

    move-object v0, v5

    goto :goto_138

    .line 228
    :cond_117
    invoke-virtual {v0, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_11f

    move-object v0, v12

    goto :goto_138

    .line 229
    :cond_11f
    invoke-virtual {v0, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_127

    move-object v0, v6

    goto :goto_138

    .line 230
    :cond_127
    invoke-virtual {v0, v15}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_12f

    move-object v0, v15

    goto :goto_138

    .line 231
    :cond_12f
    invoke-virtual {v0, v14}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_137

    move-object v0, v14

    goto :goto_138

    .line 233
    :cond_137
    const/4 v0, 0x0

    :goto_138
    if-nez v0, :cond_140

    .line 234
    invoke-static {v3, v10, v11}, Lde/telekom/epub/ui/activities/DictionaryDownloader;->skipBytes(Ljava/io/InputStream;J)V

    move-object/from16 v13, p2

    goto :goto_187

    .line 236
    :cond_140
    new-instance v4, Ljava/io/File;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v4, v1, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 237
    invoke-static {v3, v4, v10, v11}, Lde/telekom/epub/ui/activities/DictionaryDownloader;->copyEntry(Ljava/io/InputStream;Ljava/io/File;J)V

    .line 238
    move-object/from16 v13, p2

    invoke-interface {v13, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 239
    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_166

    const/4 v7, 0x1

    goto :goto_187

    .line 240
    :cond_166
    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_16e

    const/4 v8, 0x1

    goto :goto_187

    .line 241
    :cond_16e
    invoke-virtual {v15, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_176

    const/4 v9, 0x1

    goto :goto_187

    .line 242
    :cond_176
    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_17f

    const/16 v19, 0x1

    goto :goto_187

    .line 243
    :cond_17f
    invoke-virtual {v14, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_187

    const/16 v18, 0x1

    .line 245
    :cond_187
    :goto_187
    invoke-static {v3, v10, v11}, Lde/telekom/epub/ui/activities/DictionaryDownloader;->skipPadding(Ljava/io/InputStream;J)V

    .line 246
    move/from16 v11, v18

    move/from16 v10, v19

    move-object/from16 v4, v20

    const/16 v0, 0x200

    const/4 v6, 0x0

    const/4 v12, 0x0

    goto/16 :goto_53

    .line 216
    :cond_196
    move-object/from16 v13, p2

    .line 217
    :goto_198
    invoke-static {v3, v10, v11}, Lde/telekom/epub/ui/activities/DictionaryDownloader;->skipBytes(Ljava/io/InputStream;J)V

    .line 218
    invoke-static {v3, v10, v11}, Lde/telekom/epub/ui/activities/DictionaryDownloader;->skipPadding(Ljava/io/InputStream;J)V
    :try_end_19e
    .catchall {:try_start_10f .. :try_end_19e} :catchall_217

    .line 219
    move/from16 v11, v18

    move/from16 v10, v19

    move-object/from16 v4, v20

    const/16 v0, 0x200

    const/4 v6, 0x0

    goto/16 :goto_53

    .line 198
    :cond_1a9
    move/from16 v19, v10

    move/from16 v18, v11

    .line 248
    :goto_1ad
    :try_start_1ad
    invoke-virtual {v3}, Ljava/util/zip/GZIPInputStream;->close()V
    :try_end_1b0
    .catch Ljava/io/IOException; {:try_start_1ad .. :try_end_1b0} :catch_1b1

    goto :goto_1b3

    :catch_1b1
    move-exception v0

    .line 249
    nop

    .line 250
    :goto_1b3
    if-eqz v7, :cond_20f

    if-eqz v8, :cond_20f

    if-nez v9, :cond_1bb

    if-eqz v19, :cond_20f

    .line 253
    :cond_1bb
    if-eqz v19, :cond_1d7

    new-instance v0, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    goto :goto_1f0

    .line 254
    :cond_1d7
    new-instance v0, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 255
    :goto_1f0
    if-nez v18, :cond_20b

    new-instance v0, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 256
    :cond_20b
    invoke-static {}, Lde/telekom/epub/ui/activities/DictionaryStore;->closeAll()V

    .line 257
    return-void

    .line 251
    :cond_20f
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Archive has no StarDict dictionary"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 248
    :catchall_217
    move-exception v0

    move-object v1, v0

    :try_start_219
    invoke-virtual {v3}, Ljava/util/zip/GZIPInputStream;->close()V
    :try_end_21c
    .catch Ljava/io/IOException; {:try_start_219 .. :try_end_21c} :catch_21d

    goto :goto_21e

    :catch_21d
    move-exception v0

    .line 249
    :goto_21e
    goto :goto_220

    :goto_21f
    throw v1

    :goto_220
    goto :goto_21f
.end method

.method static isInstalled(Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;)Z
    .registers 7

    .line 75
    invoke-static {}, Lde/telekom/epub/ui/activities/DictionaryStore;->dictDir()Ljava/io/File;

    move-result-object v0

    .line 76
    iget-object p0, p0, Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;->id:Ljava/lang/String;

    .line 77
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".ifo"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 78
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".idx"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 79
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".dict"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 80
    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v5, ".dict.dz"

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v4, v0, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 81
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_80

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_80

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result p0

    if-nez p0, :cond_7e

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_80

    :cond_7e
    const/4 p0, 0x1

    goto :goto_81

    :cond_80
    const/4 p0, 0x0

    :goto_81
    return p0
.end method

.method private static parseOctal([BII)J
    .registers 10

    .line 314
    nop

    .line 315
    array-length v0, p0

    add-int/2addr p2, p1

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 316
    const-wide/16 v0, 0x0

    move v2, p1

    move-wide v3, v0

    :goto_b
    if-ge v2, p2, :cond_34

    .line 317
    aget-byte v5, p0, v2

    and-int/lit16 v5, v5, 0xff

    .line 318
    if-eqz v5, :cond_28

    const/16 v6, 0x20

    if-ne v5, v6, :cond_18

    goto :goto_28

    .line 322
    :cond_18
    const/16 v6, 0x30

    if-lt v5, v6, :cond_34

    const/16 v6, 0x37

    if-le v5, v6, :cond_21

    goto :goto_34

    .line 323
    :cond_21
    const/4 v6, 0x3

    shl-long/2addr v3, v6

    add-int/lit8 v5, v5, -0x30

    int-to-long v5, v5

    or-long/2addr v3, v5

    goto :goto_31

    .line 319
    :cond_28
    :goto_28
    cmp-long v5, v3, v0

    if-nez v5, :cond_34

    add-int/lit8 v5, p1, 0x1

    if-le v2, v5, :cond_31

    goto :goto_34

    .line 316
    :cond_31
    :goto_31
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 325
    :cond_34
    :goto_34
    return-wide v3
.end method

.method private static readFully(Ljava/io/InputStream;[BII)Z
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 278
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 279
    :goto_2
    const/4 v2, 0x1

    if-ge v1, p3, :cond_17

    .line 280
    add-int v3, p2, v1

    sub-int v4, p3, v1

    invoke-virtual {p0, p1, v3, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v3

    .line 281
    if-gtz v3, :cond_15

    if-lez v1, :cond_14

    if-ne v1, p3, :cond_14

    const/4 v0, 0x1

    :cond_14
    return v0

    .line 282
    :cond_15
    add-int/2addr v1, v3

    .line 283
    goto :goto_2

    .line 284
    :cond_17
    return v2
.end method

.method private static skipBytes(Ljava/io/InputStream;J)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 288
    const/16 v0, 0x2000

    new-array v1, v0, [B

    .line 289
    nop

    .line 290
    :goto_5
    const-wide/16 v2, 0x0

    cmp-long v4, p1, v2

    if-lez v4, :cond_1c

    .line 291
    int-to-long v2, v0

    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v3, v2

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    .line 292
    if-gtz v2, :cond_19

    return-void

    .line 293
    :cond_19
    int-to-long v2, v2

    sub-long/2addr p1, v2

    .line 294
    goto :goto_5

    .line 295
    :cond_1c
    return-void
.end method

.method private static skipPadding(Ljava/io/InputStream;J)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 298
    const-wide/16 v0, 0x200

    rem-long/2addr p1, v0

    .line 299
    const-wide/16 v2, 0x0

    cmp-long v4, p1, v2

    if-eqz v4, :cond_d

    sub-long/2addr v0, p1

    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/activities/DictionaryDownloader;->skipBytes(Ljava/io/InputStream;J)V

    .line 300
    :cond_d
    return-void
.end method
