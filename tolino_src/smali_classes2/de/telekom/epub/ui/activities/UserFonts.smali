.class final Lde/telekom/epub/ui/activities/UserFonts;
.super Ljava/lang/Object;
.source "UserFonts.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/UserFonts$Entry;
    }
.end annotation


# static fields
.field private static final ASSET_DIR:Ljava/lang/String; = "fonts"

.field private static final BUNDLED_FILES:[Ljava/lang/String;

.field static final DIR:Ljava/lang/String; = "/storage/sdcard1/Fonts"

.field private static final DIRS:[Ljava/lang/String;

.field private static final KEY_BUNDLED_VERSION:Ljava/lang/String; = "fonts_bundled_version"

.field private static final PREFS:Ljava/lang/String; = "native_reader_prefs"

.field private static final TAG:Ljava/lang/String; = "TOLINO_NATIVE"

.field private static bundledScanned:Z

.field private static cachedList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/activities/UserFonts$Entry;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 18

    .line 41
    const-string v0, "/storage/sdcard1/Fonts"

    const-string v1, "/sdcard/Fonts"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/UserFonts;->DIRS:[Ljava/lang/String;

    .line 50
    const-string v1, "AdobeCaslonPro/Caslon-Pro-Regular.otf"

    const-string v2, "Bookerly/Bookerly-Bold.ttf"

    const-string v3, "Bookerly/Bookerly-Italic.ttf"

    const-string v4, "Bookerly/Bookerly-Regular.ttf"

    const-string v5, "EBGaramond/EBGaramond-Bold.ttf"

    const-string v6, "EBGaramond/EBGaramond-Italic.ttf"

    const-string v7, "EBGaramond/EBGaramond-Regular.ttf"

    const-string v8, "Georgia/Georgia-Bold.ttf"

    const-string v9, "Georgia/Georgia-Italic.ttf"

    const-string v10, "Georgia/Georgia-Regular.ttf"

    const-string v11, "Literata/Literata-Bold.ttf"

    const-string v12, "Literata/Literata-Italic.ttf"

    const-string v13, "Literata/Literata-Regular.ttf"

    const-string v14, "Merriweather/Merriweather-Bold.otf"

    const-string v15, "Merriweather/Merriweather-Italic.otf"

    const-string v16, "Merriweather/Merriweather-Regular.otf"

    const-string v17, "Palatino/Palatino.ttf"

    filled-new-array/range {v1 .. v17}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/UserFonts;->BUNDLED_FILES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static bundledDir(Landroid/content/Context;)Ljava/io/File;
    .registers 3

    .line 77
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "fonts"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static clean(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 319
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 320
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 321
    const/4 v1, 0x0

    :goto_b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_23

    .line 322
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 323
    const/16 v3, 0x20

    if-lt v2, v3, :cond_20

    const/16 v3, 0x7f

    if-eq v2, v3, :cond_20

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 321
    :cond_20
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 325
    :cond_23
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static collectFonts(Ljava/io/File;Ljava/util/List;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;I)V"
        }
    .end annotation

    .line 161
    if-eqz p0, :cond_37

    const/4 v0, 0x4

    if-le p2, v0, :cond_6

    goto :goto_37

    .line 162
    :cond_6
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 163
    if-nez p0, :cond_d

    return-void

    .line 164
    :cond_d
    new-instance v0, Lde/telekom/epub/ui/activities/UserFonts$1;

    invoke-direct {v0}, Lde/telekom/epub/ui/activities/UserFonts$1;-><init>()V

    invoke-static {p0, v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 169
    const/4 v0, 0x0

    :goto_16
    array-length v1, p0

    if-ge v0, v1, :cond_36

    .line 170
    aget-object v1, p0, v0

    .line 171
    if-nez v1, :cond_1e

    goto :goto_33

    .line 172
    :cond_1e
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_2a

    .line 173
    add-int/lit8 v2, p2, 0x1

    invoke-static {v1, p1, v2}, Lde/telekom/epub/ui/activities/UserFonts;->collectFonts(Ljava/io/File;Ljava/util/List;I)V

    goto :goto_33

    .line 174
    :cond_2a
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_33

    .line 175
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 169
    :cond_33
    :goto_33
    add-int/lit8 v0, v0, 0x1

    goto :goto_16

    .line 178
    :cond_36
    return-void

    .line 161
    :cond_37
    :goto_37
    return-void
.end method

.method static ensureBundled(Landroid/content/Context;)V
    .registers 22

    .line 90
    move-object/from16 v1, p0

    const-string v2, "TOLINO_NATIVE"

    if-nez v1, :cond_7

    return-void

    .line 92
    :cond_7
    :try_start_7
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 93
    invoke-static/range {p0 .. p0}, Lde/telekom/epub/ui/activities/UserFonts;->versionCode(Landroid/content/Context;)I

    move-result v5

    .line 94
    invoke-static/range {p0 .. p0}, Lde/telekom/epub/ui/activities/UserFonts;->bundledDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v6
    :try_end_13
    .catchall {:try_start_7 .. :try_end_13} :catchall_173

    .line 95
    const-string v7, "fonts_bundled_version"

    const-string v8, "native_reader_prefs"

    const/4 v9, 0x0

    if-lez v5, :cond_2e

    .line 97
    :try_start_1a
    invoke-virtual {v1, v8, v9}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 98
    const/4 v10, -0x1

    invoke-interface {v0, v7, v10}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v5, :cond_2d

    invoke-virtual {v6}, Ljava/io/File;->isDirectory()Z

    move-result v0
    :try_end_29
    .catchall {:try_start_1a .. :try_end_29} :catchall_2c

    if-eqz v0, :cond_2d

    .line 99
    return-void

    .line 101
    :catchall_2c
    move-exception v0

    :cond_2d
    nop

    .line 103
    :cond_2e
    :try_start_2e
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v10

    .line 104
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_3b

    invoke-virtual {v6}, Ljava/io/File;->mkdirs()Z

    .line 105
    :cond_3b
    nop

    .line 106
    nop

    .line 107
    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_40
    sget-object v0, Lde/telekom/epub/ui/activities/UserFonts;->BUNDLED_FILES:[Ljava/lang/String;

    array-length v14, v0

    if-ge v11, v14, :cond_12e

    .line 108
    aget-object v14, v0, v11

    .line 109
    const/16 v0, 0x2f

    invoke-virtual {v14, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 110
    if-gez v0, :cond_52

    const-string v15, ""

    goto :goto_56

    :cond_52
    invoke-virtual {v14, v9, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v15

    .line 111
    :goto_56
    if-gez v0, :cond_5a

    move-object v0, v14

    goto :goto_60

    :cond_5a
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v14, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 112
    :goto_60
    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v16

    if-nez v16, :cond_68

    move-object v9, v6

    goto :goto_6d

    :cond_68
    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v6, v15}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 113
    :goto_6d
    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v15

    if-nez v15, :cond_76

    invoke-virtual {v9}, Ljava/io/File;->mkdirs()Z

    .line 114
    :cond_76
    new-instance v15, Ljava/io/File;

    invoke-direct {v15, v9, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 115
    invoke-virtual {v15}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_93

    invoke-virtual {v15}, Ljava/io/File;->length()J

    move-result-wide v17
    :try_end_85
    .catchall {:try_start_2e .. :try_end_85} :catchall_173

    const-wide/16 v19, 0x0

    cmp-long v0, v17, v19

    if-lez v0, :cond_93

    .line 116
    add-int/lit8 v13, v13, 0x1

    .line 117
    move-object/from16 v18, v6

    move-object/from16 v19, v10

    goto/16 :goto_114

    .line 119
    :cond_93
    nop

    .line 120
    nop

    .line 122
    :try_start_95
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "fonts/"

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v9
    :try_end_ac
    .catchall {:try_start_95 .. :try_end_ac} :catchall_ea

    .line 123
    move-object/from16 v18, v6

    :try_start_ae
    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v15}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_b3
    .catchall {:try_start_ae .. :try_end_b3} :catchall_e3

    .line 124
    const/16 v0, 0x4000

    :try_start_b5
    new-array v0, v0, [B

    .line 126
    :goto_b7
    invoke-virtual {v9, v0}, Ljava/io/InputStream;->read([B)I

    move-result v15
    :try_end_bb
    .catchall {:try_start_b5 .. :try_end_bb} :catchall_dc

    if-lez v15, :cond_c6

    move-object/from16 v19, v10

    const/4 v10, 0x0

    :try_start_c0
    invoke-virtual {v6, v0, v10, v15}, Ljava/io/FileOutputStream;->write([BII)V

    move-object/from16 v10, v19

    goto :goto_b7

    .line 127
    :cond_c6
    move-object/from16 v19, v10

    invoke-virtual {v6}, Ljava/io/FileOutputStream;->flush()V
    :try_end_cb
    .catchall {:try_start_c0 .. :try_end_cb} :catchall_da

    .line 128
    add-int/lit8 v12, v12, 0x1

    .line 132
    :try_start_cd
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_d0
    .catchall {:try_start_cd .. :try_end_d0} :catchall_d1

    goto :goto_d2

    :catchall_d1
    move-exception v0

    .line 133
    :goto_d2
    if-eqz v9, :cond_114

    :try_start_d4
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V
    :try_end_d7
    .catchall {:try_start_d4 .. :try_end_d7} :catchall_d8

    goto :goto_114

    :catchall_d8
    move-exception v0

    .line 134
    goto :goto_114

    .line 129
    :catchall_da
    move-exception v0

    goto :goto_df

    :catchall_dc
    move-exception v0

    move-object/from16 v19, v10

    :goto_df
    move-object/from16 v17, v9

    move-object v9, v6

    goto :goto_f2

    :catchall_e3
    move-exception v0

    move-object/from16 v19, v10

    move-object/from16 v17, v9

    const/4 v9, 0x0

    goto :goto_f2

    :catchall_ea
    move-exception v0

    move-object/from16 v18, v6

    move-object/from16 v19, v10

    const/4 v9, 0x0

    const/16 v17, 0x0

    .line 130
    :goto_f2
    :try_start_f2
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "copy bundled font failed: "

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_108
    .catchall {:try_start_f2 .. :try_end_108} :catchall_11d

    .line 132
    if-eqz v9, :cond_10f

    :try_start_10a
    invoke-virtual {v9}, Ljava/io/FileOutputStream;->close()V
    :try_end_10d
    .catchall {:try_start_10a .. :try_end_10d} :catchall_10e

    goto :goto_10f

    :catchall_10e
    move-exception v0

    .line 133
    :cond_10f
    :goto_10f
    if-eqz v17, :cond_114

    :try_start_111
    invoke-virtual/range {v17 .. v17}, Ljava/io/InputStream;->close()V
    :try_end_114
    .catchall {:try_start_111 .. :try_end_114} :catchall_d8

    .line 107
    :cond_114
    :goto_114
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v6, v18

    move-object/from16 v10, v19

    const/4 v9, 0x0

    goto/16 :goto_40

    .line 132
    :catchall_11d
    move-exception v0

    move-object v1, v0

    if-eqz v9, :cond_126

    :try_start_121
    invoke-virtual {v9}, Ljava/io/FileOutputStream;->close()V
    :try_end_124
    .catchall {:try_start_121 .. :try_end_124} :catchall_125

    goto :goto_126

    :catchall_125
    move-exception v0

    .line 133
    :cond_126
    :goto_126
    if-eqz v17, :cond_12d

    :try_start_128
    invoke-virtual/range {v17 .. v17}, Ljava/io/InputStream;->close()V
    :try_end_12b
    .catchall {:try_start_128 .. :try_end_12b} :catchall_12c

    goto :goto_12d

    :catchall_12c
    move-exception v0

    .line 134
    :cond_12d
    :goto_12d
    :try_start_12d
    throw v1
    :try_end_12e
    .catchall {:try_start_12d .. :try_end_12e} :catchall_173

    .line 136
    :cond_12e
    if-lez v5, :cond_143

    .line 138
    const/4 v6, 0x0

    :try_start_131
    invoke-virtual {v1, v8, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 139
    invoke-interface {v0, v7, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_140
    .catchall {:try_start_131 .. :try_end_140} :catchall_141

    goto :goto_142

    .line 140
    :catchall_141
    move-exception v0

    :goto_142
    nop

    .line 142
    :cond_143
    :try_start_143
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "bundled fonts copied="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " skipped="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ms="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 143
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v3

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 142
    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_172
    .catchall {:try_start_143 .. :try_end_172} :catchall_173

    .line 146
    goto :goto_179

    .line 144
    :catchall_173
    move-exception v0

    .line 145
    const-string v1, "extract bundled fonts failed"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 147
    :goto_179
    return-void
.end method

.method static ensureDir()Ljava/io/File;
    .registers 3

    .line 150
    const/4 v0, 0x0

    :goto_1
    sget-object v1, Lde/telekom/epub/ui/activities/UserFonts;->DIRS:[Ljava/lang/String;

    array-length v2, v1

    if-ge v0, v2, :cond_23

    .line 151
    new-instance v2, Ljava/io/File;

    aget-object v1, v1, v0

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 153
    :try_start_d
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_18

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z
    :try_end_16
    .catchall {:try_start_d .. :try_end_16} :catchall_17

    goto :goto_18

    .line 154
    :catchall_17
    move-exception v1

    :cond_18
    :goto_18
    nop

    .line 155
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_20

    return-object v2

    .line 150
    :cond_20
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 157
    :cond_23
    new-instance v0, Ljava/io/File;

    const-string v1, "/storage/sdcard1/Fonts"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method static familyName(Ljava/io/File;)Ljava/lang/String;
    .registers 23

    .line 242
    nop

    .line 244
    const/4 v1, 0x0

    :try_start_2
    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v0, "r"

    move-object/from16 v3, p0

    invoke-direct {v2, v3, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_b
    .catchall {:try_start_2 .. :try_end_b} :catchall_1bf

    .line 245
    :try_start_b
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v3
    :try_end_f
    .catchall {:try_start_b .. :try_end_f} :catchall_1bc

    const-wide/16 v5, 0xc

    cmp-long v0, v3, v5

    if-gez v0, :cond_1c

    .line 307
    nop

    .line 308
    :try_start_16
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_19
    .catchall {:try_start_16 .. :try_end_19} :catchall_1a

    goto :goto_1b

    :catchall_1a
    move-exception v0

    .line 245
    :goto_1b
    return-object v1

    .line 246
    :cond_1c
    const-wide/16 v3, 0x0

    :try_start_1e
    invoke-virtual {v2, v3, v4}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 247
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->readInt()I

    .line 248
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->readUnsignedShort()I

    move-result v0

    .line 249
    const/4 v5, 0x6

    invoke-virtual {v2, v5}, Ljava/io/RandomAccessFile;->skipBytes(I)I
    :try_end_2c
    .catchall {:try_start_1e .. :try_end_2c} :catchall_1bc

    .line 250
    nop

    .line 251
    nop

    .line 252
    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_30
    const/16 v7, 0xc

    const/4 v8, 0x3

    const/16 v9, 0x10

    const/16 v10, 0x8

    const/4 v11, 0x1

    if-ge v6, v0, :cond_6b

    .line 253
    :try_start_3a
    new-array v12, v9, [B

    .line 254
    invoke-virtual {v2, v12}, Ljava/io/RandomAccessFile;->read([B)I

    move-result v13

    if-eq v13, v9, :cond_43

    goto :goto_6b

    .line 255
    :cond_43
    aget-byte v13, v12, v5

    const/16 v14, 0x6e

    if-ne v13, v14, :cond_65

    aget-byte v13, v12, v11

    const/16 v14, 0x61

    if-ne v13, v14, :cond_65

    const/4 v13, 0x2

    aget-byte v13, v12, v13

    const/16 v14, 0x6d

    if-ne v13, v14, :cond_65

    aget-byte v13, v12, v8

    const/16 v14, 0x65

    if-ne v13, v14, :cond_65

    .line 256
    invoke-static {v12, v10}, Lde/telekom/epub/ui/activities/UserFonts;->readU32([BI)J

    move-result-wide v13

    .line 257
    invoke-static {v12, v7}, Lde/telekom/epub/ui/activities/UserFonts;->readU32([BI)J

    move-result-wide v15
    :try_end_64
    .catchall {:try_start_3a .. :try_end_64} :catchall_68

    .line 258
    goto :goto_6e

    .line 252
    :cond_65
    add-int/lit8 v6, v6, 0x1

    goto :goto_30

    .line 304
    :catchall_68
    move-exception v0

    goto/16 :goto_1c1

    .line 261
    :cond_6b
    :goto_6b
    const-wide/16 v13, -0x1

    move-wide v15, v13

    :goto_6e
    cmp-long v0, v13, v3

    if-ltz v0, :cond_1b3

    cmp-long v0, v15, v3

    if-lez v0, :cond_1b3

    add-long/2addr v15, v13

    :try_start_77
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v3

    cmp-long v0, v15, v3

    if-lez v0, :cond_82

    move-object v12, v2

    goto/16 :goto_1b4

    .line 262
    :cond_82
    invoke-virtual {v2, v13, v14}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 263
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->readUnsignedShort()I

    .line 264
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->readUnsignedShort()I

    move-result v0

    .line 265
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->readUnsignedShort()I

    move-result v3

    .line 266
    const/16 v4, 0x200

    invoke-static {v0, v4}, Ljava/lang/Math;->min(II)I

    move-result v6

    mul-int/lit8 v6, v6, 0xc

    new-array v6, v6, [B

    .line 267
    invoke-virtual {v2, v6}, Ljava/io/RandomAccessFile;->readFully([B)V
    :try_end_9d
    .catchall {:try_start_77 .. :try_end_9d} :catchall_1bc

    .line 268
    move-object v12, v2

    int-to-long v1, v3

    add-long/2addr v13, v1

    .line 269
    nop

    .line 270
    nop

    .line 271
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_a5
    if-ge v3, v0, :cond_1a2

    if-ge v3, v4, :cond_1a2

    .line 272
    mul-int/lit8 v15, v3, 0xc

    .line 273
    :try_start_ab
    aget-byte v5, v6, v15

    and-int/lit16 v5, v5, 0xff

    shl-int/2addr v5, v10

    add-int/lit8 v16, v15, 0x1

    aget-byte v7, v6, v16

    and-int/lit16 v7, v7, 0xff

    or-int/2addr v5, v7

    .line 274
    add-int/lit8 v7, v15, 0x2

    aget-byte v7, v6, v7

    and-int/lit16 v7, v7, 0xff

    shl-int/2addr v7, v10

    add-int/lit8 v16, v15, 0x3

    aget-byte v8, v6, v16

    and-int/lit16 v8, v8, 0xff

    or-int/2addr v7, v8

    .line 275
    add-int/lit8 v8, v15, 0x4

    aget-byte v8, v6, v8

    and-int/lit16 v8, v8, 0xff

    shl-int/2addr v8, v10

    add-int/lit8 v16, v15, 0x5

    aget-byte v4, v6, v16

    and-int/lit16 v4, v4, 0xff

    or-int/2addr v4, v8

    .line 276
    add-int/lit8 v8, v15, 0x6

    aget-byte v8, v6, v8

    and-int/lit16 v8, v8, 0xff

    shl-int/2addr v8, v10

    add-int/lit8 v16, v15, 0x7

    aget-byte v9, v6, v16

    and-int/lit16 v9, v9, 0xff

    or-int/2addr v8, v9

    .line 277
    add-int/lit8 v9, v15, 0x8

    aget-byte v9, v6, v9

    and-int/lit16 v9, v9, 0xff

    shl-int/2addr v9, v10

    add-int/lit8 v16, v15, 0x9

    aget-byte v11, v6, v16

    and-int/lit16 v11, v11, 0xff

    or-int/2addr v9, v11

    .line 278
    add-int/lit8 v11, v15, 0xa

    aget-byte v11, v6, v11

    and-int/lit16 v11, v11, 0xff

    shl-int/2addr v11, v10

    add-int/lit8 v15, v15, 0xb

    aget-byte v15, v6, v15

    and-int/lit16 v15, v15, 0xff

    or-int/2addr v11, v15

    .line 279
    const/4 v15, 0x1

    if-eq v8, v15, :cond_10e

    const/16 v15, 0x10

    if-eq v8, v15, :cond_10e

    move-wide/from16 v18, v13

    const/4 v5, 0x1

    const/16 v7, 0x10

    const/4 v10, 0x3

    const/16 v15, 0x200

    goto/16 :goto_190

    .line 280
    :cond_10e
    if-lez v9, :cond_188

    const/16 v15, 0x200

    if-le v9, v15, :cond_11c

    move-wide/from16 v18, v13

    const/4 v5, 0x1

    const/16 v7, 0x10

    const/4 v10, 0x3

    goto/16 :goto_190

    .line 281
    :cond_11c
    int-to-long v10, v11

    add-long/2addr v10, v13

    .line 282
    move-wide/from16 v18, v13

    int-to-long v13, v9

    add-long/2addr v13, v10

    invoke-virtual {v12}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v20

    cmp-long v17, v13, v20

    if-lez v17, :cond_130

    const/4 v5, 0x1

    const/16 v7, 0x10

    const/4 v10, 0x3

    goto/16 :goto_190

    .line 283
    :cond_130
    new-array v9, v9, [B

    .line 284
    invoke-virtual {v12, v10, v11}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 285
    invoke-virtual {v12, v9}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 287
    const/4 v10, 0x3

    if-eq v5, v10, :cond_146

    if-nez v5, :cond_13e

    goto :goto_146

    .line 290
    :cond_13e
    new-instance v10, Ljava/lang/String;

    const-string v11, "ISO-8859-1"

    invoke-direct {v10, v9, v11}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    goto :goto_151

    .line 288
    :cond_146
    :goto_146
    new-instance v10, Ljava/lang/String;

    const-string v11, "UTF-16BE"

    invoke-static {v11}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v11

    invoke-direct {v10, v9, v11}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 292
    :goto_151
    invoke-static {v10}, Lde/telekom/epub/ui/activities/UserFonts;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 293
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10
    :try_end_159
    .catchall {:try_start_ab .. :try_end_159} :catchall_19f

    if-eqz v10, :cond_160

    const/4 v5, 0x1

    const/16 v7, 0x10

    const/4 v10, 0x3

    goto :goto_190

    .line 294
    :cond_160
    const/4 v10, 0x3

    if-ne v5, v10, :cond_169

    const/16 v11, 0x409

    if-eq v4, v11, :cond_170

    if-eqz v4, :cond_170

    :cond_169
    const/4 v11, 0x1

    if-ne v5, v11, :cond_172

    if-eqz v4, :cond_170

    if-nez v7, :cond_172

    :cond_170
    const/4 v4, 0x1

    goto :goto_173

    :cond_172
    const/4 v4, 0x0

    .line 296
    :goto_173
    const/4 v5, 0x1

    if-ne v8, v5, :cond_17e

    .line 297
    if-eqz v2, :cond_17a

    if-eqz v4, :cond_17b

    :cond_17a
    move-object v2, v9

    :cond_17b
    const/16 v7, 0x10

    goto :goto_190

    .line 298
    :cond_17e
    const/16 v7, 0x10

    if-ne v8, v7, :cond_190

    .line 299
    if-eqz v1, :cond_186

    if-eqz v4, :cond_190

    :cond_186
    move-object v1, v9

    goto :goto_190

    .line 280
    :cond_188
    move-wide/from16 v18, v13

    const/4 v5, 0x1

    const/16 v7, 0x10

    const/4 v10, 0x3

    const/16 v15, 0x200

    .line 271
    :cond_190
    :goto_190
    add-int/lit8 v3, v3, 0x1

    move-wide/from16 v13, v18

    const/16 v4, 0x200

    const/4 v5, 0x0

    const/4 v8, 0x3

    const/16 v9, 0x10

    const/16 v10, 0x8

    const/4 v11, 0x1

    goto/16 :goto_a5

    .line 304
    :catchall_19f
    move-exception v0

    move-object v2, v12

    goto :goto_1c1

    .line 302
    :cond_1a2
    if-eqz v1, :cond_1ab

    .line 307
    nop

    .line 308
    :try_start_1a5
    invoke-virtual {v12}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1a8
    .catchall {:try_start_1a5 .. :try_end_1a8} :catchall_1a9

    goto :goto_1aa

    :catchall_1a9
    move-exception v0

    .line 302
    :goto_1aa
    return-object v1

    .line 303
    :cond_1ab
    nop

    .line 307
    nop

    .line 308
    :try_start_1ad
    invoke-virtual {v12}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1b0
    .catchall {:try_start_1ad .. :try_end_1b0} :catchall_1b1

    goto :goto_1b2

    :catchall_1b1
    move-exception v0

    .line 303
    :goto_1b2
    return-object v2

    .line 261
    :cond_1b3
    move-object v12, v2

    .line 307
    :goto_1b4
    nop

    .line 308
    :try_start_1b5
    invoke-virtual {v12}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1b8
    .catchall {:try_start_1b5 .. :try_end_1b8} :catchall_1b9

    goto :goto_1ba

    :catchall_1b9
    move-exception v0

    .line 261
    :goto_1ba
    const/4 v1, 0x0

    return-object v1

    .line 304
    :catchall_1bc
    move-exception v0

    move-object v12, v2

    goto :goto_1c1

    :catchall_1bf
    move-exception v0

    const/4 v2, 0x0

    .line 305
    :goto_1c1
    nop

    .line 307
    if-eqz v2, :cond_1c9

    .line 308
    :try_start_1c4
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1c7
    .catchall {:try_start_1c4 .. :try_end_1c7} :catchall_1c8

    goto :goto_1c9

    :catchall_1c8
    move-exception v0

    .line 305
    :cond_1c9
    :goto_1c9
    const/4 v1, 0x0

    return-object v1
.end method

.method static declared-synchronized list(Landroid/content/Context;)Ljava/util/List;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/activities/UserFonts$Entry;",
            ">;"
        }
    .end annotation

    const-class v0, Lde/telekom/epub/ui/activities/UserFonts;

    monitor-enter v0

    .line 181
    :try_start_3
    sget-object v1, Lde/telekom/epub/ui/activities/UserFonts;->cachedList:Ljava/util/List;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_130

    if-eqz v1, :cond_9

    monitor-exit v0

    return-object v1

    .line 182
    :cond_9
    :try_start_9
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V
    :try_end_e
    .catchall {:try_start_9 .. :try_end_e} :catchall_130

    .line 184
    :try_start_e
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 185
    nop

    .line 186
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_16
    sget-object v7, Lde/telekom/epub/ui/activities/UserFonts;->DIRS:[Ljava/lang/String;

    array-length v8, v7

    if-ge v6, v8, :cond_3a

    if-nez v5, :cond_3a

    .line 187
    new-instance v8, Ljava/io/File;

    aget-object v7, v7, v6

    invoke-direct {v8, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_24
    .catchall {:try_start_e .. :try_end_24} :catchall_126

    .line 189
    :try_start_24
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v7

    if-nez v7, :cond_2f

    invoke-virtual {v8}, Ljava/io/File;->mkdirs()Z
    :try_end_2d
    .catchall {:try_start_24 .. :try_end_2d} :catchall_2e

    goto :goto_2f

    .line 190
    :catchall_2e
    move-exception v7

    :cond_2f
    :goto_2f
    nop

    .line 191
    :try_start_30
    invoke-virtual {v8}, Ljava/io/File;->isDirectory()Z

    move-result v7

    if-eqz v7, :cond_37

    move-object v5, v8

    .line 186
    :cond_37
    add-int/lit8 v6, v6, 0x1

    goto :goto_16

    .line 193
    :cond_3a
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 194
    if-eqz v5, :cond_44

    invoke-static {v5, v6, v4}, Lde/telekom/epub/ui/activities/UserFonts;->collectFonts(Ljava/io/File;Ljava/util/List;I)V

    .line 195
    :cond_44
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    .line 196
    if-eqz p0, :cond_a9

    .line 197
    sget-boolean v5, Lde/telekom/epub/ui/activities/UserFonts;->bundledScanned:Z

    if-nez v5, :cond_54

    .line 198
    invoke-static {p0}, Lde/telekom/epub/ui/activities/UserFonts;->ensureBundled(Landroid/content/Context;)V

    .line 199
    const/4 v5, 0x1

    sput-boolean v5, Lde/telekom/epub/ui/activities/UserFonts;->bundledScanned:Z

    .line 201
    :cond_54
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    .line 202
    invoke-static {p0}, Lde/telekom/epub/ui/activities/UserFonts;->bundledDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    .line 203
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_65

    invoke-static {p0, v6, v4}, Lde/telekom/epub/ui/activities/UserFonts;->collectFonts(Ljava/io/File;Ljava/util/List;I)V

    .line 204
    :cond_65
    const-string p0, "TOLINO_NATIVE"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "user font scan files="

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v11

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v11, " sdMs="

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sub-long v2, v7, v2

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " bundleMs="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sub-long v7, v9, v7

    invoke-virtual {v2, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " listMs="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 206
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    sub-long/2addr v7, v9

    invoke-virtual {v2, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 204
    invoke-static {p0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 207
    goto :goto_d0

    .line 208
    :cond_a9
    const-string p0, "TOLINO_NATIVE"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "user font scan files="

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v9

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v9, " sdMs="

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sub-long/2addr v7, v2

    invoke-virtual {v5, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 210
    :goto_d0
    const/4 p0, 0x0

    :goto_d1
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v2

    if-ge p0, v2, :cond_123

    .line 211
    invoke-interface {v6, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 212
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    .line 213
    const-string v5, ".ttf"

    invoke-virtual {v3, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_f6

    const-string v5, ".otf"

    invoke-virtual {v3, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_f6

    goto :goto_120

    .line 214
    :cond_f6
    invoke-static {v2}, Lde/telekom/epub/ui/activities/UserFonts;->familyName(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    .line 215
    nop

    .line 216
    if-eqz v3, :cond_103

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_114

    .line 217
    :cond_103
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    .line 218
    const/16 v5, 0x2e

    invoke-virtual {v3, v5}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v5

    .line 219
    if-lez v5, :cond_113

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 220
    :cond_113
    nop

    .line 222
    :cond_114
    new-instance v5, Lde/telekom/epub/ui/activities/UserFonts$Entry;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v5, v3, v3, v7, v2}, Lde/telekom/epub/ui/activities/UserFonts$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)V

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 210
    :goto_120
    add-int/lit8 p0, p0, 0x1

    goto :goto_d1

    .line 224
    :cond_123
    sput-object v1, Lde/telekom/epub/ui/activities/UserFonts;->cachedList:Ljava/util/List;
    :try_end_125
    .catchall {:try_start_30 .. :try_end_125} :catchall_126

    .line 227
    goto :goto_12e

    .line 225
    :catchall_126
    move-exception p0

    .line 226
    :try_start_127
    const-string v2, "TOLINO_NATIVE"

    const-string v3, "scan user fonts failed"

    invoke-static {v2, v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_12e
    .catchall {:try_start_127 .. :try_end_12e} :catchall_130

    .line 228
    :goto_12e
    monitor-exit v0

    return-object v1

    .line 180
    :catchall_130
    move-exception p0

    monitor-exit v0

    goto :goto_134

    :goto_133
    throw p0

    :goto_134
    goto :goto_133
.end method

.method private static readU32([BI)J
    .registers 6

    .line 314
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    int-to-long v0, v0

    const/16 v2, 0x18

    shl-long/2addr v0, v2

    add-int/lit8 v2, p1, 0x1

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x10

    int-to-long v2, v2

    or-long/2addr v0, v2

    add-int/lit8 v2, p1, 0x2

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x8

    int-to-long v2, v2

    or-long/2addr v0, v2

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    int-to-long p0, p0

    or-long/2addr p0, v0

    return-wide p0
.end method

.method static typeface(Lde/telekom/epub/ui/activities/UserFonts$Entry;)Landroid/graphics/Typeface;
    .registers 3

    .line 232
    const/4 v0, 0x0

    if-eqz p0, :cond_11

    iget-object v1, p0, Lde/telekom/epub/ui/activities/UserFonts$Entry;->file:Ljava/io/File;

    if-nez v1, :cond_8

    goto :goto_11

    .line 234
    :cond_8
    :try_start_8
    iget-object p0, p0, Lde/telekom/epub/ui/activities/UserFonts$Entry;->file:Ljava/io/File;

    invoke-static {p0}, Landroid/graphics/Typeface;->createFromFile(Ljava/io/File;)Landroid/graphics/Typeface;

    move-result-object p0
    :try_end_e
    .catchall {:try_start_8 .. :try_end_e} :catchall_f

    return-object p0

    .line 235
    :catchall_f
    move-exception p0

    .line 236
    return-object v0

    .line 232
    :cond_11
    :goto_11
    return-object v0
.end method

.method private static versionCode(Landroid/content/Context;)I
    .registers 3

    .line 83
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget p0, p0, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    return p0

    .line 84
    :catchall_10
    move-exception p0

    .line 85
    const/4 p0, -0x1

    return p0
.end method
