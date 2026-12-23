.class final Lde/telekom/epub/ui/activities/StarDict;
.super Ljava/lang/Object;
.source "StarDict.java"


# static fields
.field private static final ENTITIES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final UTF8:Ljava/nio/charset/Charset;


# instance fields
.field private final baseName:Ljava/lang/String;

.field private bookName:Ljava/lang/String;

.field private chunkCount:I

.field private chunkFileOffsets:[J

.field private chunkLen:I

.field private chunkSizes:[I

.field private dictRaf:Ljava/io/RandomAccessFile;

.field private dictZip:Z

.field private entryCount:I

.field private entryStart:[I

.field private idx:[B

.field private offsetBits:I

.field private sameTypeSequence:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 21
    const-string v0, "UTF-8"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/StarDict;->UTF8:Ljava/nio/charset/Charset;

    .line 430
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/activities/StarDict;->ENTITIES:Ljava/util/Map;

    .line 432
    const-string v1, "amp"

    const-string v2, "&"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 433
    const-string v1, "lt"

    const-string v2, "<"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 434
    const-string v1, "gt"

    const-string v2, ">"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 435
    const-string v1, "quot"

    const-string v2, "\""

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 436
    const-string v1, "apos"

    const-string v2, "\'"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 437
    const-string v1, "nbsp"

    const-string v2, " "

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 438
    const-string v1, "ndash"

    const-string v2, "\u2013"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 439
    const-string v1, "mdash"

    const-string v2, "\u2014"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 440
    const-string v1, "hellip"

    const-string v2, "\u2026"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 441
    const-string v1, "lsquo"

    const-string v2, "\u2018"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 442
    const-string v1, "rsquo"

    const-string v2, "\u2019"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 443
    const-string v1, "ldquo"

    const-string v2, "\u201c"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 444
    const-string v1, "rdquo"

    const-string v2, "\u201d"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 445
    const-string v1, "copy"

    const-string v2, "\u00a9"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 446
    const-string v1, "reg"

    const-string v2, "\u00ae"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 447
    const-string v1, "deg"

    const-string v2, "\u00b0"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 448
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .registers 3

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    const-string v0, ""

    iput-object v0, p0, Lde/telekom/epub/ui/activities/StarDict;->sameTypeSequence:Ljava/lang/String;

    .line 26
    const/16 v0, 0x20

    iput v0, p0, Lde/telekom/epub/ui/activities/StarDict;->offsetBits:I

    .line 38
    iput-object p1, p0, Lde/telekom/epub/ui/activities/StarDict;->baseName:Ljava/lang/String;

    .line 39
    return-void
.end method

.method private static appendField(Ljava/util/List;C[B)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;C[B)V"
        }
    .end annotation

    .line 375
    new-instance v0, Ljava/lang/String;

    sget-object v1, Lde/telekom/epub/ui/activities/StarDict;->UTF8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p2, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 377
    sparse-switch p1, :sswitch_data_2a

    .line 396
    return-void

    .line 393
    :sswitch_b
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 394
    goto :goto_1c

    .line 382
    :sswitch_10
    nop

    .line 383
    goto :goto_1c

    .line 385
    :sswitch_12
    invoke-static {v0}, Lde/telekom/epub/ui/activities/StarDict;->htmlToText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 386
    goto :goto_1c

    .line 389
    :sswitch_17
    invoke-static {v0}, Lde/telekom/epub/ui/activities/StarDict;->markupToText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 390
    nop

    .line 398
    :goto_1c
    invoke-static {v0}, Lde/telekom/epub/ui/activities/StarDict;->cleanText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 399
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_29

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 400
    :cond_29
    return-void

    :sswitch_data_2a
    .sparse-switch
        0x67 -> :sswitch_17
        0x68 -> :sswitch_12
        0x6b -> :sswitch_10
        0x6c -> :sswitch_10
        0x6d -> :sswitch_10
        0x74 -> :sswitch_b
        0x77 -> :sswitch_10
        0x78 -> :sswitch_17
        0x79 -> :sswitch_b
    .end sparse-switch
.end method

.method private buildIndex()V
    .registers 7

    .line 117
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 118
    nop

    .line 119
    iget v1, p0, Lde/telekom/epub/ui/activities/StarDict;->offsetBits:I

    const/16 v2, 0x40

    if-ne v1, v2, :cond_f

    const/16 v1, 0x10

    goto :goto_11

    :cond_f
    const/16 v1, 0x8

    :goto_11
    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 120
    :goto_13
    iget-object v4, p0, Lde/telekom/epub/ui/activities/StarDict;->idx:[B

    array-length v5, v4

    if-ge v3, v5, :cond_32

    .line 121
    invoke-static {v4, v3}, Lde/telekom/epub/ui/activities/StarDict;->indexOfZero([BI)I

    move-result v4

    .line 122
    if-gez v4, :cond_1f

    goto :goto_32

    .line 123
    :cond_1f
    add-int/lit8 v4, v4, 0x1

    add-int/2addr v4, v1

    .line 124
    iget-object v5, p0, Lde/telekom/epub/ui/activities/StarDict;->idx:[B

    array-length v5, v5

    if-le v4, v5, :cond_28

    goto :goto_32

    .line 125
    :cond_28
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 126
    nop

    .line 127
    move v3, v4

    goto :goto_13

    .line 128
    :cond_32
    :goto_32
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    iput v1, p0, Lde/telekom/epub/ui/activities/StarDict;->entryCount:I

    .line 129
    new-array v1, v1, [I

    iput-object v1, p0, Lde/telekom/epub/ui/activities/StarDict;->entryStart:[I

    .line 130
    nop

    :goto_3d
    iget v1, p0, Lde/telekom/epub/ui/activities/StarDict;->entryCount:I

    if-ge v2, v1, :cond_52

    iget-object v1, p0, Lde/telekom/epub/ui/activities/StarDict;->entryStart:[I

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_3d

    .line 131
    :cond_52
    return-void
.end method

.method private static cleanText(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 403
    const-string v0, "\r\n"

    const-string v1, "\n"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0xd

    const/16 v2, 0xa

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 404
    const-string v0, "[ \\t]+\\n"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 405
    const-string v0, "\\n{3,}"

    const-string v1, "\n\n"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 406
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static closeQuietly(Ljava/io/InputStream;)V
    .registers 1

    .line 514
    if-nez p0, :cond_3

    return-void

    .line 515
    :cond_3
    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_6} :catch_7

    goto :goto_8

    :catch_7
    move-exception p0

    .line 516
    :goto_8
    return-void
.end method

.method private dataOffsetAt(I)I
    .registers 4

    .line 148
    iget-object v0, p0, Lde/telekom/epub/ui/activities/StarDict;->entryStart:[I

    aget p1, v0, p1

    .line 149
    iget-object v0, p0, Lde/telekom/epub/ui/activities/StarDict;->idx:[B

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/StarDict;->indexOfZero([BI)I

    move-result p1

    .line 150
    add-int/lit8 p1, p1, 0x1

    .line 151
    iget v0, p0, Lde/telekom/epub/ui/activities/StarDict;->offsetBits:I

    const/16 v1, 0x40

    if-ne v0, v1, :cond_1a

    iget-object v0, p0, Lde/telekom/epub/ui/activities/StarDict;->idx:[B

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/StarDict;->readLongBE([BI)J

    move-result-wide v0

    long-to-int p1, v0

    return p1

    .line 152
    :cond_1a
    iget-object v0, p0, Lde/telekom/epub/ui/activities/StarDict;->idx:[B

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/StarDict;->readIntBE([BI)I

    move-result p1

    return p1
.end method

.method private dataSizeAt(I)I
    .registers 4

    .line 156
    iget-object v0, p0, Lde/telekom/epub/ui/activities/StarDict;->entryStart:[I

    aget p1, v0, p1

    .line 157
    iget-object v0, p0, Lde/telekom/epub/ui/activities/StarDict;->idx:[B

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/StarDict;->indexOfZero([BI)I

    move-result p1

    .line 158
    add-int/lit8 p1, p1, 0x1

    iget v0, p0, Lde/telekom/epub/ui/activities/StarDict;->offsetBits:I

    const/16 v1, 0x40

    if-ne v0, v1, :cond_15

    const/16 v0, 0x8

    goto :goto_16

    :cond_15
    const/4 v0, 0x4

    :goto_16
    add-int/2addr p1, v0

    .line 159
    iget-object v0, p0, Lde/telekom/epub/ui/activities/StarDict;->idx:[B

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/StarDict;->readIntBE([BI)I

    move-result p1

    return p1
.end method

.method private decodeArticle([B)Ljava/lang/String;
    .registers 10

    .line 307
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 308
    iget-object v1, p0, Lde/telekom/epub/ui/activities/StarDict;->sameTypeSequence:Ljava/lang/String;

    .line 309
    const/4 v2, 0x0

    if-eqz v1, :cond_69

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_69

    .line 310
    nop

    .line 311
    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_13
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v3, v5, :cond_68

    array-length v5, p1

    if-ge v4, v5, :cond_68

    .line 312
    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 313
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x1

    sub-int/2addr v6, v7

    if-ne v3, v6, :cond_29

    goto :goto_2a

    :cond_29
    const/4 v7, 0x0

    .line 314
    :goto_2a
    invoke-static {v5}, Lde/telekom/epub/ui/activities/StarDict;->isBinaryType(C)Z

    move-result v6

    if-eqz v6, :cond_45

    .line 315
    add-int/lit8 v5, v4, 0x4

    array-length v6, p1

    if-le v5, v6, :cond_36

    goto :goto_68

    .line 316
    :cond_36
    invoke-static {p1, v4}, Lde/telekom/epub/ui/activities/StarDict;->readIntBE([BI)I

    move-result v4

    .line 317
    nop

    .line 318
    if-ltz v4, :cond_68

    add-int/2addr v5, v4

    array-length v4, p1

    if-le v5, v4, :cond_42

    goto :goto_68

    .line 319
    :cond_42
    nop

    .line 320
    move v4, v5

    goto :goto_65

    .line 323
    :cond_45
    if-eqz v7, :cond_4e

    .line 324
    array-length v6, p1

    invoke-static {p1, v4, v6}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    .line 325
    array-length v6, p1

    goto :goto_61

    .line 327
    :cond_4e
    invoke-static {p1, v4}, Lde/telekom/epub/ui/activities/StarDict;->indexOfZero([BI)I

    move-result v6

    .line 328
    if-gez v6, :cond_5b

    .line 329
    array-length v6, p1

    invoke-static {p1, v4, v6}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    .line 330
    array-length v6, p1

    goto :goto_61

    .line 332
    :cond_5b
    invoke-static {p1, v4, v6}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    .line 333
    add-int/lit8 v6, v6, 0x1

    .line 336
    :goto_61
    invoke-static {v0, v5, v4}, Lde/telekom/epub/ui/activities/StarDict;->appendField(Ljava/util/List;C[B)V

    move v4, v6

    .line 311
    :goto_65
    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    .line 338
    :cond_68
    :goto_68
    goto :goto_a6

    .line 339
    :cond_69
    const/4 v1, 0x0

    .line 340
    :goto_6a
    array-length v3, p1

    if-ge v1, v3, :cond_a6

    .line 341
    add-int/lit8 v3, v1, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    int-to-char v1, v1

    .line 342
    invoke-static {v1}, Lde/telekom/epub/ui/activities/StarDict;->isBinaryType(C)Z

    move-result v4

    if-eqz v4, :cond_8e

    .line 343
    add-int/lit8 v1, v3, 0x4

    array-length v4, p1

    if-le v1, v4, :cond_80

    goto :goto_a6

    .line 344
    :cond_80
    invoke-static {p1, v3}, Lde/telekom/epub/ui/activities/StarDict;->readIntBE([BI)I

    move-result v3

    .line 345
    nop

    .line 346
    if-ltz v3, :cond_a6

    add-int/2addr v1, v3

    array-length v3, p1

    if-le v1, v3, :cond_8c

    goto :goto_a6

    .line 347
    :cond_8c
    nop

    .line 348
    goto :goto_6a

    .line 350
    :cond_8e
    invoke-static {p1, v3}, Lde/telekom/epub/ui/activities/StarDict;->indexOfZero([BI)I

    move-result v4

    .line 352
    if-gez v4, :cond_9b

    .line 353
    array-length v4, p1

    invoke-static {p1, v3, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v3

    .line 354
    array-length v4, p1

    goto :goto_a1

    .line 356
    :cond_9b
    invoke-static {p1, v3, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v3

    .line 357
    add-int/lit8 v4, v4, 0x1

    .line 359
    :goto_a1
    invoke-static {v0, v1, v3}, Lde/telekom/epub/ui/activities/StarDict;->appendField(Ljava/util/List;C[B)V

    .line 360
    move v1, v4

    goto :goto_6a

    .line 362
    :cond_a6
    :goto_a6
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 363
    nop

    :goto_ac
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v2, v1, :cond_c5

    .line 364
    if-lez v2, :cond_b9

    const/16 v1, 0xa

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 365
    :cond_b9
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 363
    add-int/lit8 v2, v2, 0x1

    goto :goto_ac

    .line 367
    :cond_c5
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static decodeEntities(Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .line 451
    const/16 v0, 0x26

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_9

    return-object p0

    .line 452
    :cond_9
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 453
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    .line 454
    const/4 v3, 0x0

    .line 455
    :goto_17
    if-ge v3, v2, :cond_a7

    .line 456
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 457
    if-eq v4, v0, :cond_25

    .line 458
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 459
    add-int/lit8 v3, v3, 0x1

    .line 460
    goto :goto_17

    .line 462
    :cond_25
    add-int/lit8 v5, v3, 0x1

    const/16 v6, 0x3b

    invoke-virtual {p0, v6, v5}, Ljava/lang/String;->indexOf(II)I

    move-result v6

    .line 463
    if-ltz v6, :cond_a0

    sub-int v3, v6, v3

    const/16 v7, 0xc

    if-le v3, v7, :cond_37

    goto/16 :goto_a0

    .line 468
    :cond_37
    invoke-virtual {p0, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 469
    nop

    .line 470
    const-string v7, "#x"

    invoke-virtual {v3, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_7a

    const-string v7, "#X"

    invoke-virtual {v3, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_4d

    goto :goto_7a

    .line 472
    :cond_4d
    const-string v7, "#"

    invoke-virtual {v3, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_6a

    .line 473
    :try_start_55
    new-instance v7, Ljava/lang/String;

    const/4 v8, 0x1

    invoke-virtual {v3, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->toChars(I)[C

    move-result-object v3

    invoke-direct {v7, v3}, Ljava/lang/String;-><init>([C)V
    :try_end_67
    .catchall {:try_start_55 .. :try_end_67} :catchall_68

    goto :goto_91

    :catchall_68
    move-exception v3

    goto :goto_90

    .line 475
    :cond_6a
    sget-object v7, Lde/telekom/epub/ui/activities/StarDict;->ENTITIES:Ljava/util/Map;

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v7, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Ljava/lang/String;

    goto :goto_91

    .line 471
    :cond_7a
    :goto_7a
    :try_start_7a
    new-instance v7, Ljava/lang/String;

    const/4 v8, 0x2

    invoke-virtual {v3, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    const/16 v8, 0x10

    invoke-static {v3, v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->toChars(I)[C

    move-result-object v3

    invoke-direct {v7, v3}, Ljava/lang/String;-><init>([C)V
    :try_end_8e
    .catchall {:try_start_7a .. :try_end_8e} :catchall_8f

    goto :goto_91

    :catchall_8f
    move-exception v3

    .line 477
    :goto_90
    const/4 v7, 0x0

    :goto_91
    if-nez v7, :cond_98

    .line 478
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 479
    move v3, v5

    goto :goto_9e

    .line 481
    :cond_98
    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 482
    add-int/lit8 v6, v6, 0x1

    move v3, v6

    .line 484
    :goto_9e
    goto/16 :goto_17

    .line 464
    :cond_a0
    :goto_a0
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 465
    nop

    .line 466
    move v3, v5

    goto/16 :goto_17

    .line 485
    :cond_a7
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static htmlToText(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 410
    nop

    .line 411
    const-string v0, "(?i)<br\\s*/?>"

    const-string v1, "\n"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 412
    const-string v0, "(?i)</p\\s*>"

    const-string v2, "\n\n"

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 413
    const-string v0, "(?i)</div\\s*>"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 414
    const-string v0, "(?i)</li\\s*>"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 415
    const-string v0, "(?i)<li[^>]*>"

    const-string v2, "\n- "

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 416
    const-string v0, "(?i)</tr\\s*>"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 417
    const-string v0, "(?i)</t[dh]\\s*>"

    const-string v1, "  "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 418
    const-string v0, "(?is)<[^>]*>"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 419
    invoke-static {p0}, Lde/telekom/epub/ui/activities/StarDict;->decodeEntities(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static indexOfZero([BI)I
    .registers 3

    .line 134
    nop

    :goto_1
    array-length v0, p0

    if-ge p1, v0, :cond_c

    .line 135
    aget-byte v0, p0, p1

    if-nez v0, :cond_9

    return p1

    .line 134
    :cond_9
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 137
    :cond_c
    const/4 p0, -0x1

    return p0
.end method

.method private inflateChunk([B)[B
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 283
    new-instance v0, Ljava/util/zip/Inflater;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/zip/Inflater;-><init>(Z)V

    .line 284
    iget v1, p0, Lde/telekom/epub/ui/activities/StarDict;->chunkLen:I

    new-array v2, v1, [B

    .line 285
    nop

    .line 287
    :try_start_b
    invoke-virtual {v0, p1}, Ljava/util/zip/Inflater;->setInput([B)V

    const/4 v3, 0x0

    .line 288
    :goto_f
    if-ge v3, v1, :cond_2e

    .line 289
    sub-int v4, v1, v3

    invoke-virtual {v0, v2, v3, v4}, Ljava/util/zip/Inflater;->inflate([BII)I

    move-result v4

    .line 290
    if-nez v4, :cond_2c

    .line 291
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->finished()Z

    move-result v5

    if-nez v5, :cond_2e

    invoke-virtual {v0}, Ljava/util/zip/Inflater;->needsInput()Z

    move-result v5

    if-nez v5, :cond_2e

    invoke-virtual {v0}, Ljava/util/zip/Inflater;->needsDictionary()Z

    move-result v5
    :try_end_29
    .catch Ljava/util/zip/DataFormatException; {:try_start_b .. :try_end_29} :catch_4a
    .catchall {:try_start_b .. :try_end_29} :catchall_48

    if-eqz v5, :cond_2c

    goto :goto_2e

    .line 293
    :cond_2c
    add-int/2addr v3, v4

    .line 294
    goto :goto_f

    .line 298
    :cond_2e
    :goto_2e
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->end()V

    .line 299
    nop

    .line 300
    if-nez v3, :cond_40

    array-length p1, p1

    if-gtz p1, :cond_38

    goto :goto_40

    :cond_38
    new-instance p1, Ljava/io/IOException;

    const-string v0, "empty dictzip chunk"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 301
    :cond_40
    :goto_40
    if-ne v3, v1, :cond_43

    goto :goto_47

    :cond_43
    invoke-static {v2, v3}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v2

    :goto_47
    return-object v2

    .line 298
    :catchall_48
    move-exception p1

    goto :goto_68

    .line 295
    :catch_4a
    move-exception p1

    .line 296
    :try_start_4b
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "dictzip inflate failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Ljava/util/zip/DataFormatException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_68
    .catchall {:try_start_4b .. :try_end_68} :catchall_48

    .line 298
    :goto_68
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->end()V

    .line 299
    goto :goto_6d

    :goto_6c
    throw p1

    :goto_6d
    goto :goto_6c
.end method

.method private static isBinaryType(C)Z
    .registers 2

    .line 371
    const/16 v0, 0x57

    if-eq p0, v0, :cond_13

    const/16 v0, 0x50

    if-eq p0, v0, :cond_13

    const/16 v0, 0x58

    if-eq p0, v0, :cond_13

    const/16 v0, 0x72

    if-ne p0, v0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 p0, 0x1

    :goto_14
    return p0
.end method

.method private static le16([BI)I
    .registers 3

    .line 491
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static markupToText(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 423
    nop

    .line 424
    const-string v0, "(?i)<br\\s*/?>"

    const-string v1, "\n"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 425
    const-string v0, "(?i)</p\\s*>"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 426
    const-string v0, "(?is)<[^>]*>"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 427
    invoke-static {p0}, Lde/telekom/epub/ui/activities/StarDict;->decodeEntities(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static open(Ljava/io/File;)Lde/telekom/epub/ui/activities/StarDict;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 71
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    .line 72
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ".ifo"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_116

    .line 73
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x4

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 74
    new-instance v1, Lde/telekom/epub/ui/activities/StarDict;

    invoke-direct {v1, v0}, Lde/telekom/epub/ui/activities/StarDict;-><init>(Ljava/lang/String;)V

    .line 75
    invoke-static {p0}, Lde/telekom/epub/ui/activities/StarDict;->readIfo(Ljava/io/File;)Ljava/util/Map;

    move-result-object v3

    .line 76
    const-string v4, "bookname"

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 77
    if-eqz v4, :cond_37

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_37

    goto :goto_38

    :cond_37
    move-object v4, v0

    :goto_38
    iput-object v4, v1, Lde/telekom/epub/ui/activities/StarDict;->bookName:Ljava/lang/String;

    .line 78
    const-string v4, "sametypesequence"

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 79
    if-nez v4, :cond_46

    const-string v4, ""

    :cond_46
    iput-object v4, v1, Lde/telekom/epub/ui/activities/StarDict;->sameTypeSequence:Ljava/lang/String;

    .line 81
    const/16 v4, 0x20

    :try_start_4a
    const-string v5, "idxoffsetbits"

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 82
    if-nez v3, :cond_57

    const/16 v3, 0x20

    goto :goto_5f

    :cond_57
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    :goto_5f
    iput v3, v1, Lde/telekom/epub/ui/activities/StarDict;->offsetBits:I
    :try_end_61
    .catchall {:try_start_4a .. :try_end_61} :catchall_62

    .line 85
    goto :goto_65

    .line 83
    :catchall_62
    move-exception v3

    .line 84
    iput v4, v1, Lde/telekom/epub/ui/activities/StarDict;->offsetBits:I

    .line 86
    :goto_65
    iget v3, v1, Lde/telekom/epub/ui/activities/StarDict;->offsetBits:I

    const/16 v5, 0x40

    if-eq v3, v5, :cond_6d

    iput v4, v1, Lde/telekom/epub/ui/activities/StarDict;->offsetBits:I

    .line 88
    :cond_6d
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    .line 89
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".idx"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, p0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 90
    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ".dict"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, p0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 91
    new-instance v5, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ".dict.dz"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v5, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 92
    new-instance p0, Ljava/io/FileInputStream;

    invoke-direct {p0, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 94
    :try_start_be
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v6

    const-wide/32 v8, 0x7fffffff

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    long-to-int v0, v6

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/StarDict;->readAll(Ljava/io/InputStream;I)[B

    move-result-object v0

    iput-object v0, v1, Lde/telekom/epub/ui/activities/StarDict;->idx:[B
    :try_end_d0
    .catchall {:try_start_be .. :try_end_d0} :catchall_111

    .line 96
    invoke-static {p0}, Lde/telekom/epub/ui/activities/StarDict;->closeQuietly(Ljava/io/InputStream;)V

    .line 97
    nop

    .line 98
    invoke-direct {v1}, Lde/telekom/epub/ui/activities/StarDict;->buildIndex()V

    .line 99
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result p0

    const-string v0, "r"

    if-eqz p0, :cond_ef

    invoke-virtual {v4}, Ljava/io/File;->canRead()Z

    move-result p0

    if-eqz p0, :cond_ef

    .line 100
    new-instance p0, Ljava/io/RandomAccessFile;

    invoke-direct {p0, v4, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object p0, v1, Lde/telekom/epub/ui/activities/StarDict;->dictRaf:Ljava/io/RandomAccessFile;

    .line 101
    iput-boolean v2, v1, Lde/telekom/epub/ui/activities/StarDict;->dictZip:Z

    goto :goto_108

    .line 102
    :cond_ef
    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_109

    invoke-virtual {v5}, Ljava/io/File;->canRead()Z

    move-result p0

    if-eqz p0, :cond_109

    .line 103
    new-instance p0, Ljava/io/RandomAccessFile;

    invoke-direct {p0, v5, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object p0, v1, Lde/telekom/epub/ui/activities/StarDict;->dictRaf:Ljava/io/RandomAccessFile;

    .line 104
    const/4 p0, 0x1

    iput-boolean p0, v1, Lde/telekom/epub/ui/activities/StarDict;->dictZip:Z

    .line 105
    invoke-direct {v1}, Lde/telekom/epub/ui/activities/StarDict;->parseDictZipHeader()V

    .line 109
    :goto_108
    return-object v1

    .line 107
    :cond_109
    new-instance p0, Ljava/io/IOException;

    const-string v0, "missing .dict or .dict.dz"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 96
    :catchall_111
    move-exception v0

    invoke-static {p0}, Lde/telekom/epub/ui/activities/StarDict;->closeQuietly(Ljava/io/InputStream;)V

    .line 97
    throw v0

    .line 72
    :cond_116
    new-instance p0, Ljava/io/IOException;

    const-string v0, "not an ifo file"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private parseDictZipHeader()V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 228
    iget-object v0, p0, Lde/telekom/epub/ui/activities/StarDict;->dictRaf:Ljava/io/RandomAccessFile;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 229
    const/16 v0, 0xc

    new-array v1, v0, [B

    .line 230
    iget-object v2, p0, Lde/telekom/epub/ui/activities/StarDict;->dictRaf:Ljava/io/RandomAccessFile;

    invoke-virtual {v2, v1}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 231
    const/4 v2, 0x0

    aget-byte v3, v1, v2

    and-int/lit16 v3, v3, 0xff

    const/16 v4, 0x1f

    if-ne v3, v4, :cond_11b

    const/4 v3, 0x1

    aget-byte v4, v1, v3

    and-int/lit16 v4, v4, 0xff

    const/16 v5, 0x8b

    if-ne v4, v5, :cond_11b

    const/4 v4, 0x2

    aget-byte v5, v1, v4

    and-int/lit16 v5, v5, 0xff

    const/16 v6, 0x8

    if-ne v5, v6, :cond_11b

    .line 234
    const/4 v5, 0x3

    aget-byte v5, v1, v5

    and-int/lit16 v5, v5, 0xff

    .line 235
    and-int/lit8 v6, v5, 0x4

    if-eqz v6, :cond_113

    .line 236
    const/16 v6, 0xa

    invoke-static {v1, v6}, Lde/telekom/epub/ui/activities/StarDict;->le16([BI)I

    move-result v1

    .line 237
    new-array v6, v1, [B

    .line 238
    iget-object v7, p0, Lde/telekom/epub/ui/activities/StarDict;->dictRaf:Ljava/io/RandomAccessFile;

    invoke-virtual {v7, v6}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 239
    nop

    .line 240
    const/4 v7, 0x0

    .line 241
    :goto_43
    add-int/lit8 v8, v7, 0x4

    if-gt v8, v1, :cond_bf

    .line 242
    aget-byte v9, v6, v7

    and-int/lit16 v9, v9, 0xff

    .line 243
    add-int/lit8 v10, v7, 0x1

    aget-byte v10, v6, v10

    and-int/lit16 v10, v10, 0xff

    .line 244
    add-int/lit8 v7, v7, 0x2

    invoke-static {v6, v7}, Lde/telekom/epub/ui/activities/StarDict;->le16([BI)I

    move-result v7

    .line 245
    nop

    .line 246
    add-int v11, v8, v7

    if-le v11, v1, :cond_5d

    goto :goto_bf

    .line 247
    :cond_5d
    const/16 v12, 0x52

    if-ne v9, v12, :cond_bc

    const/16 v9, 0x41

    if-ne v10, v9, :cond_bc

    .line 248
    const/4 v9, 0x6

    if-lt v7, v9, :cond_b4

    .line 249
    invoke-static {v6, v8}, Lde/telekom/epub/ui/activities/StarDict;->le16([BI)I

    move-result v10

    .line 250
    if-ne v10, v3, :cond_ac

    .line 251
    add-int/lit8 v10, v8, 0x2

    invoke-static {v6, v10}, Lde/telekom/epub/ui/activities/StarDict;->le16([BI)I

    move-result v10

    iput v10, p0, Lde/telekom/epub/ui/activities/StarDict;->chunkLen:I

    .line 252
    add-int/lit8 v10, v8, 0x4

    invoke-static {v6, v10}, Lde/telekom/epub/ui/activities/StarDict;->le16([BI)I

    move-result v10

    iput v10, p0, Lde/telekom/epub/ui/activities/StarDict;->chunkCount:I

    .line 253
    iget v11, p0, Lde/telekom/epub/ui/activities/StarDict;->chunkLen:I

    if-eqz v11, :cond_a4

    if-eqz v10, :cond_a4

    mul-int/lit8 v11, v10, 0x2

    add-int/2addr v11, v9

    if-ne v7, v11, :cond_a4

    .line 256
    new-array v7, v10, [I

    iput-object v7, p0, Lde/telekom/epub/ui/activities/StarDict;->chunkSizes:[I

    .line 257
    const/4 v7, 0x0

    :goto_8e
    iget v10, p0, Lde/telekom/epub/ui/activities/StarDict;->chunkCount:I

    if-ge v7, v10, :cond_a2

    iget-object v10, p0, Lde/telekom/epub/ui/activities/StarDict;->chunkSizes:[I

    add-int/lit8 v11, v8, 0x6

    mul-int/lit8 v12, v7, 0x2

    add-int/2addr v11, v12

    invoke-static {v6, v11}, Lde/telekom/epub/ui/activities/StarDict;->le16([BI)I

    move-result v11

    aput v11, v10, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_8e

    .line 258
    :cond_a2
    nop

    .line 259
    goto :goto_c0

    .line 254
    :cond_a4
    new-instance v0, Ljava/io/IOException;

    const-string v1, "bad RA sizes"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 250
    :cond_ac
    new-instance v0, Ljava/io/IOException;

    const-string v1, "bad RA version"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 248
    :cond_b4
    new-instance v0, Ljava/io/IOException;

    const-string v1, "bad RA subfield"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 261
    :cond_bc
    nop

    .line 262
    move v7, v11

    goto :goto_43

    .line 263
    :cond_bf
    :goto_bf
    const/4 v3, 0x0

    :goto_c0
    if-eqz v3, :cond_10b

    .line 264
    add-int/2addr v1, v0

    int-to-long v0, v1

    .line 265
    and-int/lit8 v3, v5, 0x8

    if-eqz v3, :cond_d7

    .line 266
    :goto_c8
    iget-object v0, p0, Lde/telekom/epub/ui/activities/StarDict;->dictRaf:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->read()I

    move-result v0

    if-eqz v0, :cond_d1

    goto :goto_c8

    .line 267
    :cond_d1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/StarDict;->dictRaf:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v0

    .line 269
    :cond_d7
    and-int/lit8 v3, v5, 0x10

    if-eqz v3, :cond_ea

    .line 270
    :goto_db
    iget-object v0, p0, Lde/telekom/epub/ui/activities/StarDict;->dictRaf:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->read()I

    move-result v0

    if-eqz v0, :cond_e4

    goto :goto_db

    .line 271
    :cond_e4
    iget-object v0, p0, Lde/telekom/epub/ui/activities/StarDict;->dictRaf:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v0

    .line 273
    :cond_ea
    and-int/lit8 v3, v5, 0x2

    if-eqz v3, :cond_f1

    const-wide/16 v3, 0x2

    add-long/2addr v0, v3

    .line 274
    :cond_f1
    iget v3, p0, Lde/telekom/epub/ui/activities/StarDict;->chunkCount:I

    new-array v3, v3, [J

    iput-object v3, p0, Lde/telekom/epub/ui/activities/StarDict;->chunkFileOffsets:[J

    .line 275
    nop

    .line 276
    nop

    :goto_f9
    iget v3, p0, Lde/telekom/epub/ui/activities/StarDict;->chunkCount:I

    if-ge v2, v3, :cond_10a

    .line 277
    iget-object v3, p0, Lde/telekom/epub/ui/activities/StarDict;->chunkFileOffsets:[J

    aput-wide v0, v3, v2

    .line 278
    iget-object v3, p0, Lde/telekom/epub/ui/activities/StarDict;->chunkSizes:[I

    aget v3, v3, v2

    int-to-long v3, v3

    add-long/2addr v0, v3

    .line 276
    add-int/lit8 v2, v2, 0x1

    goto :goto_f9

    .line 280
    :cond_10a
    return-void

    .line 263
    :cond_10b
    new-instance v0, Ljava/io/IOException;

    const-string v1, "no RA subfield in dictzip header"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 235
    :cond_113
    new-instance v0, Ljava/io/IOException;

    const-string v1, "no dictzip extra field"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 232
    :cond_11b
    new-instance v0, Ljava/io/IOException;

    const-string v1, "not a gzip file"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_124

    :goto_123
    throw v0

    :goto_124
    goto :goto_123
.end method

.method private static readAll(Ljava/io/InputStream;I)[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 506
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    const/16 v1, 0x2000

    if-lez p1, :cond_d

    const/high16 v2, 0x100000

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result p1

    goto :goto_f

    :cond_d
    const/16 p1, 0x2000

    :goto_f
    invoke-direct {v0, p1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 507
    new-array p1, v1, [B

    .line 509
    :goto_14
    invoke-virtual {p0, p1}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_1f

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_14

    .line 510
    :cond_1f
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method static readBookName(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 43
    :try_start_0
    invoke-static {p0}, Lde/telekom/epub/ui/activities/StarDict;->readIfo(Ljava/io/File;)Ljava/util/Map;

    move-result-object p0

    .line 44
    const-string v0, "bookname"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 45
    if-eqz p0, :cond_15

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0
    :try_end_12
    .catchall {:try_start_0 .. :try_end_12} :catchall_16

    if-nez v0, :cond_15

    move-object p1, p0

    :cond_15
    return-object p1

    .line 46
    :catchall_16
    move-exception p0

    .line 47
    return-object p1
.end method

.method private readDict(II)[B
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 200
    if-ltz p1, :cond_66

    if-lez p2, :cond_66

    const/high16 v0, 0x1000000

    if-gt p2, v0, :cond_66

    .line 201
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/StarDict;->dictZip:Z

    if-nez v0, :cond_1a

    .line 202
    new-array p2, p2, [B

    .line 203
    iget-object v0, p0, Lde/telekom/epub/ui/activities/StarDict;->dictRaf:Ljava/io/RandomAccessFile;

    int-to-long v1, p1

    invoke-virtual {v0, v1, v2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 204
    iget-object p1, p0, Lde/telekom/epub/ui/activities/StarDict;->dictRaf:Ljava/io/RandomAccessFile;

    invoke-virtual {p1, p2}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 205
    return-object p2

    .line 207
    :cond_1a
    new-array v0, p2, [B

    .line 208
    nop

    .line 209
    const/4 v1, 0x0

    .line 210
    :goto_1e
    if-ge v1, p2, :cond_65

    .line 211
    iget v2, p0, Lde/telekom/epub/ui/activities/StarDict;->chunkLen:I

    div-int v3, p1, v2

    .line 212
    rem-int v2, p1, v2

    .line 213
    if-ltz v3, :cond_5d

    iget v4, p0, Lde/telekom/epub/ui/activities/StarDict;->chunkCount:I

    if-ge v3, v4, :cond_5d

    .line 214
    iget-object v4, p0, Lde/telekom/epub/ui/activities/StarDict;->chunkSizes:[I

    aget v4, v4, v3

    new-array v4, v4, [B

    .line 215
    iget-object v5, p0, Lde/telekom/epub/ui/activities/StarDict;->dictRaf:Ljava/io/RandomAccessFile;

    iget-object v6, p0, Lde/telekom/epub/ui/activities/StarDict;->chunkFileOffsets:[J

    aget-wide v7, v6, v3

    invoke-virtual {v5, v7, v8}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 216
    iget-object v3, p0, Lde/telekom/epub/ui/activities/StarDict;->dictRaf:Ljava/io/RandomAccessFile;

    invoke-virtual {v3, v4}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 217
    invoke-direct {p0, v4}, Lde/telekom/epub/ui/activities/StarDict;->inflateChunk([B)[B

    move-result-object v3

    .line 218
    array-length v4, v3

    if-ge v2, v4, :cond_55

    .line 219
    sub-int v4, p2, v1

    array-length v5, v3

    sub-int/2addr v5, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 220
    invoke-static {v3, v2, v0, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 221
    add-int/2addr v1, v4

    .line 222
    add-int/2addr p1, v4

    .line 223
    goto :goto_1e

    .line 218
    :cond_55
    new-instance p1, Ljava/io/IOException;

    const-string p2, "bad dz offset"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 213
    :cond_5d
    new-instance p1, Ljava/io/IOException;

    const-string p2, "bad dz chunk"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 224
    :cond_65
    return-object v0

    .line 200
    :cond_66
    new-instance p1, Ljava/io/IOException;

    const-string p2, "bad entry bounds"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_6f

    :goto_6e
    throw p1

    :goto_6f
    goto :goto_6e
.end method

.method private static readIfo(Ljava/io/File;)Ljava/util/Map;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 52
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 53
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 55
    :try_start_a
    new-instance v2, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/32 v5, 0x100000

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    long-to-int p0, v3

    invoke-static {v1, p0}, Lde/telekom/epub/ui/activities/StarDict;->readAll(Ljava/io/InputStream;I)[B

    move-result-object p0

    sget-object v3, Lde/telekom/epub/ui/activities/StarDict;->UTF8:Ljava/nio/charset/Charset;

    invoke-direct {v2, p0, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 56
    const-string p0, "\r?\n"

    invoke-virtual {v2, p0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 57
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_29
    array-length v4, p0

    if-ge v3, v4, :cond_54

    .line 58
    aget-object v4, p0, v3

    .line 59
    const/16 v5, 0x3d

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 60
    if-lez v5, :cond_51

    .line 61
    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_51
    .catchall {:try_start_a .. :try_end_51} :catchall_59

    .line 57
    :cond_51
    add-int/lit8 v3, v3, 0x1

    goto :goto_29

    .line 65
    :cond_54
    invoke-static {v1}, Lde/telekom/epub/ui/activities/StarDict;->closeQuietly(Ljava/io/InputStream;)V

    .line 66
    nop

    .line 67
    return-object v0

    .line 65
    :catchall_59
    move-exception p0

    invoke-static {v1}, Lde/telekom/epub/ui/activities/StarDict;->closeQuietly(Ljava/io/InputStream;)V

    .line 66
    goto :goto_5f

    :goto_5e
    throw p0

    :goto_5f
    goto :goto_5e
.end method

.method private static readIntBE([BI)I
    .registers 4

    .line 495
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v0

    return p0
.end method

.method private static readLongBE([BI)J
    .registers 6

    .line 500
    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/StarDict;->readIntBE([BI)I

    move-result v0

    int-to-long v0, v0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    .line 501
    add-int/lit8 p1, p1, 0x4

    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/StarDict;->readIntBE([BI)I

    move-result p0

    int-to-long p0, p0

    and-long/2addr p0, v2

    .line 502
    const/16 v2, 0x20

    shl-long/2addr v0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method

.method private wordAt(I)Ljava/lang/String;
    .registers 6

    .line 141
    iget-object v0, p0, Lde/telekom/epub/ui/activities/StarDict;->entryStart:[I

    aget p1, v0, p1

    .line 142
    iget-object v0, p0, Lde/telekom/epub/ui/activities/StarDict;->idx:[B

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/StarDict;->indexOfZero([BI)I

    move-result v0

    .line 143
    if-gez v0, :cond_f

    const-string p1, ""

    return-object p1

    .line 144
    :cond_f
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/StarDict;->idx:[B

    sub-int/2addr v0, p1

    sget-object v3, Lde/telekom/epub/ui/activities/StarDict;->UTF8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, p1, v0, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object v1
.end method


# virtual methods
.method declared-synchronized close()V
    .registers 2

    monitor-enter p0

    .line 193
    :try_start_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/StarDict;->dictRaf:Ljava/io/RandomAccessFile;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_f

    if-eqz v0, :cond_d

    .line 194
    :try_start_5
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_8} :catch_9
    .catchall {:try_start_5 .. :try_end_8} :catchall_f

    goto :goto_a

    :catch_9
    move-exception v0

    .line 195
    :goto_a
    const/4 v0, 0x0

    :try_start_b
    iput-object v0, p0, Lde/telekom/epub/ui/activities/StarDict;->dictRaf:Ljava/io/RandomAccessFile;
    :try_end_d
    .catchall {:try_start_b .. :try_end_d} :catchall_f

    .line 197
    :cond_d
    monitor-exit p0

    return-void

    .line 192
    :catchall_f
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method getBookName()Ljava/lang/String;
    .registers 2

    .line 113
    iget-object v0, p0, Lde/telekom/epub/ui/activities/StarDict;->bookName:Ljava/lang/String;

    return-object v0
.end method

.method declared-synchronized lookup(Ljava/lang/String;)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 164
    :try_start_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 165
    if-eqz p1, :cond_7f

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_7f

    iget v1, p0, Lde/telekom/epub/ui/activities/StarDict;->entryCount:I

    if-eqz v1, :cond_7f

    iget-object v2, p0, Lde/telekom/epub/ui/activities/StarDict;->dictRaf:Ljava/io/RandomAccessFile;

    if-nez v2, :cond_18

    goto/16 :goto_7f

    .line 166
    :cond_18
    add-int/lit8 v1, v1, -0x1

    const/4 v2, 0x0

    .line 167
    :goto_1b
    if-gt v2, v1, :cond_37

    .line 168
    add-int v3, v2, v1

    ushr-int/lit8 v3, v3, 0x1

    .line 169
    invoke-direct {p0, v3}, Lde/telekom/epub/ui/activities/StarDict;->wordAt(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v4
    :try_end_29
    .catchall {:try_start_1 .. :try_end_29} :catchall_81

    .line 170
    if-gez v4, :cond_2f

    add-int/lit8 v3, v3, 0x1

    move v2, v3

    goto :goto_34

    .line 171
    :cond_2f
    if-lez v4, :cond_35

    add-int/lit8 v3, v3, -0x1

    move v1, v3

    .line 176
    :goto_34
    goto :goto_1b

    .line 173
    :cond_35
    nop

    .line 174
    goto :goto_38

    .line 167
    :cond_37
    const/4 v3, -0x1

    .line 177
    :goto_38
    if-gez v3, :cond_3c

    monitor-exit p0

    return-object v0

    .line 178
    :cond_3c
    nop

    .line 179
    :goto_3d
    if-lez v3, :cond_4e

    add-int/lit8 v1, v3, -0x1

    :try_start_41
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/StarDict;->wordAt(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4e

    add-int/lit8 v3, v3, -0x1

    goto :goto_3d

    .line 180
    :cond_4e
    nop

    :goto_4f
    iget v1, p0, Lde/telekom/epub/ui/activities/StarDict;->entryCount:I

    if-ge v3, v1, :cond_7d

    invoke-direct {p0, v3}, Lde/telekom/epub/ui/activities/StarDict;->wordAt(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1
    :try_end_5b
    .catchall {:try_start_41 .. :try_end_5b} :catchall_81

    if-eqz v1, :cond_7d

    .line 182
    :try_start_5d
    invoke-direct {p0, v3}, Lde/telekom/epub/ui/activities/StarDict;->dataOffsetAt(I)I

    move-result v1

    invoke-direct {p0, v3}, Lde/telekom/epub/ui/activities/StarDict;->dataSizeAt(I)I

    move-result v2

    invoke-direct {p0, v1, v2}, Lde/telekom/epub/ui/activities/StarDict;->readDict(II)[B

    move-result-object v1

    .line 183
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/StarDict;->decodeArticle([B)Ljava/lang/String;

    move-result-object v1

    .line 184
    if-eqz v1, :cond_78

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_78

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_78
    .catchall {:try_start_5d .. :try_end_78} :catchall_79

    .line 187
    :cond_78
    goto :goto_7a

    .line 185
    :catchall_79
    move-exception v1

    .line 180
    :goto_7a
    add-int/lit8 v3, v3, 0x1

    goto :goto_4f

    .line 189
    :cond_7d
    monitor-exit p0

    return-object v0

    .line 165
    :cond_7f
    :goto_7f
    monitor-exit p0

    return-object v0

    .line 163
    :catchall_81
    move-exception p1

    monitor-exit p0

    goto :goto_85

    :goto_84
    throw p1

    :goto_85
    goto :goto_84
.end method
