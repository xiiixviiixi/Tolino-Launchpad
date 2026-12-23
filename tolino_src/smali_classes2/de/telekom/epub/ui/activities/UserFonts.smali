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

.field static final DIR:Ljava/lang/String; = "/storage/sdcard1/Fonts"

.field private static final DIRS:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "TOLINO_NATIVE"


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 39
    const-string v0, "/storage/sdcard1/Fonts"

    const-string v1, "/sdcard/Fonts"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/UserFonts;->DIRS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static bundledDir(Landroid/content/Context;)Ljava/io/File;
    .registers 3

    .line 44
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "fonts"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static clean(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 251
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 252
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 253
    const/4 v1, 0x0

    :goto_b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_23

    .line 254
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 255
    const/16 v3, 0x20

    if-lt v2, v3, :cond_20

    const/16 v3, 0x7f

    if-eq v2, v3, :cond_20

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 253
    :cond_20
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 257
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

    .line 105
    if-eqz p0, :cond_37

    const/4 v0, 0x4

    if-le p2, v0, :cond_6

    goto :goto_37

    .line 106
    :cond_6
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 107
    if-nez p0, :cond_d

    return-void

    .line 108
    :cond_d
    new-instance v0, Lde/telekom/epub/ui/activities/UserFonts$1;

    invoke-direct {v0}, Lde/telekom/epub/ui/activities/UserFonts$1;-><init>()V

    invoke-static {p0, v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 113
    const/4 v0, 0x0

    :goto_16
    array-length v1, p0

    if-ge v0, v1, :cond_36

    .line 114
    aget-object v1, p0, v0

    .line 115
    if-nez v1, :cond_1e

    goto :goto_33

    .line 116
    :cond_1e
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_2a

    .line 117
    add-int/lit8 v2, p2, 0x1

    invoke-static {v1, p1, v2}, Lde/telekom/epub/ui/activities/UserFonts;->collectFonts(Ljava/io/File;Ljava/util/List;I)V

    goto :goto_33

    .line 118
    :cond_2a
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_33

    .line 119
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 113
    :cond_33
    :goto_33
    add-int/lit8 v0, v0, 0x1

    goto :goto_16

    .line 122
    :cond_36
    return-void

    .line 105
    :cond_37
    :goto_37
    return-void
.end method

.method static ensureBundled(Landroid/content/Context;)V
    .registers 21

    .line 49
    const-string v1, "/"

    const-string v2, "fonts/"

    const-string v3, "TOLINO_NATIVE"

    if-nez p0, :cond_9

    return-void

    .line 51
    :cond_9
    :try_start_9
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    .line 52
    const-string v0, "fonts"

    invoke-virtual {v4, v0}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 53
    if-eqz v5, :cond_155

    array-length v0, v5

    if-nez v0, :cond_1a

    goto/16 :goto_155

    .line 54
    :cond_1a
    invoke-static/range {p0 .. p0}, Lde/telekom/epub/ui/activities/UserFonts;->bundledDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v6

    .line 55
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_27

    invoke-virtual {v6}, Ljava/io/File;->mkdirs()Z

    .line 56
    :cond_27
    const/4 v8, 0x0

    :goto_28
    array-length v0, v5

    if-ge v8, v0, :cond_154

    .line 57
    aget-object v9, v5, v8

    .line 58
    if-eqz v9, :cond_14c

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v0
    :try_end_33
    .catchall {:try_start_9 .. :try_end_33} :catchall_156

    if-nez v0, :cond_39

    move-object/from16 v17, v2

    goto/16 :goto_14e

    .line 59
    :cond_39
    nop

    .line 60
    :try_start_3a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0
    :try_end_4f
    .catchall {:try_start_3a .. :try_end_4f} :catchall_51

    move-object v11, v0

    goto :goto_53

    :catchall_51
    move-exception v0

    const/4 v11, 0x0

    .line 61
    :goto_53
    if-eqz v11, :cond_149

    :try_start_55
    array-length v0, v11

    if-nez v0, :cond_5c

    move-object/from16 v17, v2

    goto/16 :goto_14e

    .line 62
    :cond_5c
    new-instance v12, Ljava/io/File;

    invoke-direct {v12, v6, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 63
    invoke-virtual {v12}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_6a

    invoke-virtual {v12}, Ljava/io/File;->mkdirs()Z

    .line 64
    :cond_6a
    const/4 v13, 0x0

    :goto_6b
    array-length v0, v11

    if-ge v13, v0, :cond_146

    .line 65
    aget-object v14, v11, v13

    .line 66
    if-nez v14, :cond_76

    move-object/from16 v17, v2

    goto/16 :goto_12f

    .line 67
    :cond_76
    invoke-virtual {v14}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 68
    const-string v15, ".ttf"

    invoke-virtual {v0, v15}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v15

    if-nez v15, :cond_8e

    const-string v15, ".otf"

    invoke-virtual {v0, v15}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8e

    move-object/from16 v17, v2

    goto/16 :goto_12f

    .line 69
    :cond_8e
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v12, v14}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 70
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v15

    if-eqz v15, :cond_a7

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v15
    :try_end_9d
    .catchall {:try_start_55 .. :try_end_9d} :catchall_156

    const-wide/16 v17, 0x0

    cmp-long v19, v15, v17

    if-lez v19, :cond_a7

    move-object/from16 v17, v2

    goto/16 :goto_12f

    .line 71
    :cond_a7
    nop

    .line 72
    nop

    .line 74
    :try_start_a9
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v4, v15}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v15
    :try_end_c6
    .catchall {:try_start_a9 .. :try_end_c6} :catchall_fc

    .line 75
    :try_start_c6
    new-instance v10, Ljava/io/FileOutputStream;

    invoke-direct {v10, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_cb
    .catchall {:try_start_c6 .. :try_end_cb} :catchall_f6

    .line 76
    const/16 v0, 0x4000

    :try_start_cd
    new-array v0, v0, [B

    .line 78
    :goto_cf
    invoke-virtual {v15, v0}, Ljava/io/InputStream;->read([B)I

    move-result v7
    :try_end_d3
    .catchall {:try_start_cd .. :try_end_d3} :catchall_f1

    if-lez v7, :cond_de

    move-object/from16 v17, v2

    const/4 v2, 0x0

    :try_start_d8
    invoke-virtual {v10, v0, v2, v7}, Ljava/io/FileOutputStream;->write([BII)V

    move-object/from16 v2, v17

    goto :goto_cf

    .line 79
    :cond_de
    move-object/from16 v17, v2

    const/4 v2, 0x0

    invoke-virtual {v10}, Ljava/io/FileOutputStream;->flush()V
    :try_end_e4
    .catchall {:try_start_d8 .. :try_end_e4} :catchall_ef

    .line 83
    :try_start_e4
    invoke-virtual {v10}, Ljava/io/FileOutputStream;->close()V
    :try_end_e7
    .catchall {:try_start_e4 .. :try_end_e7} :catchall_e8

    goto :goto_e9

    :catchall_e8
    move-exception v0

    .line 84
    :goto_e9
    if-eqz v15, :cond_12f

    :try_start_eb
    invoke-virtual {v15}, Ljava/io/InputStream;->close()V
    :try_end_ee
    .catchall {:try_start_eb .. :try_end_ee} :catchall_12d

    goto :goto_12f

    .line 80
    :catchall_ef
    move-exception v0

    goto :goto_102

    :catchall_f1
    move-exception v0

    move-object/from16 v17, v2

    const/4 v2, 0x0

    goto :goto_102

    :catchall_f6
    move-exception v0

    move-object/from16 v17, v2

    const/4 v2, 0x0

    const/4 v10, 0x0

    goto :goto_102

    :catchall_fc
    move-exception v0

    move-object/from16 v17, v2

    const/4 v2, 0x0

    const/4 v10, 0x0

    const/4 v15, 0x0

    .line 81
    :goto_102
    :try_start_102
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "copy bundled font failed: "

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_120
    .catchall {:try_start_102 .. :try_end_120} :catchall_135

    .line 83
    if-eqz v10, :cond_127

    :try_start_122
    invoke-virtual {v10}, Ljava/io/FileOutputStream;->close()V
    :try_end_125
    .catchall {:try_start_122 .. :try_end_125} :catchall_126

    goto :goto_127

    :catchall_126
    move-exception v0

    .line 84
    :cond_127
    :goto_127
    if-eqz v15, :cond_12f

    :try_start_129
    invoke-virtual {v15}, Ljava/io/InputStream;->close()V
    :try_end_12c
    .catchall {:try_start_129 .. :try_end_12c} :catchall_12d

    goto :goto_12f

    :catchall_12d
    move-exception v0

    .line 85
    nop

    .line 64
    :cond_12f
    :goto_12f
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v2, v17

    goto/16 :goto_6b

    .line 83
    :catchall_135
    move-exception v0

    move-object v1, v0

    if-eqz v10, :cond_13e

    :try_start_139
    invoke-virtual {v10}, Ljava/io/FileOutputStream;->close()V
    :try_end_13c
    .catchall {:try_start_139 .. :try_end_13c} :catchall_13d

    goto :goto_13e

    :catchall_13d
    move-exception v0

    .line 84
    :cond_13e
    :goto_13e
    if-eqz v15, :cond_145

    :try_start_140
    invoke-virtual {v15}, Ljava/io/InputStream;->close()V
    :try_end_143
    .catchall {:try_start_140 .. :try_end_143} :catchall_144

    goto :goto_145

    :catchall_144
    move-exception v0

    .line 85
    :cond_145
    :goto_145
    :try_start_145
    throw v1
    :try_end_146
    .catchall {:try_start_145 .. :try_end_146} :catchall_156

    .line 64
    :cond_146
    move-object/from16 v17, v2

    goto :goto_14e

    .line 61
    :cond_149
    move-object/from16 v17, v2

    goto :goto_14e

    .line 58
    :cond_14c
    move-object/from16 v17, v2

    .line 56
    :goto_14e
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v2, v17

    goto/16 :goto_28

    .line 90
    :cond_154
    goto :goto_15c

    .line 53
    :cond_155
    :goto_155
    return-void

    .line 88
    :catchall_156
    move-exception v0

    .line 89
    const-string v1, "extract bundled fonts failed"

    invoke-static {v3, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 91
    :goto_15c
    return-void
.end method

.method static ensureDir()Ljava/io/File;
    .registers 3

    .line 94
    const/4 v0, 0x0

    :goto_1
    sget-object v1, Lde/telekom/epub/ui/activities/UserFonts;->DIRS:[Ljava/lang/String;

    array-length v2, v1

    if-ge v0, v2, :cond_23

    .line 95
    new-instance v2, Ljava/io/File;

    aget-object v1, v1, v0

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 97
    :try_start_d
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_18

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z
    :try_end_16
    .catchall {:try_start_d .. :try_end_16} :catchall_17

    goto :goto_18

    .line 98
    :catchall_17
    move-exception v1

    :cond_18
    :goto_18
    nop

    .line 99
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_20

    return-object v2

    .line 94
    :cond_20
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 101
    :cond_23
    new-instance v0, Ljava/io/File;

    const-string v1, "/storage/sdcard1/Fonts"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method static familyName(Ljava/io/File;)Ljava/lang/String;
    .registers 23

    .line 174
    nop

    .line 176
    const/4 v1, 0x0

    :try_start_2
    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v0, "r"

    move-object/from16 v3, p0

    invoke-direct {v2, v3, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_b
    .catchall {:try_start_2 .. :try_end_b} :catchall_1bf

    .line 177
    :try_start_b
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v3
    :try_end_f
    .catchall {:try_start_b .. :try_end_f} :catchall_1bc

    const-wide/16 v5, 0xc

    cmp-long v0, v3, v5

    if-gez v0, :cond_1c

    .line 239
    nop

    .line 240
    :try_start_16
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_19
    .catchall {:try_start_16 .. :try_end_19} :catchall_1a

    goto :goto_1b

    :catchall_1a
    move-exception v0

    .line 177
    :goto_1b
    return-object v1

    .line 178
    :cond_1c
    const-wide/16 v3, 0x0

    :try_start_1e
    invoke-virtual {v2, v3, v4}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 179
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->readInt()I

    .line 180
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->readUnsignedShort()I

    move-result v0

    .line 181
    const/4 v5, 0x6

    invoke-virtual {v2, v5}, Ljava/io/RandomAccessFile;->skipBytes(I)I
    :try_end_2c
    .catchall {:try_start_1e .. :try_end_2c} :catchall_1bc

    .line 182
    nop

    .line 183
    nop

    .line 184
    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_30
    const/16 v7, 0xc

    const/4 v8, 0x3

    const/16 v9, 0x10

    const/16 v10, 0x8

    const/4 v11, 0x1

    if-ge v6, v0, :cond_6b

    .line 185
    :try_start_3a
    new-array v12, v9, [B

    .line 186
    invoke-virtual {v2, v12}, Ljava/io/RandomAccessFile;->read([B)I

    move-result v13

    if-eq v13, v9, :cond_43

    goto :goto_6b

    .line 187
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

    .line 188
    invoke-static {v12, v10}, Lde/telekom/epub/ui/activities/UserFonts;->readU32([BI)J

    move-result-wide v13

    .line 189
    invoke-static {v12, v7}, Lde/telekom/epub/ui/activities/UserFonts;->readU32([BI)J

    move-result-wide v15
    :try_end_64
    .catchall {:try_start_3a .. :try_end_64} :catchall_68

    .line 190
    goto :goto_6e

    .line 184
    :cond_65
    add-int/lit8 v6, v6, 0x1

    goto :goto_30

    .line 236
    :catchall_68
    move-exception v0

    goto/16 :goto_1c1

    .line 193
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

    .line 194
    :cond_82
    invoke-virtual {v2, v13, v14}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 195
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->readUnsignedShort()I

    .line 196
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->readUnsignedShort()I

    move-result v0

    .line 197
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->readUnsignedShort()I

    move-result v3

    .line 198
    const/16 v4, 0x200

    invoke-static {v0, v4}, Ljava/lang/Math;->min(II)I

    move-result v6

    mul-int/lit8 v6, v6, 0xc

    new-array v6, v6, [B

    .line 199
    invoke-virtual {v2, v6}, Ljava/io/RandomAccessFile;->readFully([B)V
    :try_end_9d
    .catchall {:try_start_77 .. :try_end_9d} :catchall_1bc

    .line 200
    move-object v12, v2

    int-to-long v1, v3

    add-long/2addr v13, v1

    .line 201
    nop

    .line 202
    nop

    .line 203
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_a5
    if-ge v3, v0, :cond_1a2

    if-ge v3, v4, :cond_1a2

    .line 204
    mul-int/lit8 v15, v3, 0xc

    .line 205
    :try_start_ab
    aget-byte v5, v6, v15

    and-int/lit16 v5, v5, 0xff

    shl-int/2addr v5, v10

    add-int/lit8 v16, v15, 0x1

    aget-byte v7, v6, v16

    and-int/lit16 v7, v7, 0xff

    or-int/2addr v5, v7

    .line 206
    add-int/lit8 v7, v15, 0x2

    aget-byte v7, v6, v7

    and-int/lit16 v7, v7, 0xff

    shl-int/2addr v7, v10

    add-int/lit8 v16, v15, 0x3

    aget-byte v8, v6, v16

    and-int/lit16 v8, v8, 0xff

    or-int/2addr v7, v8

    .line 207
    add-int/lit8 v8, v15, 0x4

    aget-byte v8, v6, v8

    and-int/lit16 v8, v8, 0xff

    shl-int/2addr v8, v10

    add-int/lit8 v16, v15, 0x5

    aget-byte v4, v6, v16

    and-int/lit16 v4, v4, 0xff

    or-int/2addr v4, v8

    .line 208
    add-int/lit8 v8, v15, 0x6

    aget-byte v8, v6, v8

    and-int/lit16 v8, v8, 0xff

    shl-int/2addr v8, v10

    add-int/lit8 v16, v15, 0x7

    aget-byte v9, v6, v16

    and-int/lit16 v9, v9, 0xff

    or-int/2addr v8, v9

    .line 209
    add-int/lit8 v9, v15, 0x8

    aget-byte v9, v6, v9

    and-int/lit16 v9, v9, 0xff

    shl-int/2addr v9, v10

    add-int/lit8 v16, v15, 0x9

    aget-byte v11, v6, v16

    and-int/lit16 v11, v11, 0xff

    or-int/2addr v9, v11

    .line 210
    add-int/lit8 v11, v15, 0xa

    aget-byte v11, v6, v11

    and-int/lit16 v11, v11, 0xff

    shl-int/2addr v11, v10

    add-int/lit8 v15, v15, 0xb

    aget-byte v15, v6, v15

    and-int/lit16 v15, v15, 0xff

    or-int/2addr v11, v15

    .line 211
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

    .line 212
    :cond_10e
    if-lez v9, :cond_188

    const/16 v15, 0x200

    if-le v9, v15, :cond_11c

    move-wide/from16 v18, v13

    const/4 v5, 0x1

    const/16 v7, 0x10

    const/4 v10, 0x3

    goto/16 :goto_190

    .line 213
    :cond_11c
    int-to-long v10, v11

    add-long/2addr v10, v13

    .line 214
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

    .line 215
    :cond_130
    new-array v9, v9, [B

    .line 216
    invoke-virtual {v12, v10, v11}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 217
    invoke-virtual {v12, v9}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 219
    const/4 v10, 0x3

    if-eq v5, v10, :cond_146

    if-nez v5, :cond_13e

    goto :goto_146

    .line 222
    :cond_13e
    new-instance v10, Ljava/lang/String;

    const-string v11, "ISO-8859-1"

    invoke-direct {v10, v9, v11}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    goto :goto_151

    .line 220
    :cond_146
    :goto_146
    new-instance v10, Ljava/lang/String;

    const-string v11, "UTF-16BE"

    invoke-static {v11}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v11

    invoke-direct {v10, v9, v11}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 224
    :goto_151
    invoke-static {v10}, Lde/telekom/epub/ui/activities/UserFonts;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 225
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10
    :try_end_159
    .catchall {:try_start_ab .. :try_end_159} :catchall_19f

    if-eqz v10, :cond_160

    const/4 v5, 0x1

    const/16 v7, 0x10

    const/4 v10, 0x3

    goto :goto_190

    .line 226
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

    .line 228
    :goto_173
    const/4 v5, 0x1

    if-ne v8, v5, :cond_17e

    .line 229
    if-eqz v2, :cond_17a

    if-eqz v4, :cond_17b

    :cond_17a
    move-object v2, v9

    :cond_17b
    const/16 v7, 0x10

    goto :goto_190

    .line 230
    :cond_17e
    const/16 v7, 0x10

    if-ne v8, v7, :cond_190

    .line 231
    if-eqz v1, :cond_186

    if-eqz v4, :cond_190

    :cond_186
    move-object v1, v9

    goto :goto_190

    .line 212
    :cond_188
    move-wide/from16 v18, v13

    const/4 v5, 0x1

    const/16 v7, 0x10

    const/4 v10, 0x3

    const/16 v15, 0x200

    .line 203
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

    .line 236
    :catchall_19f
    move-exception v0

    move-object v2, v12

    goto :goto_1c1

    .line 234
    :cond_1a2
    if-eqz v1, :cond_1ab

    .line 239
    nop

    .line 240
    :try_start_1a5
    invoke-virtual {v12}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1a8
    .catchall {:try_start_1a5 .. :try_end_1a8} :catchall_1a9

    goto :goto_1aa

    :catchall_1a9
    move-exception v0

    .line 234
    :goto_1aa
    return-object v1

    .line 235
    :cond_1ab
    nop

    .line 239
    nop

    .line 240
    :try_start_1ad
    invoke-virtual {v12}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1b0
    .catchall {:try_start_1ad .. :try_end_1b0} :catchall_1b1

    goto :goto_1b2

    :catchall_1b1
    move-exception v0

    .line 235
    :goto_1b2
    return-object v2

    .line 193
    :cond_1b3
    move-object v12, v2

    .line 239
    :goto_1b4
    nop

    .line 240
    :try_start_1b5
    invoke-virtual {v12}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1b8
    .catchall {:try_start_1b5 .. :try_end_1b8} :catchall_1b9

    goto :goto_1ba

    :catchall_1b9
    move-exception v0

    .line 193
    :goto_1ba
    const/4 v1, 0x0

    return-object v1

    .line 236
    :catchall_1bc
    move-exception v0

    move-object v12, v2

    goto :goto_1c1

    :catchall_1bf
    move-exception v0

    const/4 v2, 0x0

    .line 237
    :goto_1c1
    nop

    .line 239
    if-eqz v2, :cond_1c9

    .line 240
    :try_start_1c4
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1c7
    .catchall {:try_start_1c4 .. :try_end_1c7} :catchall_1c8

    goto :goto_1c9

    :catchall_1c8
    move-exception v0

    .line 237
    :cond_1c9
    :goto_1c9
    const/4 v1, 0x0

    return-object v1
.end method

.method static list(Landroid/content/Context;)Ljava/util/List;
    .registers 9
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

    .line 125
    const-string v0, "TOLINO_NATIVE"

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 127
    nop

    .line 128
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_b
    :try_start_b
    sget-object v5, Lde/telekom/epub/ui/activities/UserFonts;->DIRS:[Ljava/lang/String;

    array-length v6, v5

    if-ge v4, v6, :cond_2f

    if-nez v3, :cond_2f

    .line 129
    new-instance v6, Ljava/io/File;

    aget-object v5, v5, v4

    invoke-direct {v6, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_19
    .catchall {:try_start_b .. :try_end_19} :catchall_b9

    .line 131
    :try_start_19
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_24

    invoke-virtual {v6}, Ljava/io/File;->mkdirs()Z
    :try_end_22
    .catchall {:try_start_19 .. :try_end_22} :catchall_23

    goto :goto_24

    .line 132
    :catchall_23
    move-exception v5

    :cond_24
    :goto_24
    nop

    .line 133
    :try_start_25
    invoke-virtual {v6}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_2c

    move-object v3, v6

    .line 128
    :cond_2c
    add-int/lit8 v4, v4, 0x1

    goto :goto_b

    .line 135
    :cond_2f
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 136
    if-eqz v3, :cond_39

    invoke-static {v3, v4, v2}, Lde/telekom/epub/ui/activities/UserFonts;->collectFonts(Ljava/io/File;Ljava/util/List;I)V

    .line 137
    :cond_39
    if-eqz p0, :cond_4b

    .line 138
    invoke-static {p0}, Lde/telekom/epub/ui/activities/UserFonts;->ensureBundled(Landroid/content/Context;)V

    .line 139
    invoke-static {p0}, Lde/telekom/epub/ui/activities/UserFonts;->bundledDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    .line 140
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_4b

    invoke-static {p0, v4, v2}, Lde/telekom/epub/ui/activities/UserFonts;->collectFonts(Ljava/io/File;Ljava/util/List;I)V

    .line 142
    :cond_4b
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "user font scan files="

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    const/4 p0, 0x0

    :goto_66
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v3

    if-ge p0, v3, :cond_b8

    .line 144
    invoke-interface {v4, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    .line 145
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    .line 146
    const-string v6, ".ttf"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_8b

    const-string v6, ".otf"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_8b

    goto :goto_b5

    .line 147
    :cond_8b
    invoke-static {v3}, Lde/telekom/epub/ui/activities/UserFonts;->familyName(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    .line 148
    nop

    .line 149
    if-eqz v5, :cond_98

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_a9

    .line 150
    :cond_98
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    .line 151
    const/16 v6, 0x2e

    invoke-virtual {v5, v6}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v6

    .line 152
    if-lez v6, :cond_a8

    invoke-virtual {v5, v2, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 153
    :cond_a8
    nop

    .line 155
    :cond_a9
    new-instance v6, Lde/telekom/epub/ui/activities/UserFonts$Entry;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v5, v5, v7, v3}, Lde/telekom/epub/ui/activities/UserFonts$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)V

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_b5
    .catchall {:try_start_25 .. :try_end_b5} :catchall_b9

    .line 143
    :goto_b5
    add-int/lit8 p0, p0, 0x1

    goto :goto_66

    .line 159
    :cond_b8
    goto :goto_bf

    .line 157
    :catchall_b9
    move-exception p0

    .line 158
    const-string v2, "scan user fonts failed"

    invoke-static {v0, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 160
    :goto_bf
    return-object v1
.end method

.method private static readU32([BI)J
    .registers 6

    .line 246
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

    .line 164
    const/4 v0, 0x0

    if-eqz p0, :cond_11

    iget-object v1, p0, Lde/telekom/epub/ui/activities/UserFonts$Entry;->file:Ljava/io/File;

    if-nez v1, :cond_8

    goto :goto_11

    .line 166
    :cond_8
    :try_start_8
    iget-object p0, p0, Lde/telekom/epub/ui/activities/UserFonts$Entry;->file:Ljava/io/File;

    invoke-static {p0}, Landroid/graphics/Typeface;->createFromFile(Ljava/io/File;)Landroid/graphics/Typeface;

    move-result-object p0
    :try_end_e
    .catchall {:try_start_8 .. :try_end_e} :catchall_f

    return-object p0

    .line 167
    :catchall_f
    move-exception p0

    .line 168
    return-object v0

    .line 164
    :cond_11
    :goto_11
    return-object v0
.end method
