.class Lnet/oauth/signature/Base64;
.super Ljava/lang/Object;
.source "Base64.java"


# static fields
.field static final CHUNK_SEPARATOR:[B

.field static final CHUNK_SIZE:I = 0x4c

.field private static final MASK_6BITS:I = 0x3f

.field private static final MASK_8BITS:I = 0xff

.field private static final PAD:B = 0x3dt

.field private static final base64ToInt:[B

.field private static final intToBase64:[B


# instance fields
.field private buf:[B

.field private currentLinePos:I

.field private final decodeSize:I

.field private final encodeSize:I

.field private eof:Z

.field private final lineLength:I

.field private final lineSeparator:[B

.field private modulus:I

.field private pos:I

.field private readPos:I

.field private x:I


# direct methods
.method static constructor <clinit>()V
    .locals 25

    const/4 v0, 0x2

    new-array v1, v0, [B

    .line 51
    fill-array-data v1, :array_0

    sput-object v1, Lnet/oauth/signature/Base64;->CHUNK_SEPARATOR:[B

    const/16 v1, 0x40

    new-array v2, v1, [B

    .line 61
    fill-array-data v2, :array_1

    sput-object v2, Lnet/oauth/signature/Base64;->intToBase64:[B

    const/16 v2, 0x7b

    new-array v2, v2, [B

    const/4 v3, 0x0

    const/4 v4, -0x1

    aput-byte v4, v2, v3

    const/4 v3, 0x1

    aput-byte v4, v2, v3

    aput-byte v4, v2, v0

    const/4 v5, 0x3

    aput-byte v4, v2, v5

    const/4 v6, 0x4

    aput-byte v4, v2, v6

    const/4 v7, 0x5

    aput-byte v4, v2, v7

    const/4 v8, 0x6

    aput-byte v4, v2, v8

    const/4 v9, 0x7

    aput-byte v4, v2, v9

    const/16 v10, 0x8

    aput-byte v4, v2, v10

    const/16 v11, 0x9

    aput-byte v4, v2, v11

    const/16 v12, 0xa

    aput-byte v4, v2, v12

    const/16 v13, 0xb

    aput-byte v4, v2, v13

    const/16 v14, 0xc

    aput-byte v4, v2, v14

    const/16 v15, 0xd

    aput-byte v4, v2, v15

    const/16 v16, 0xe

    aput-byte v4, v2, v16

    const/16 v17, 0xf

    aput-byte v4, v2, v17

    const/16 v18, 0x10

    aput-byte v4, v2, v18

    const/16 v19, 0x11

    aput-byte v4, v2, v19

    const/16 v20, 0x12

    aput-byte v4, v2, v20

    const/16 v21, 0x13

    aput-byte v4, v2, v21

    const/16 v22, 0x14

    aput-byte v4, v2, v22

    const/16 v23, 0x15

    aput-byte v4, v2, v23

    const/16 v23, 0x16

    aput-byte v4, v2, v23

    const/16 v23, 0x17

    aput-byte v4, v2, v23

    const/16 v23, 0x18

    aput-byte v4, v2, v23

    const/16 v23, 0x19

    aput-byte v4, v2, v23

    const/16 v23, 0x1a

    aput-byte v4, v2, v23

    const/16 v23, 0x1b

    aput-byte v4, v2, v23

    const/16 v23, 0x1c

    aput-byte v4, v2, v23

    const/16 v23, 0x1d

    aput-byte v4, v2, v23

    const/16 v23, 0x1e

    aput-byte v4, v2, v23

    const/16 v23, 0x1f

    aput-byte v4, v2, v23

    const/16 v23, 0x20

    aput-byte v4, v2, v23

    const/16 v23, 0x21

    aput-byte v4, v2, v23

    const/16 v23, 0x22

    aput-byte v4, v2, v23

    const/16 v23, 0x23

    aput-byte v4, v2, v23

    const/16 v23, 0x24

    aput-byte v4, v2, v23

    const/16 v23, 0x25

    aput-byte v4, v2, v23

    const/16 v23, 0x26

    aput-byte v4, v2, v23

    const/16 v23, 0x27

    aput-byte v4, v2, v23

    const/16 v23, 0x28

    aput-byte v4, v2, v23

    const/16 v23, 0x29

    aput-byte v4, v2, v23

    const/16 v23, 0x2a

    aput-byte v4, v2, v23

    const/16 v23, 0x2b

    const/16 v24, 0x3e

    aput-byte v24, v2, v23

    const/16 v23, 0x2c

    aput-byte v4, v2, v23

    const/16 v23, 0x2d

    aput-byte v4, v2, v23

    const/16 v23, 0x2e

    aput-byte v4, v2, v23

    const/16 v23, 0x2f

    const/16 v24, 0x3f

    aput-byte v24, v2, v23

    const/16 v23, 0x30

    const/16 v24, 0x34

    aput-byte v24, v2, v23

    const/16 v23, 0x31

    const/16 v24, 0x35

    aput-byte v24, v2, v23

    const/16 v23, 0x32

    const/16 v24, 0x36

    aput-byte v24, v2, v23

    const/16 v23, 0x33

    const/16 v24, 0x37

    aput-byte v24, v2, v23

    const/16 v23, 0x34

    const/16 v24, 0x38

    aput-byte v24, v2, v23

    const/16 v23, 0x35

    const/16 v24, 0x39

    aput-byte v24, v2, v23

    const/16 v23, 0x36

    const/16 v24, 0x3a

    aput-byte v24, v2, v23

    const/16 v23, 0x37

    const/16 v24, 0x3b

    aput-byte v24, v2, v23

    const/16 v23, 0x38

    const/16 v24, 0x3c

    aput-byte v24, v2, v23

    const/16 v23, 0x39

    const/16 v24, 0x3d

    aput-byte v24, v2, v23

    const/16 v23, 0x3a

    aput-byte v4, v2, v23

    const/16 v23, 0x3b

    aput-byte v4, v2, v23

    const/16 v23, 0x3c

    aput-byte v4, v2, v23

    const/16 v23, 0x3d

    aput-byte v4, v2, v23

    const/16 v23, 0x3e

    aput-byte v4, v2, v23

    const/16 v23, 0x3f

    aput-byte v4, v2, v23

    aput-byte v4, v2, v1

    const/16 v1, 0x42

    aput-byte v3, v2, v1

    const/16 v1, 0x43

    aput-byte v0, v2, v1

    const/16 v0, 0x44

    aput-byte v5, v2, v0

    const/16 v0, 0x45

    aput-byte v6, v2, v0

    const/16 v0, 0x46

    aput-byte v7, v2, v0

    const/16 v0, 0x47

    aput-byte v8, v2, v0

    const/16 v0, 0x48

    aput-byte v9, v2, v0

    const/16 v0, 0x49

    aput-byte v10, v2, v0

    const/16 v0, 0x4a

    aput-byte v11, v2, v0

    const/16 v0, 0x4b

    aput-byte v12, v2, v0

    const/16 v0, 0x4c

    aput-byte v13, v2, v0

    const/16 v0, 0x4d

    aput-byte v14, v2, v0

    const/16 v0, 0x4e

    aput-byte v15, v2, v0

    const/16 v0, 0x4f

    aput-byte v16, v2, v0

    const/16 v0, 0x50

    aput-byte v17, v2, v0

    const/16 v0, 0x51

    aput-byte v18, v2, v0

    const/16 v0, 0x52

    aput-byte v19, v2, v0

    const/16 v0, 0x53

    aput-byte v20, v2, v0

    const/16 v0, 0x54

    aput-byte v21, v2, v0

    const/16 v0, 0x55

    aput-byte v22, v2, v0

    const/16 v0, 0x56

    const/16 v1, 0x15

    aput-byte v1, v2, v0

    const/16 v0, 0x57

    const/16 v1, 0x16

    aput-byte v1, v2, v0

    const/16 v0, 0x58

    const/16 v1, 0x17

    aput-byte v1, v2, v0

    const/16 v0, 0x59

    const/16 v1, 0x18

    aput-byte v1, v2, v0

    const/16 v0, 0x5a

    const/16 v1, 0x19

    aput-byte v1, v2, v0

    const/16 v0, 0x5b

    aput-byte v4, v2, v0

    const/16 v0, 0x5c

    aput-byte v4, v2, v0

    const/16 v0, 0x5d

    aput-byte v4, v2, v0

    const/16 v0, 0x5e

    aput-byte v4, v2, v0

    const/16 v0, 0x5f

    aput-byte v4, v2, v0

    const/16 v0, 0x60

    aput-byte v4, v2, v0

    const/16 v0, 0x61

    const/16 v1, 0x1a

    aput-byte v1, v2, v0

    const/16 v0, 0x62

    const/16 v1, 0x1b

    aput-byte v1, v2, v0

    const/16 v0, 0x63

    const/16 v1, 0x1c

    aput-byte v1, v2, v0

    const/16 v0, 0x64

    const/16 v1, 0x1d

    aput-byte v1, v2, v0

    const/16 v0, 0x65

    const/16 v1, 0x1e

    aput-byte v1, v2, v0

    const/16 v0, 0x66

    const/16 v1, 0x1f

    aput-byte v1, v2, v0

    const/16 v0, 0x67

    const/16 v1, 0x20

    aput-byte v1, v2, v0

    const/16 v0, 0x68

    const/16 v1, 0x21

    aput-byte v1, v2, v0

    const/16 v0, 0x69

    const/16 v1, 0x22

    aput-byte v1, v2, v0

    const/16 v0, 0x6a

    const/16 v1, 0x23

    aput-byte v1, v2, v0

    const/16 v0, 0x6b

    const/16 v1, 0x24

    aput-byte v1, v2, v0

    const/16 v0, 0x6c

    const/16 v1, 0x25

    aput-byte v1, v2, v0

    const/16 v0, 0x6d

    const/16 v1, 0x26

    aput-byte v1, v2, v0

    const/16 v0, 0x6e

    const/16 v1, 0x27

    aput-byte v1, v2, v0

    const/16 v0, 0x6f

    const/16 v1, 0x28

    aput-byte v1, v2, v0

    const/16 v0, 0x70

    const/16 v1, 0x29

    aput-byte v1, v2, v0

    const/16 v0, 0x71

    const/16 v1, 0x2a

    aput-byte v1, v2, v0

    const/16 v0, 0x72

    const/16 v1, 0x2b

    aput-byte v1, v2, v0

    const/16 v0, 0x73

    const/16 v1, 0x2c

    aput-byte v1, v2, v0

    const/16 v0, 0x74

    const/16 v1, 0x2d

    aput-byte v1, v2, v0

    const/16 v0, 0x75

    const/16 v1, 0x2e

    aput-byte v1, v2, v0

    const/16 v0, 0x76

    const/16 v1, 0x2f

    aput-byte v1, v2, v0

    const/16 v0, 0x77

    const/16 v1, 0x30

    aput-byte v1, v2, v0

    const/16 v0, 0x78

    const/16 v1, 0x31

    aput-byte v1, v2, v0

    const/16 v0, 0x79

    const/16 v1, 0x32

    aput-byte v1, v2, v0

    const/16 v0, 0x7a

    const/16 v1, 0x33

    aput-byte v1, v2, v0

    .line 84
    sput-object v2, Lnet/oauth/signature/Base64;->base64ToInt:[B

    return-void

    :array_0
    .array-data 1
        0xdt
        0xat
    .end array-data

    nop

    :array_1
    .array-data 1
        0x41t
        0x42t
        0x43t
        0x44t
        0x45t
        0x46t
        0x47t
        0x48t
        0x49t
        0x4at
        0x4bt
        0x4ct
        0x4dt
        0x4et
        0x4ft
        0x50t
        0x51t
        0x52t
        0x53t
        0x54t
        0x55t
        0x56t
        0x57t
        0x58t
        0x59t
        0x5at
        0x61t
        0x62t
        0x63t
        0x64t
        0x65t
        0x66t
        0x67t
        0x68t
        0x69t
        0x6at
        0x6bt
        0x6ct
        0x6dt
        0x6et
        0x6ft
        0x70t
        0x71t
        0x72t
        0x73t
        0x74t
        0x75t
        0x76t
        0x77t
        0x78t
        0x79t
        0x7at
        0x30t
        0x31t
        0x32t
        0x33t
        0x34t
        0x35t
        0x36t
        0x37t
        0x38t
        0x39t
        0x2bt
        0x2ft
    .end array-data
.end method

.method public constructor <init>()V
    .locals 2

    .line 174
    sget-object v0, Lnet/oauth/signature/Base64;->CHUNK_SEPARATOR:[B

    const/16 v1, 0x4c

    invoke-direct {p0, v1, v0}, Lnet/oauth/signature/Base64;-><init>(I[B)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    .line 193
    sget-object v0, Lnet/oauth/signature/Base64;->CHUNK_SEPARATOR:[B

    invoke-direct {p0, p1, v0}, Lnet/oauth/signature/Base64;-><init>(I[B)V

    return-void
.end method

.method public constructor <init>(I[B)V
    .locals 3

    .line 214
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 215
    iput p1, p0, Lnet/oauth/signature/Base64;->lineLength:I

    .line 216
    array-length v0, p2

    new-array v0, v0, [B

    iput-object v0, p0, Lnet/oauth/signature/Base64;->lineSeparator:[B

    .line 217
    array-length v1, p2

    const/4 v2, 0x0

    invoke-static {p2, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v0, 0x4

    if-lez p1, :cond_0

    .line 219
    array-length p1, p2

    add-int/2addr p1, v0

    iput p1, p0, Lnet/oauth/signature/Base64;->encodeSize:I

    goto :goto_0

    .line 221
    :cond_0
    iput v0, p0, Lnet/oauth/signature/Base64;->encodeSize:I

    .line 223
    :goto_0
    iget p1, p0, Lnet/oauth/signature/Base64;->encodeSize:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lnet/oauth/signature/Base64;->decodeSize:I

    .line 224
    invoke-static {p2}, Lnet/oauth/signature/Base64;->containsBase64Byte([B)Z

    move-result p1

    if-nez p1, :cond_1

    return-void

    .line 227
    :cond_1
    :try_start_0
    new-instance p1, Ljava/lang/String;

    const-string v0, "UTF-8"

    invoke-direct {p1, p2, v0}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 229
    :catch_0
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/lang/String;-><init>([B)V

    .line 231
    :goto_1
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "lineSeperator must not contain base64 characters: ["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "]"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method private static containsBase64Byte([B)Z
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 487
    :goto_0
    array-length v2, p0

    if-lt v1, v2, :cond_0

    return v0

    .line 488
    :cond_0
    aget-byte v2, p0, v1

    invoke-static {v2}, Lnet/oauth/signature/Base64;->isBase64(B)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public static decodeBase64([B)[B
    .locals 4

    if-eqz p0, :cond_1

    .line 577
    array-length v0, p0

    if-nez v0, :cond_0

    goto :goto_0

    .line 580
    :cond_0
    new-instance v0, Lnet/oauth/signature/Base64;

    invoke-direct {v0}, Lnet/oauth/signature/Base64;-><init>()V

    .line 582
    array-length v1, p0

    mul-int/lit8 v1, v1, 0x3

    div-int/lit8 v1, v1, 0x4

    int-to-long v1, v1

    long-to-int v2, v1

    .line 583
    new-array v1, v2, [B

    const/4 v3, 0x0

    .line 584
    invoke-virtual {v0, v1, v3, v2}, Lnet/oauth/signature/Base64;->setInitialBuffer([BII)V

    .line 585
    array-length v1, p0

    invoke-virtual {v0, p0, v3, v1}, Lnet/oauth/signature/Base64;->decode([BII)V

    const/4 v1, -0x1

    .line 586
    invoke-virtual {v0, p0, v3, v1}, Lnet/oauth/signature/Base64;->decode([BII)V

    .line 590
    iget p0, v0, Lnet/oauth/signature/Base64;->pos:I

    new-array v1, p0, [B

    .line 591
    invoke-virtual {v0, v1, v3, p0}, Lnet/oauth/signature/Base64;->readResults([BII)I

    return-object v1

    :cond_1
    :goto_0
    return-object p0
.end method

.method public static decodeInteger([B)Ljava/math/BigInteger;
    .locals 2

    .line 660
    new-instance v0, Ljava/math/BigInteger;

    invoke-static {p0}, Lnet/oauth/signature/Base64;->decodeBase64([B)[B

    move-result-object p0

    const/4 v1, 0x1

    invoke-direct {v0, v1, p0}, Ljava/math/BigInteger;-><init>(I[B)V

    return-object v0
.end method

.method static discardNonBase64([B)[B
    .locals 6

    .line 622
    array-length v0, p0

    new-array v0, v0, [B

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 625
    :goto_0
    array-length v4, p0

    if-lt v2, v4, :cond_0

    .line 631
    new-array p0, v3, [B

    .line 633
    invoke-static {v0, v1, p0, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p0

    .line 626
    :cond_0
    aget-byte v4, p0, v2

    invoke-static {v4}, Lnet/oauth/signature/Base64;->isBase64(B)Z

    move-result v4

    if-eqz v4, :cond_1

    add-int/lit8 v4, v3, 0x1

    .line 627
    aget-byte v5, p0, v2

    aput-byte v5, v0, v3

    move v3, v4

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method public static encodeBase64([B)[B
    .locals 1

    const/4 v0, 0x0

    .line 503
    invoke-static {p0, v0}, Lnet/oauth/signature/Base64;->encodeBase64([BZ)[B

    move-result-object p0

    return-object p0
.end method

.method public static encodeBase64([BZ)[B
    .locals 11

    if-eqz p0, :cond_6

    .line 540
    array-length v0, p0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    .line 543
    new-instance v1, Lnet/oauth/signature/Base64;

    if-eqz p1, :cond_1

    invoke-direct {v1}, Lnet/oauth/signature/Base64;-><init>()V

    goto :goto_0

    :cond_1
    invoke-direct {v1, v0}, Lnet/oauth/signature/Base64;-><init>(I)V

    .line 545
    :goto_0
    array-length v2, p0

    mul-int/lit8 v2, v2, 0x4

    div-int/lit8 v2, v2, 0x3

    int-to-long v2, v2

    const-wide/16 v4, 0x4

    .line 546
    rem-long v6, v2, v4

    const-wide/16 v8, 0x0

    cmp-long v10, v6, v8

    if-eqz v10, :cond_2

    sub-long/2addr v4, v6

    add-long/2addr v2, v4

    :cond_2
    if-eqz p1, :cond_3

    const-wide/16 v4, 0x1

    const-wide/16 v6, 0x4c

    .line 551
    div-long v6, v2, v6

    add-long/2addr v6, v4

    sget-object p1, Lnet/oauth/signature/Base64;->CHUNK_SEPARATOR:[B

    array-length p1, p1

    int-to-long v4, p1

    mul-long v6, v6, v4

    add-long/2addr v2, v6

    :cond_3
    const-wide/32 v4, 0x7fffffff

    cmp-long p1, v2, v4

    if-gtz p1, :cond_5

    long-to-int p1, v2

    .line 558
    new-array v2, p1, [B

    .line 559
    invoke-virtual {v1, v2, v0, p1}, Lnet/oauth/signature/Base64;->setInitialBuffer([BII)V

    .line 560
    array-length v3, p0

    invoke-virtual {v1, p0, v0, v3}, Lnet/oauth/signature/Base64;->encode([BII)V

    const/4 v3, -0x1

    .line 561
    invoke-virtual {v1, p0, v0, v3}, Lnet/oauth/signature/Base64;->encode([BII)V

    .line 564
    iget-object p0, v1, Lnet/oauth/signature/Base64;->buf:[B

    if-eq p0, v2, :cond_4

    .line 565
    invoke-virtual {v1, v2, v0, p1}, Lnet/oauth/signature/Base64;->readResults([BII)I

    :cond_4
    return-object v2

    .line 555
    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Input array too big, output array would be bigger than Integer.MAX_VALUE=2147483647"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    :goto_1
    return-object p0
.end method

.method public static encodeBase64Chunked([B)[B
    .locals 1

    const/4 v0, 0x1

    .line 514
    invoke-static {p0, v0}, Lnet/oauth/signature/Base64;->encodeBase64([BZ)[B

    move-result-object p0

    return-object p0
.end method

.method public static encodeInteger(Ljava/math/BigInteger;)[B
    .locals 1

    if-eqz p0, :cond_0

    .line 676
    invoke-static {p0}, Lnet/oauth/signature/Base64;->toIntegerBytes(Ljava/math/BigInteger;)[B

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lnet/oauth/signature/Base64;->encodeBase64([BZ)[B

    move-result-object p0

    return-object p0

    .line 673
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string v0, "encodeInteger called with null parameter"

    invoke-direct {p0, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static isArrayByteBase64([B)Z
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 471
    :goto_0
    array-length v2, p0

    if-lt v1, v2, :cond_0

    const/4 p0, 0x1

    return p0

    .line 472
    :cond_0
    aget-byte v2, p0, v1

    invoke-static {v2}, Lnet/oauth/signature/Base64;->isBase64(B)Z

    move-result v2

    if-nez v2, :cond_1

    aget-byte v2, p0, v1

    invoke-static {v2}, Lnet/oauth/signature/Base64;->isWhiteSpace(B)Z

    move-result v2

    if-nez v2, :cond_1

    return v0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public static isBase64(B)Z
    .locals 2

    const/16 v0, 0x3d

    if-eq p0, v0, :cond_1

    if-ltz p0, :cond_0

    .line 458
    sget-object v0, Lnet/oauth/signature/Base64;->base64ToInt:[B

    array-length v1, v0

    if-ge p0, v1, :cond_0

    aget-byte p0, v0, p0

    const/4 v0, -0x1

    if-ne p0, v0, :cond_1

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method private static isWhiteSpace(B)Z
    .locals 1

    const/16 v0, 0x9

    if-eq p0, v0, :cond_0

    const/16 v0, 0xa

    if-eq p0, v0, :cond_0

    const/16 v0, 0xd

    if-eq p0, v0, :cond_0

    const/16 v0, 0x20

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private resizeBuf()V
    .locals 4

    .line 251
    iget-object v0, p0, Lnet/oauth/signature/Base64;->buf:[B

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/16 v0, 0x2000

    new-array v0, v0, [B

    .line 252
    iput-object v0, p0, Lnet/oauth/signature/Base64;->buf:[B

    .line 253
    iput v1, p0, Lnet/oauth/signature/Base64;->pos:I

    .line 254
    iput v1, p0, Lnet/oauth/signature/Base64;->readPos:I

    goto :goto_0

    .line 256
    :cond_0
    array-length v2, v0

    mul-int/lit8 v2, v2, 0x2

    new-array v2, v2, [B

    .line 257
    array-length v3, v0

    invoke-static {v0, v1, v2, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 258
    iput-object v2, p0, Lnet/oauth/signature/Base64;->buf:[B

    :goto_0
    return-void
.end method

.method static toIntegerBytes(Ljava/math/BigInteger;)[B
    .locals 5

    .line 687
    invoke-virtual {p0}, Ljava/math/BigInteger;->bitLength()I

    move-result v0

    add-int/lit8 v0, v0, 0x7

    shr-int/lit8 v0, v0, 0x3

    shl-int/lit8 v0, v0, 0x3

    .line 690
    invoke-virtual {p0}, Ljava/math/BigInteger;->toByteArray()[B

    move-result-object v1

    .line 692
    invoke-virtual {p0}, Ljava/math/BigInteger;->bitLength()I

    move-result v2

    rem-int/lit8 v2, v2, 0x8

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    .line 693
    invoke-virtual {p0}, Ljava/math/BigInteger;->bitLength()I

    move-result v2

    div-int/lit8 v2, v2, 0x8

    add-int/2addr v2, v3

    div-int/lit8 v4, v0, 0x8

    if-ne v2, v4, :cond_0

    return-object v1

    :cond_0
    const/4 v2, 0x0

    .line 699
    array-length v4, v1

    .line 702
    invoke-virtual {p0}, Ljava/math/BigInteger;->bitLength()I

    move-result p0

    rem-int/lit8 p0, p0, 0x8

    if-nez p0, :cond_1

    add-int/lit8 v4, v4, -0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    .line 707
    :goto_0
    div-int/lit8 v0, v0, 0x8

    sub-int p0, v0, v4

    .line 708
    new-array v0, v0, [B

    .line 710
    invoke-static {v1, v3, v0, p0, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method


# virtual methods
.method avail()I
    .locals 2

    .line 247
    iget-object v0, p0, Lnet/oauth/signature/Base64;->buf:[B

    if-eqz v0, :cond_0

    iget v0, p0, Lnet/oauth/signature/Base64;->pos:I

    iget v1, p0, Lnet/oauth/signature/Base64;->readPos:I

    sub-int/2addr v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method decode([BII)V
    .locals 7

    .line 407
    iget-boolean v0, p0, Lnet/oauth/signature/Base64;->eof:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    if-gez p3, :cond_1

    .line 411
    iput-boolean v0, p0, Lnet/oauth/signature/Base64;->eof:Z

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-lt v1, p3, :cond_2

    return-void

    .line 414
    :cond_2
    iget-object v2, p0, Lnet/oauth/signature/Base64;->buf:[B

    if-eqz v2, :cond_3

    array-length v2, v2

    iget v3, p0, Lnet/oauth/signature/Base64;->pos:I

    sub-int/2addr v2, v3

    iget v3, p0, Lnet/oauth/signature/Base64;->decodeSize:I

    if-ge v2, v3, :cond_4

    .line 415
    :cond_3
    invoke-direct {p0}, Lnet/oauth/signature/Base64;->resizeBuf()V

    :cond_4
    add-int/lit8 v2, p2, 0x1

    .line 417
    aget-byte p2, p1, p2

    const/16 v3, 0x3d

    if-ne p2, v3, :cond_7

    .line 419
    iget p1, p0, Lnet/oauth/signature/Base64;->x:I

    shl-int/lit8 p1, p1, 0x6

    iput p1, p0, Lnet/oauth/signature/Base64;->x:I

    .line 420
    iget p2, p0, Lnet/oauth/signature/Base64;->modulus:I

    const/4 p3, 0x2

    if-eq p2, p3, :cond_6

    const/4 p3, 0x3

    if-eq p2, p3, :cond_5

    goto :goto_1

    .line 426
    :cond_5
    iget-object p2, p0, Lnet/oauth/signature/Base64;->buf:[B

    iget p3, p0, Lnet/oauth/signature/Base64;->pos:I

    add-int/lit8 v1, p3, 0x1

    iput v1, p0, Lnet/oauth/signature/Base64;->pos:I

    shr-int/lit8 v2, p1, 0x10

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, p2, p3

    add-int/lit8 p3, v1, 0x1

    .line 427
    iput p3, p0, Lnet/oauth/signature/Base64;->pos:I

    shr-int/lit8 p1, p1, 0x8

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    aput-byte p1, p2, v1

    goto :goto_1

    :cond_6
    shl-int/lit8 p1, p1, 0x6

    .line 422
    iput p1, p0, Lnet/oauth/signature/Base64;->x:I

    .line 423
    iget-object p2, p0, Lnet/oauth/signature/Base64;->buf:[B

    iget p3, p0, Lnet/oauth/signature/Base64;->pos:I

    add-int/lit8 v1, p3, 0x1

    iput v1, p0, Lnet/oauth/signature/Base64;->pos:I

    shr-int/lit8 p1, p1, 0x10

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    aput-byte p1, p2, p3

    .line 431
    :goto_1
    iput-boolean v0, p0, Lnet/oauth/signature/Base64;->eof:Z

    return-void

    :cond_7
    if-ltz p2, :cond_8

    .line 434
    sget-object v3, Lnet/oauth/signature/Base64;->base64ToInt:[B

    array-length v4, v3

    if-ge p2, v4, :cond_8

    .line 435
    aget-byte p2, v3, p2

    if-ltz p2, :cond_8

    .line 437
    iget v3, p0, Lnet/oauth/signature/Base64;->modulus:I

    add-int/2addr v3, v0

    iput v3, p0, Lnet/oauth/signature/Base64;->modulus:I

    rem-int/lit8 v3, v3, 0x4

    iput v3, p0, Lnet/oauth/signature/Base64;->modulus:I

    .line 438
    iget v4, p0, Lnet/oauth/signature/Base64;->x:I

    shl-int/lit8 v4, v4, 0x6

    add-int/2addr v4, p2

    iput v4, p0, Lnet/oauth/signature/Base64;->x:I

    if-nez v3, :cond_8

    .line 440
    iget-object p2, p0, Lnet/oauth/signature/Base64;->buf:[B

    iget v3, p0, Lnet/oauth/signature/Base64;->pos:I

    add-int/lit8 v5, v3, 0x1

    iput v5, p0, Lnet/oauth/signature/Base64;->pos:I

    shr-int/lit8 v6, v4, 0x10

    and-int/lit16 v6, v6, 0xff

    int-to-byte v6, v6

    aput-byte v6, p2, v3

    add-int/lit8 v3, v5, 0x1

    .line 441
    iput v3, p0, Lnet/oauth/signature/Base64;->pos:I

    shr-int/lit8 v6, v4, 0x8

    and-int/lit16 v6, v6, 0xff

    int-to-byte v6, v6

    aput-byte v6, p2, v5

    add-int/lit8 v5, v3, 0x1

    .line 442
    iput v5, p0, Lnet/oauth/signature/Base64;->pos:I

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    aput-byte v4, p2, v3

    :cond_8
    add-int/lit8 v1, v1, 0x1

    move p2, v2

    goto/16 :goto_0
.end method

.method public decode([B)[B
    .locals 0

    .line 525
    invoke-static {p1}, Lnet/oauth/signature/Base64;->decodeBase64([B)[B

    move-result-object p1

    return-object p1
.end method

.method encode([BII)V
    .locals 9

    .line 330
    iget-boolean v0, p0, Lnet/oauth/signature/Base64;->eof:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-gez p3, :cond_5

    .line 337
    iput-boolean v1, p0, Lnet/oauth/signature/Base64;->eof:Z

    .line 338
    iget-object p1, p0, Lnet/oauth/signature/Base64;->buf:[B

    if-eqz p1, :cond_1

    array-length p1, p1

    iget p2, p0, Lnet/oauth/signature/Base64;->pos:I

    sub-int/2addr p1, p2

    iget p2, p0, Lnet/oauth/signature/Base64;->encodeSize:I

    if-ge p1, p2, :cond_2

    .line 339
    :cond_1
    invoke-direct {p0}, Lnet/oauth/signature/Base64;->resizeBuf()V

    .line 341
    :cond_2
    iget p1, p0, Lnet/oauth/signature/Base64;->modulus:I

    const/16 p2, 0x3d

    if-eq p1, v1, :cond_4

    const/4 p3, 0x2

    if-eq p1, p3, :cond_3

    goto :goto_0

    .line 350
    :cond_3
    iget-object p1, p0, Lnet/oauth/signature/Base64;->buf:[B

    iget v1, p0, Lnet/oauth/signature/Base64;->pos:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lnet/oauth/signature/Base64;->pos:I

    sget-object v3, Lnet/oauth/signature/Base64;->intToBase64:[B

    iget v4, p0, Lnet/oauth/signature/Base64;->x:I

    shr-int/lit8 v5, v4, 0xa

    and-int/lit8 v5, v5, 0x3f

    aget-byte v5, v3, v5

    aput-byte v5, p1, v1

    add-int/lit8 v1, v2, 0x1

    .line 351
    iput v1, p0, Lnet/oauth/signature/Base64;->pos:I

    shr-int/lit8 v5, v4, 0x4

    and-int/lit8 v5, v5, 0x3f

    aget-byte v5, v3, v5

    aput-byte v5, p1, v2

    add-int/lit8 v2, v1, 0x1

    .line 352
    iput v2, p0, Lnet/oauth/signature/Base64;->pos:I

    shl-int/lit8 p3, v4, 0x2

    and-int/lit8 p3, p3, 0x3f

    aget-byte p3, v3, p3

    aput-byte p3, p1, v1

    add-int/lit8 p3, v2, 0x1

    .line 353
    iput p3, p0, Lnet/oauth/signature/Base64;->pos:I

    aput-byte p2, p1, v2

    goto :goto_0

    .line 343
    :cond_4
    iget-object p1, p0, Lnet/oauth/signature/Base64;->buf:[B

    iget p3, p0, Lnet/oauth/signature/Base64;->pos:I

    add-int/lit8 v1, p3, 0x1

    iput v1, p0, Lnet/oauth/signature/Base64;->pos:I

    sget-object v2, Lnet/oauth/signature/Base64;->intToBase64:[B

    iget v3, p0, Lnet/oauth/signature/Base64;->x:I

    shr-int/lit8 v4, v3, 0x2

    and-int/lit8 v4, v4, 0x3f

    aget-byte v4, v2, v4

    aput-byte v4, p1, p3

    add-int/lit8 p3, v1, 0x1

    .line 344
    iput p3, p0, Lnet/oauth/signature/Base64;->pos:I

    shl-int/lit8 v3, v3, 0x4

    and-int/lit8 v3, v3, 0x3f

    aget-byte v2, v2, v3

    aput-byte v2, p1, v1

    add-int/lit8 v1, p3, 0x1

    .line 345
    iput v1, p0, Lnet/oauth/signature/Base64;->pos:I

    aput-byte p2, p1, p3

    add-int/lit8 p3, v1, 0x1

    .line 346
    iput p3, p0, Lnet/oauth/signature/Base64;->pos:I

    aput-byte p2, p1, v1

    .line 356
    :goto_0
    iget p1, p0, Lnet/oauth/signature/Base64;->lineLength:I

    if-lez p1, :cond_6

    .line 357
    iget-object p1, p0, Lnet/oauth/signature/Base64;->lineSeparator:[B

    iget-object p2, p0, Lnet/oauth/signature/Base64;->buf:[B

    iget p3, p0, Lnet/oauth/signature/Base64;->pos:I

    array-length v1, p1

    invoke-static {p1, v0, p2, p3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 358
    iget p1, p0, Lnet/oauth/signature/Base64;->pos:I

    iget-object p2, p0, Lnet/oauth/signature/Base64;->lineSeparator:[B

    array-length p2, p2

    add-int/2addr p1, p2

    iput p1, p0, Lnet/oauth/signature/Base64;->pos:I

    goto :goto_2

    :cond_5
    const/4 v2, 0x0

    :goto_1
    if-lt v2, p3, :cond_7

    :cond_6
    :goto_2
    return-void

    .line 362
    :cond_7
    iget-object v3, p0, Lnet/oauth/signature/Base64;->buf:[B

    if-eqz v3, :cond_8

    array-length v3, v3

    iget v4, p0, Lnet/oauth/signature/Base64;->pos:I

    sub-int/2addr v3, v4

    iget v4, p0, Lnet/oauth/signature/Base64;->encodeSize:I

    if-ge v3, v4, :cond_9

    .line 363
    :cond_8
    invoke-direct {p0}, Lnet/oauth/signature/Base64;->resizeBuf()V

    .line 365
    :cond_9
    iget v3, p0, Lnet/oauth/signature/Base64;->modulus:I

    add-int/2addr v3, v1

    iput v3, p0, Lnet/oauth/signature/Base64;->modulus:I

    rem-int/lit8 v3, v3, 0x3

    iput v3, p0, Lnet/oauth/signature/Base64;->modulus:I

    add-int/lit8 v3, p2, 0x1

    .line 366
    aget-byte p2, p1, p2

    if-gez p2, :cond_a

    add-int/lit16 p2, p2, 0x100

    .line 368
    :cond_a
    iget v4, p0, Lnet/oauth/signature/Base64;->x:I

    shl-int/lit8 v4, v4, 0x8

    add-int/2addr v4, p2

    iput v4, p0, Lnet/oauth/signature/Base64;->x:I

    .line 369
    iget p2, p0, Lnet/oauth/signature/Base64;->modulus:I

    if-nez p2, :cond_b

    .line 370
    iget-object p2, p0, Lnet/oauth/signature/Base64;->buf:[B

    iget v5, p0, Lnet/oauth/signature/Base64;->pos:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lnet/oauth/signature/Base64;->pos:I

    sget-object v7, Lnet/oauth/signature/Base64;->intToBase64:[B

    shr-int/lit8 v8, v4, 0x12

    and-int/lit8 v8, v8, 0x3f

    aget-byte v8, v7, v8

    aput-byte v8, p2, v5

    add-int/lit8 v5, v6, 0x1

    .line 371
    iput v5, p0, Lnet/oauth/signature/Base64;->pos:I

    shr-int/lit8 v8, v4, 0xc

    and-int/lit8 v8, v8, 0x3f

    aget-byte v8, v7, v8

    aput-byte v8, p2, v6

    add-int/lit8 v6, v5, 0x1

    .line 372
    iput v6, p0, Lnet/oauth/signature/Base64;->pos:I

    shr-int/lit8 v8, v4, 0x6

    and-int/lit8 v8, v8, 0x3f

    aget-byte v8, v7, v8

    aput-byte v8, p2, v5

    add-int/lit8 v5, v6, 0x1

    .line 373
    iput v5, p0, Lnet/oauth/signature/Base64;->pos:I

    and-int/lit8 v4, v4, 0x3f

    aget-byte v4, v7, v4

    aput-byte v4, p2, v6

    .line 374
    iget v4, p0, Lnet/oauth/signature/Base64;->currentLinePos:I

    add-int/lit8 v4, v4, 0x4

    iput v4, p0, Lnet/oauth/signature/Base64;->currentLinePos:I

    .line 375
    iget v6, p0, Lnet/oauth/signature/Base64;->lineLength:I

    if-lez v6, :cond_b

    if-gt v6, v4, :cond_b

    .line 376
    iget-object v4, p0, Lnet/oauth/signature/Base64;->lineSeparator:[B

    array-length v6, v4

    invoke-static {v4, v0, p2, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 377
    iget p2, p0, Lnet/oauth/signature/Base64;->pos:I

    iget-object v4, p0, Lnet/oauth/signature/Base64;->lineSeparator:[B

    array-length v4, v4

    add-int/2addr p2, v4

    iput p2, p0, Lnet/oauth/signature/Base64;->pos:I

    .line 378
    iput v0, p0, Lnet/oauth/signature/Base64;->currentLinePos:I

    :cond_b
    add-int/lit8 v2, v2, 0x1

    move p2, v3

    goto/16 :goto_1
.end method

.method public encode([B)[B
    .locals 1

    const/4 v0, 0x0

    .line 648
    invoke-static {p1, v0}, Lnet/oauth/signature/Base64;->encodeBase64([BZ)[B

    move-result-object p1

    return-object p1
.end method

.method hasData()Z
    .locals 1

    .line 240
    iget-object v0, p0, Lnet/oauth/signature/Base64;->buf:[B

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method readResults([BII)I
    .locals 3

    .line 275
    iget-object v0, p0, Lnet/oauth/signature/Base64;->buf:[B

    if-eqz v0, :cond_2

    .line 276
    invoke-virtual {p0}, Lnet/oauth/signature/Base64;->avail()I

    move-result v0

    invoke-static {v0, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 277
    iget-object v0, p0, Lnet/oauth/signature/Base64;->buf:[B

    const/4 v1, 0x0

    if-eq v0, p1, :cond_0

    .line 278
    iget v2, p0, Lnet/oauth/signature/Base64;->readPos:I

    invoke-static {v0, v2, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 279
    iget p1, p0, Lnet/oauth/signature/Base64;->readPos:I

    add-int/2addr p1, p3

    iput p1, p0, Lnet/oauth/signature/Base64;->readPos:I

    .line 280
    iget p2, p0, Lnet/oauth/signature/Base64;->pos:I

    if-lt p1, p2, :cond_1

    .line 281
    iput-object v1, p0, Lnet/oauth/signature/Base64;->buf:[B

    goto :goto_0

    .line 286
    :cond_0
    iput-object v1, p0, Lnet/oauth/signature/Base64;->buf:[B

    :cond_1
    :goto_0
    return p3

    .line 290
    :cond_2
    iget-boolean p1, p0, Lnet/oauth/signature/Base64;->eof:Z

    if-eqz p1, :cond_3

    const/4 p1, -0x1

    goto :goto_1

    :cond_3
    const/4 p1, 0x0

    :goto_1
    return p1
.end method

.method setInitialBuffer([BII)V
    .locals 1

    if-eqz p1, :cond_0

    .line 306
    array-length v0, p1

    if-ne v0, p3, :cond_0

    .line 307
    iput-object p1, p0, Lnet/oauth/signature/Base64;->buf:[B

    .line 308
    iput p2, p0, Lnet/oauth/signature/Base64;->pos:I

    .line 309
    iput p2, p0, Lnet/oauth/signature/Base64;->readPos:I

    :cond_0
    return-void
.end method
