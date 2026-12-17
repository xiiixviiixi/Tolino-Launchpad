.class public Lnet/oauth/client/ExcerptInputStream;
.super Ljava/io/BufferedInputStream;
.source "ExcerptInputStream.java"


# static fields
.field public static final ELLIPSIS:[B

.field private static final LIMIT:I = 0x400


# instance fields
.field private excerpt:[B


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, " ..."

    .line 15
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    sput-object v0, Lnet/oauth/client/ExcerptInputStream;->ELLIPSIS:[B

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 18
    invoke-direct {p0, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 35
    sget-object p1, Lnet/oauth/client/ExcerptInputStream;->ELLIPSIS:[B

    array-length p1, p1

    const/16 v0, 0x400

    add-int/2addr p1, v0

    new-array p1, p1, [B

    iput-object p1, p0, Lnet/oauth/client/ExcerptInputStream;->excerpt:[B

    .line 19
    invoke-virtual {p0, v0}, Lnet/oauth/client/ExcerptInputStream;->mark(I)V

    const/4 p1, 0x0

    const/4 v1, 0x0

    .line 22
    :cond_0
    iget-object v2, p0, Lnet/oauth/client/ExcerptInputStream;->excerpt:[B

    rsub-int v3, v1, 0x400

    invoke-virtual {p0, v2, v1, v3}, Lnet/oauth/client/ExcerptInputStream;->read([BII)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1

    add-int/2addr v1, v2

    if-lt v1, v0, :cond_0

    :cond_1
    if-ne v1, v0, :cond_2

    .line 25
    sget-object v0, Lnet/oauth/client/ExcerptInputStream;->ELLIPSIS:[B

    iget-object v2, p0, Lnet/oauth/client/ExcerptInputStream;->excerpt:[B

    array-length v3, v0

    invoke-static {v0, p1, v2, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_0

    .line 27
    :cond_2
    new-array v0, v1, [B

    .line 28
    iget-object v2, p0, Lnet/oauth/client/ExcerptInputStream;->excerpt:[B

    invoke-static {v2, p1, v0, p1, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 29
    iput-object v0, p0, Lnet/oauth/client/ExcerptInputStream;->excerpt:[B

    .line 31
    :goto_0
    invoke-virtual {p0}, Lnet/oauth/client/ExcerptInputStream;->reset()V

    return-void
.end method


# virtual methods
.method public getExcerpt()[B
    .locals 1

    .line 40
    iget-object v0, p0, Lnet/oauth/client/ExcerptInputStream;->excerpt:[B

    return-object v0
.end method
