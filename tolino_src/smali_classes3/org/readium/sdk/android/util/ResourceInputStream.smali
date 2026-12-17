.class public Lorg/readium/sdk/android/util/ResourceInputStream;
.super Ljava/io/InputStream;
.source "ResourceInputStream.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ResourceInputStream"


# instance fields
.field private final __nativePtr:J

.field private mClosed:Z


# direct methods
.method private constructor <init>(J)V
    .locals 1

    .line 36
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    const/4 v0, 0x0

    .line 33
    iput-boolean v0, p0, Lorg/readium/sdk/android/util/ResourceInputStream;->mClosed:Z

    .line 37
    iput-wide p1, p0, Lorg/readium/sdk/android/util/ResourceInputStream;->__nativePtr:J

    return-void
.end method

.method private static createResourceInputStream(J)Lorg/readium/sdk/android/util/ResourceInputStream;
    .locals 1

    .line 41
    new-instance v0, Lorg/readium/sdk/android/util/ResourceInputStream;

    invoke-direct {v0, p0, p1}, Lorg/readium/sdk/android/util/ResourceInputStream;-><init>(J)V

    return-object v0
.end method

.method private native nativeAvailable(J)J
.end method

.method private native nativeClose(J)V
.end method

.method private native nativeGetAllBytes(J)[B
.end method

.method private native nativeGetBytes(JJ)[B
.end method

.method private native nativeGetBytesX(JJ[B)J
.end method

.method private native nativeGetRangeBytes(JJJ)[B
.end method

.method private native nativeGetRangeBytesX(JJJ[B)J
.end method

.method private native nativeMark(J)V
.end method

.method private native nativeReset(JZ)V
.end method

.method private native nativeSkip(JJ)V
.end method


# virtual methods
.method public available()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    iget-wide v0, p0, Lorg/readium/sdk/android/util/ResourceInputStream;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/util/ResourceInputStream;->nativeAvailable(J)J

    move-result-wide v0

    long-to-int v1, v0

    return v1
.end method

.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 46
    iget-boolean v0, p0, Lorg/readium/sdk/android/util/ResourceInputStream;->mClosed:Z

    if-nez v0, :cond_0

    .line 47
    iget-wide v0, p0, Lorg/readium/sdk/android/util/ResourceInputStream;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/util/ResourceInputStream;->nativeClose(J)V

    const/4 v0, 0x1

    .line 48
    iput-boolean v0, p0, Lorg/readium/sdk/android/util/ResourceInputStream;->mClosed:Z

    :cond_0
    return-void
.end method

.method public getAllBytes()[B
    .locals 2

    .line 144
    iget-wide v0, p0, Lorg/readium/sdk/android/util/ResourceInputStream;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/util/ResourceInputStream;->nativeGetAllBytes(J)[B

    move-result-object v0

    return-object v0
.end method

.method public getRangeBytes(JJ)[B
    .locals 7

    .line 152
    iget-wide v1, p0, Lorg/readium/sdk/android/util/ResourceInputStream;->__nativePtr:J

    move-object v0, p0

    move-wide v3, p1

    move-wide v5, p3

    invoke-direct/range {v0 .. v6}, Lorg/readium/sdk/android/util/ResourceInputStream;->nativeGetRangeBytes(JJJ)[B

    move-result-object p1

    return-object p1
.end method

.method public getRangeBytesX(JJ[B)J
    .locals 8

    .line 156
    iget-wide v1, p0, Lorg/readium/sdk/android/util/ResourceInputStream;->__nativePtr:J

    move-object v0, p0

    move-wide v3, p1

    move-wide v5, p3

    move-object v7, p5

    invoke-direct/range {v0 .. v7}, Lorg/readium/sdk/android/util/ResourceInputStream;->nativeGetRangeBytesX(JJJ[B)J

    move-result-wide p1

    return-wide p1
.end method

.method public mark(I)V
    .locals 2

    .line 111
    sget-object p1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v0, "!!! ResourceInputStream void mark(int readLimit) "

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 114
    iget-wide v0, p0, Lorg/readium/sdk/android/util/ResourceInputStream;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/util/ResourceInputStream;->nativeMark(J)V

    return-void
.end method

.method public markSupported()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public read()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 60
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "!!! ResourceInputStream int read() "

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 v0, 0x1

    new-array v1, v0, [B

    .line 63
    invoke-virtual {p0, v1}, Lorg/readium/sdk/android/util/ResourceInputStream;->read([B)I

    move-result v2

    if-ne v2, v0, :cond_0

    const/4 v0, 0x0

    .line 64
    aget-byte v0, v1, v0

    return v0

    :cond_0
    const/4 v0, -0x1

    return v0
.end method

.method public read([BII)I
    .locals 4

    .line 87
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "!!! ResourceInputStream int read(byte[] buffer, int offset, int length) "

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 89
    iget-wide v0, p0, Lorg/readium/sdk/android/util/ResourceInputStream;->__nativePtr:J

    int-to-long v2, p3

    invoke-direct {p0, v0, v1, v2, v3}, Lorg/readium/sdk/android/util/ResourceInputStream;->nativeGetBytes(JJ)[B

    move-result-object p3

    .line 91
    array-length v0, p3

    if-lez v0, :cond_0

    const/4 v0, 0x0

    .line 92
    array-length v1, p3

    invoke-static {p3, v0, p1, p2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 97
    array-length p1, p3

    return p1

    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method public read(I)[B
    .locals 4

    .line 72
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "!!! ResourceInputStream int read(int length) "

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 74
    iget-wide v0, p0, Lorg/readium/sdk/android/util/ResourceInputStream;->__nativePtr:J

    int-to-long v2, p1

    invoke-direct {p0, v0, v1, v2, v3}, Lorg/readium/sdk/android/util/ResourceInputStream;->nativeGetBytes(JJ)[B

    move-result-object p1

    return-object p1
.end method

.method public readX(J[B)J
    .locals 8

    .line 79
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "!!! ResourceInputStream int readX(int length, byte[] barray) "

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 81
    iget-wide v3, p0, Lorg/readium/sdk/android/util/ResourceInputStream;->__nativePtr:J

    move-object v2, p0

    move-wide v5, p1

    move-object v7, p3

    invoke-direct/range {v2 .. v7}, Lorg/readium/sdk/android/util/ResourceInputStream;->nativeGetBytesX(JJ[B)J

    move-result-wide p1

    return-wide p1
.end method

.method public reset()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 103
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "!!! ResourceInputStream void reset() "

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 105
    iget-wide v0, p0, Lorg/readium/sdk/android/util/ResourceInputStream;->__nativePtr:J

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lorg/readium/sdk/android/util/ResourceInputStream;->nativeReset(JZ)V

    return-void
.end method

.method public seek(I)J
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 133
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "!!! ResourceInputStream long seek(int position) "

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 135
    iget-wide v0, p0, Lorg/readium/sdk/android/util/ResourceInputStream;->__nativePtr:J

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lorg/readium/sdk/android/util/ResourceInputStream;->nativeReset(JZ)V

    int-to-long v0, p1

    .line 136
    invoke-virtual {p0, v0, v1}, Lorg/readium/sdk/android/util/ResourceInputStream;->skip(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public skip(J)J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 125
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "!!! ResourceInputStream long skip(long byteCount) "

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 127
    iget-wide v0, p0, Lorg/readium/sdk/android/util/ResourceInputStream;->__nativePtr:J

    long-to-int v2, p1

    int-to-long v2, v2

    invoke-direct {p0, v0, v1, v2, v3}, Lorg/readium/sdk/android/util/ResourceInputStream;->nativeSkip(JJ)V

    return-wide p1
.end method
