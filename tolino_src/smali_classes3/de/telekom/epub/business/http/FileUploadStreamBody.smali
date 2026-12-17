.class public final Lde/telekom/epub/business/http/FileUploadStreamBody;
.super Lorg/apache/http/entity/mime/content/FileBody;
.source "FileUploadStreamBody.java"


# static fields
.field public static final DEFAULT_BUFFER_SIZE:I = 0x400

.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final file:Ljava/io/File;

.field private progressListener:Lde/telekom/epub/business/listener/BusinessProgressListener;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 25
    const-class v0, Lde/telekom/epub/business/http/FileUploadStreamBody;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/http/FileUploadStreamBody;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Lde/telekom/epub/business/listener/BusinessProgressListener;)V
    .locals 1

    .line 46
    invoke-direct {p0, p1}, Lorg/apache/http/entity/mime/content/FileBody;-><init>(Ljava/io/File;)V

    const/4 v0, 0x0

    .line 26
    iput-object v0, p0, Lde/telekom/epub/business/http/FileUploadStreamBody;->progressListener:Lde/telekom/epub/business/listener/BusinessProgressListener;

    .line 47
    iput-object p1, p0, Lde/telekom/epub/business/http/FileUploadStreamBody;->file:Ljava/io/File;

    .line 48
    iput-object p2, p0, Lde/telekom/epub/business/http/FileUploadStreamBody;->progressListener:Lde/telekom/epub/business/listener/BusinessProgressListener;

    return-void
.end method

.method private static writeDataToOutputstream(Ljava/io/OutputStream;[BI)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 37
    invoke-virtual {p0, p1, v0, p2}, Ljava/io/OutputStream;->write([BII)V

    .line 39
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 40
    sget-object p0, Lde/telekom/epub/business/http/FileUploadStreamBody;->LOG_TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Written: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method


# virtual methods
.method public getCharset()Ljava/lang/String;
    .locals 1

    const-string v0, "UTF-8"

    return-object v0
.end method

.method public getTransferEncoding()Ljava/lang/String;
    .locals 1

    const-string v0, "binary"

    return-object v0
.end method

.method public writeTo(Ljava/io/OutputStream;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "cannot close"

    if-eqz p1, :cond_6

    .line 69
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 70
    sget-object v1, Lde/telekom/epub/business/http/FileUploadStreamBody;->LOG_TAG:Ljava/lang/String;

    const-string v2, "writeTo()"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    :cond_0
    new-instance v1, Ljava/io/FileInputStream;

    iget-object v2, p0, Lde/telekom/epub/business/http/FileUploadStreamBody;->file:Ljava/io/File;

    invoke-direct {v1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/16 v2, 0x4000

    :try_start_0
    new-array v2, v2, [B

    .line 76
    iget-object v3, p0, Lde/telekom/epub/business/http/FileUploadStreamBody;->progressListener:Lde/telekom/epub/business/listener/BusinessProgressListener;

    const/4 v4, -0x1

    if-eqz v3, :cond_4

    .line 77
    iget-object v3, p0, Lde/telekom/epub/business/http/FileUploadStreamBody;->file:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v3, v5, v7

    if-gez v3, :cond_1

    .line 79
    iget-object v3, p0, Lde/telekom/epub/business/http/FileUploadStreamBody;->progressListener:Lde/telekom/epub/business/listener/BusinessProgressListener;

    invoke-virtual {v3, v7, v8}, Lde/telekom/epub/business/listener/BusinessProgressListener;->setTotalLength(J)V

    goto :goto_0

    .line 81
    :cond_1
    iget-object v3, p0, Lde/telekom/epub/business/http/FileUploadStreamBody;->progressListener:Lde/telekom/epub/business/listener/BusinessProgressListener;

    invoke-virtual {v3, v5, v6}, Lde/telekom/epub/business/listener/BusinessProgressListener;->setTotalLength(J)V

    .line 83
    :goto_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 84
    sget-object v3, Lde/telekom/epub/business/http/FileUploadStreamBody;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Total Length: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    sget-object v3, Lde/telekom/epub/business/http/FileUploadStreamBody;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Local File: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lde/telekom/epub/business/http/FileUploadStreamBody;->file:Ljava/io/File;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    :cond_2
    :goto_1
    invoke-virtual {v1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-eq v3, v4, :cond_3

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v5

    if-nez v5, :cond_3

    .line 88
    invoke-static {p1, v2, v3}, Lde/telekom/epub/business/http/FileUploadStreamBody;->writeDataToOutputstream(Ljava/io/OutputStream;[BI)V

    .line 89
    iget-object v5, p0, Lde/telekom/epub/business/http/FileUploadStreamBody;->progressListener:Lde/telekom/epub/business/listener/BusinessProgressListener;

    int-to-long v6, v3

    invoke-virtual {v5, v6, v7}, Lde/telekom/epub/business/listener/BusinessProgressListener;->addProgress(J)V

    goto :goto_1

    .line 91
    :cond_3
    iget-object p1, p0, Lde/telekom/epub/business/http/FileUploadStreamBody;->progressListener:Lde/telekom/epub/business/listener/BusinessProgressListener;

    invoke-virtual {p1}, Lde/telekom/epub/business/listener/BusinessProgressListener;->onCallFinished()V

    goto :goto_3

    .line 93
    :cond_4
    :goto_2
    invoke-virtual {v1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-eq v3, v4, :cond_5

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v5

    if-nez v5, :cond_5

    .line 94
    invoke-static {p1, v2, v3}, Lde/telekom/epub/business/http/FileUploadStreamBody;->writeDataToOutputstream(Ljava/io/OutputStream;[BI)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 99
    :cond_5
    :goto_3
    :try_start_1
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_4

    :catch_0
    move-exception p1

    .line 101
    sget-object v1, Lde/telekom/epub/business/http/FileUploadStreamBody;->LOG_TAG:Ljava/lang/String;

    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_4
    return-void

    :catchall_0
    move-exception p1

    .line 99
    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_5

    :catch_1
    move-exception v1

    .line 101
    sget-object v2, Lde/telekom/epub/business/http/FileUploadStreamBody;->LOG_TAG:Ljava/lang/String;

    invoke-static {v2, v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 103
    :goto_5
    throw p1

    .line 67
    :cond_6
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Output stream may not be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_7

    :goto_6
    throw p1

    :goto_7
    goto :goto_6
.end method
