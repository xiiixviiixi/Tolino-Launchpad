.class public final Lcom/hughes/android/dictionary/engine/HtmlEntry$LazyHtmlLoader;
.super Ljava/lang/Object;
.source "HtmlEntry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hughes/android/dictionary/engine/HtmlEntry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "LazyHtmlLoader"
.end annotation


# instance fields
.field volatile htmlRef:Ljava/lang/ref/SoftReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/SoftReference<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final numBytes:I

.field final numZipBytes:I

.field final offset:J

.field final raf:Ljava/io/RandomAccessFile;


# direct methods
.method private constructor <init>(Ljava/io/RandomAccessFile;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 197
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 195
    new-instance v0, Ljava/lang/ref/SoftReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/hughes/android/dictionary/engine/HtmlEntry$LazyHtmlLoader;->htmlRef:Ljava/lang/ref/SoftReference;

    .line 198
    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/HtmlEntry$LazyHtmlLoader;->raf:Ljava/io/RandomAccessFile;

    .line 199
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readInt()I

    move-result v0

    iput v0, p0, Lcom/hughes/android/dictionary/engine/HtmlEntry$LazyHtmlLoader;->numBytes:I

    .line 200
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readInt()I

    move-result v0

    iput v0, p0, Lcom/hughes/android/dictionary/engine/HtmlEntry$LazyHtmlLoader;->numZipBytes:I

    .line 201
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hughes/android/dictionary/engine/HtmlEntry$LazyHtmlLoader;->offset:J

    .line 202
    iget v0, p0, Lcom/hughes/android/dictionary/engine/HtmlEntry$LazyHtmlLoader;->numZipBytes:I

    invoke-virtual {p1, v0}, Ljava/io/RandomAccessFile;->skipBytes(I)I

    return-void
.end method

.method synthetic constructor <init>(Ljava/io/RandomAccessFile;Lcom/hughes/android/dictionary/engine/HtmlEntry$1;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 188
    invoke-direct {p0, p1}, Lcom/hughes/android/dictionary/engine/HtmlEntry$LazyHtmlLoader;-><init>(Ljava/io/RandomAccessFile;)V

    return-void
.end method


# virtual methods
.method public getHtml()Ljava/lang/String;
    .locals 6

    .line 206
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/HtmlEntry$LazyHtmlLoader;->htmlRef:Ljava/lang/ref/SoftReference;

    invoke-virtual {v0}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_0

    return-object v0

    .line 210
    :cond_0
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Loading Html: numBytes="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/hughes/android/dictionary/engine/HtmlEntry$LazyHtmlLoader;->numBytes:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", numZipBytes="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/hughes/android/dictionary/engine/HtmlEntry$LazyHtmlLoader;->numZipBytes:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 211
    iget v0, p0, Lcom/hughes/android/dictionary/engine/HtmlEntry$LazyHtmlLoader;->numBytes:I

    new-array v0, v0, [B

    .line 212
    iget v1, p0, Lcom/hughes/android/dictionary/engine/HtmlEntry$LazyHtmlLoader;->numZipBytes:I

    new-array v1, v1, [B

    .line 213
    iget-object v2, p0, Lcom/hughes/android/dictionary/engine/HtmlEntry$LazyHtmlLoader;->raf:Ljava/io/RandomAccessFile;

    monitor-enter v2

    .line 215
    :try_start_0
    iget-object v3, p0, Lcom/hughes/android/dictionary/engine/HtmlEntry$LazyHtmlLoader;->raf:Ljava/io/RandomAccessFile;

    iget-wide v4, p0, Lcom/hughes/android/dictionary/engine/HtmlEntry$LazyHtmlLoader;->offset:J

    invoke-virtual {v3, v4, v5}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 216
    iget-object v3, p0, Lcom/hughes/android/dictionary/engine/HtmlEntry$LazyHtmlLoader;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v3, v1}, Ljava/io/RandomAccessFile;->read([B)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 220
    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 222
    :try_start_2
    invoke-static {v1, v0}, Lcom/hughes/util/StringUtil;->unzipFully([B[B)V

    .line 223
    new-instance v1, Ljava/lang/String;

    const-string v2, "UTF-8"

    invoke-direct {v1, v0, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 227
    new-instance v0, Ljava/lang/ref/SoftReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/hughes/android/dictionary/engine/HtmlEntry$LazyHtmlLoader;->htmlRef:Ljava/lang/ref/SoftReference;

    return-object v1

    :catch_0
    move-exception v0

    .line 225
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :catchall_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    .line 218
    :try_start_3
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 220
    :goto_0
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method
