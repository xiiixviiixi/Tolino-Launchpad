.class public Lde/telekom/epub/business/http/ConnectorDownload;
.super Ljava/lang/Object;
.source "ConnectorDownload.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private cookieHeaderValue:Ljava/lang/String;

.field private dataInputStream:Ljava/io/DataInputStream;

.field private fileOutputStream:Ljava/io/FileOutputStream;

.field private progressListener:Lde/telekom/epub/business/listener/BusinessBaseProgressListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lde/telekom/epub/business/listener/BusinessBaseProgressListener<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final titleOfTheDownload:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 43
    const-class v0, Lde/telekom/epub/business/http/ConnectorDownload;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/http/ConnectorDownload;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/business/listener/BusinessBaseProgressListener;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/listener/BusinessBaseProgressListener<",
            "Ljava/lang/Boolean;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 44
    iput-object v0, p0, Lde/telekom/epub/business/http/ConnectorDownload;->dataInputStream:Ljava/io/DataInputStream;

    .line 45
    iput-object v0, p0, Lde/telekom/epub/business/http/ConnectorDownload;->fileOutputStream:Ljava/io/FileOutputStream;

    .line 46
    iput-object v0, p0, Lde/telekom/epub/business/http/ConnectorDownload;->progressListener:Lde/telekom/epub/business/listener/BusinessBaseProgressListener;

    .line 48
    iput-object v0, p0, Lde/telekom/epub/business/http/ConnectorDownload;->cookieHeaderValue:Ljava/lang/String;

    .line 52
    iput-object p1, p0, Lde/telekom/epub/business/http/ConnectorDownload;->progressListener:Lde/telekom/epub/business/listener/BusinessBaseProgressListener;

    .line 53
    iput-object p2, p0, Lde/telekom/epub/business/http/ConnectorDownload;->titleOfTheDownload:Ljava/lang/String;

    return-void
.end method

.method private checkMemory(Ljava/io/File;Ljava/net/HttpURLConnection;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 68
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    .line 69
    invoke-static {p1}, Lde/telekom/epub/utils/SDCardChecker;->isOnInternalSdcard(Ljava/lang/String;)Z

    move-result v0

    .line 70
    sget-object v1, Lde/telekom/epub/business/http/ConnectorDownload;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "checkMemory: filePath="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "; internalSdcard="

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    invoke-static {v0}, Lde/telekom/epub/utils/SDCardChecker;->isSdcardAccessible(Z)Z

    move-result p1

    if-eqz p1, :cond_2

    if-nez v0, :cond_0

    .line 75
    invoke-static {v0}, Lde/telekom/epub/application/SDCardHelper;->checkAndEstablishDirectoryAvailability(Z)Z

    .line 79
    :cond_0
    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result p1

    int-to-long p1, p1

    .line 80
    invoke-static {v0}, Lde/telekom/epub/utils/SDCardChecker;->getSDCardAvailableSpace(Z)J

    move-result-wide v0

    cmp-long v2, p1, v0

    if-gtz v2, :cond_1

    return-void

    .line 81
    :cond_1
    new-instance v0, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;

    iget-object v1, p0, Lde/telekom/epub/business/http/ConnectorDownload;->titleOfTheDownload:Ljava/lang/String;

    invoke-direct {v0, p1, p2, v1}, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;-><init>(JLjava/lang/String;)V

    throw v0

    .line 72
    :cond_2
    new-instance p1, Lde/telekom/epub/business/exceptions/BackendNoSDCardException;

    invoke-direct {p1}, Lde/telekom/epub/business/exceptions/BackendNoSDCardException;-><init>()V

    throw p1
.end method

.method private cleanUp(Ljava/io/File;Z)V
    .locals 1

    .line 94
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/business/http/ConnectorDownload;->dataInputStream:Ljava/io/DataInputStream;

    if-eqz v0, :cond_0

    .line 95
    iget-object v0, p0, Lde/telekom/epub/business/http/ConnectorDownload;->dataInputStream:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 98
    invoke-static {v0}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 102
    :cond_0
    :goto_0
    :try_start_1
    iget-object v0, p0, Lde/telekom/epub/business/http/ConnectorDownload;->fileOutputStream:Ljava/io/FileOutputStream;

    if-eqz v0, :cond_1

    .line 103
    iget-object v0, p0, Lde/telekom/epub/business/http/ConnectorDownload;->fileOutputStream:Ljava/io/FileOutputStream;

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    .line 106
    invoke-static {v0}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 108
    :cond_1
    :goto_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    if-eqz v0, :cond_3

    if-eqz p2, :cond_3

    .line 109
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 110
    sget-object p2, Lde/telekom/epub/business/http/ConnectorDownload;->LOG_TAG:Ljava/lang/String;

    const-string v0, "######### cleanup deletes the local file"

    invoke-static {p2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    :cond_2
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result p1

    if-nez p1, :cond_3

    .line 114
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 115
    sget-object p1, Lde/telekom/epub/business/http/ConnectorDownload;->LOG_TAG:Ljava/lang/String;

    const-string p2, "Could not delete local file."

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    return-void
.end method

.method private downloadData(Ljava/io/File;Ljava/net/HttpURLConnection;Ljava/io/DataInputStream;Z)Z
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;,
            Ljava/io/IOException;,
            Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;,
            Ljavax/net/ssl/SSLProtocolException;
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 153
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    .line 154
    invoke-virtual {p1}, Ljava/io/File;->createNewFile()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 155
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Local file could not be created"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 159
    :cond_1
    :goto_0
    iput-object p3, p0, Lde/telekom/epub/business/http/ConnectorDownload;->dataInputStream:Ljava/io/DataInputStream;

    const/16 p3, 0x1000

    new-array p3, p3, [B

    const/4 v0, 0x1

    if-eqz p4, :cond_2

    .line 162
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    iput-object v1, p0, Lde/telekom/epub/business/http/ConnectorDownload;->fileOutputStream:Ljava/io/FileOutputStream;

    goto :goto_1

    .line 164
    :cond_2
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    iput-object v1, p0, Lde/telekom/epub/business/http/ConnectorDownload;->fileOutputStream:Ljava/io/FileOutputStream;

    .line 166
    :goto_1
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 167
    sget-object v1, Lde/telekom/epub/business/http/ConnectorDownload;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "##### downloadData -> append: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    sget-object v1, Lde/telekom/epub/business/http/ConnectorDownload;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "##### downloadData -> connection content Length: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 169
    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 168
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 170
    sget-object v1, Lde/telekom/epub/business/http/ConnectorDownload;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "##### downloadData -> target file size: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p1, :cond_3

    const-string v3, "null"

    goto :goto_2

    .line 171
    :cond_3
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    :goto_2
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 170
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 175
    :cond_4
    iget-object v1, p0, Lde/telekom/epub/business/http/ConnectorDownload;->progressListener:Lde/telekom/epub/business/listener/BusinessBaseProgressListener;

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_7

    .line 176
    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result p2

    int-to-long v4, p2

    const-wide/16 v6, 0x0

    cmp-long p2, v4, v6

    if-gez p2, :cond_5

    .line 178
    iget-object p1, p0, Lde/telekom/epub/business/http/ConnectorDownload;->progressListener:Lde/telekom/epub/business/listener/BusinessBaseProgressListener;

    invoke-virtual {p1, v6, v7}, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;->setTotalLength(J)V

    goto :goto_3

    :cond_5
    if-eqz p4, :cond_6

    if-eqz p1, :cond_6

    .line 181
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v6

    add-long/2addr v4, v6

    .line 182
    iget-object p2, p0, Lde/telekom/epub/business/http/ConnectorDownload;->progressListener:Lde/telekom/epub/business/listener/BusinessBaseProgressListener;

    invoke-virtual {p2, v4, v5}, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;->setTotalLength(J)V

    .line 183
    iget-object p2, p0, Lde/telekom/epub/business/http/ConnectorDownload;->progressListener:Lde/telekom/epub/business/listener/BusinessBaseProgressListener;

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v4

    invoke-virtual {p2, v4, v5}, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;->addProgress(J)V

    goto :goto_3

    .line 185
    :cond_6
    iget-object p1, p0, Lde/telekom/epub/business/http/ConnectorDownload;->progressListener:Lde/telekom/epub/business/listener/BusinessBaseProgressListener;

    invoke-virtual {p1, v4, v5}, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;->setTotalLength(J)V

    :goto_3
    const/4 p1, 0x0

    .line 189
    :goto_4
    iget-object p2, p0, Lde/telekom/epub/business/http/ConnectorDownload;->dataInputStream:Ljava/io/DataInputStream;

    invoke-virtual {p2, p3}, Ljava/io/DataInputStream;->read([B)I

    move-result p2

    if-eq p2, v2, :cond_8

    if-nez p1, :cond_8

    .line 190
    iget-object p1, p0, Lde/telekom/epub/business/http/ConnectorDownload;->fileOutputStream:Ljava/io/FileOutputStream;

    invoke-virtual {p1, p3, v3, p2}, Ljava/io/FileOutputStream;->write([BII)V

    .line 191
    iget-object p1, p0, Lde/telekom/epub/business/http/ConnectorDownload;->fileOutputStream:Ljava/io/FileOutputStream;

    invoke-virtual {p1}, Ljava/io/FileOutputStream;->flush()V

    .line 192
    iget-object p1, p0, Lde/telekom/epub/business/http/ConnectorDownload;->progressListener:Lde/telekom/epub/business/listener/BusinessBaseProgressListener;

    int-to-long v4, p2

    invoke-virtual {p1, v4, v5}, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;->addProgress(J)V

    .line 193
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->isInterrupted()Z

    move-result p1

    goto :goto_4

    :cond_7
    const/4 p1, 0x0

    .line 202
    :goto_5
    iget-object p2, p0, Lde/telekom/epub/business/http/ConnectorDownload;->dataInputStream:Ljava/io/DataInputStream;

    invoke-virtual {p2, p3}, Ljava/io/DataInputStream;->read([B)I

    move-result p2

    if-eq p2, v2, :cond_8

    if-nez p1, :cond_8

    .line 203
    iget-object p1, p0, Lde/telekom/epub/business/http/ConnectorDownload;->fileOutputStream:Ljava/io/FileOutputStream;

    invoke-virtual {p1, p3, v3, p2}, Ljava/io/FileOutputStream;->write([BII)V

    .line 204
    iget-object p1, p0, Lde/telekom/epub/business/http/ConnectorDownload;->fileOutputStream:Ljava/io/FileOutputStream;

    invoke-virtual {p1}, Ljava/io/FileOutputStream;->flush()V

    .line 205
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->isInterrupted()Z

    move-result p1

    goto :goto_5

    .line 209
    :cond_8
    iget-object p2, p0, Lde/telekom/epub/business/http/ConnectorDownload;->fileOutputStream:Ljava/io/FileOutputStream;

    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V

    .line 210
    iget-object p2, p0, Lde/telekom/epub/business/http/ConnectorDownload;->dataInputStream:Ljava/io/DataInputStream;

    invoke-virtual {p2}, Ljava/io/DataInputStream;->close()V

    xor-int/2addr p1, v0

    return p1
.end method

.method private downloadFile(Ljava/io/File;Ljava/lang/String;ZZZ)Z
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    if-eqz p1, :cond_8

    if-eqz p2, :cond_7

    const-string v0, "null"

    .line 229
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 233
    invoke-static {v0, v1}, Lde/telekom/epub/business/NetworkManager;->checkNetworkConnection(ZZ)V

    :try_start_0
    const-string v2, "https"

    .line 237
    invoke-virtual {p2, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v6, 0x1

    .line 238
    iget-object v7, p0, Lde/telekom/epub/business/http/ConnectorDownload;->cookieHeaderValue:Ljava/lang/String;

    move-object v3, p0

    move-object v4, p2

    move v5, p3

    move v8, p5

    invoke-direct/range {v3 .. v8}, Lde/telekom/epub/business/http/ConnectorDownload;->openHttpConnection(Ljava/lang/String;ZZLjava/lang/String;Z)Ljava/net/HttpURLConnection;

    move-result-object v2

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    .line 240
    iget-object v6, p0, Lde/telekom/epub/business/http/ConnectorDownload;->cookieHeaderValue:Ljava/lang/String;

    move-object v2, p0

    move-object v3, p2

    move v4, p3

    move v7, p5

    invoke-direct/range {v2 .. v7}, Lde/telekom/epub/business/http/ConnectorDownload;->openHttpConnection(Ljava/lang/String;ZZLjava/lang/String;Z)Ljava/net/HttpURLConnection;

    move-result-object v2
    :try_end_0
    .catch Ljavax/net/ssl/SSLProtocolException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 244
    :goto_0
    :try_start_1
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    .line 245
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 246
    sget-object v4, Lde/telekom/epub/business/http/ConnectorDownload;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Check if it is redirected for status code: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    const/16 v4, 0x12e

    if-eq v3, v4, :cond_4

    const/16 v4, 0x12d

    if-eq v3, v4, :cond_4

    const/16 v4, 0x12f

    if-ne v3, v4, :cond_2

    goto :goto_1

    .line 259
    :cond_2
    invoke-static {v3, p2}, Lde/telekom/epub/business/http/HttpUtils;->checkHttpStatusCode(ILjava/lang/String;)V

    .line 260
    new-instance p2, Ljava/io/DataInputStream;

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p3

    invoke-direct {p2, p3}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object p2, p0, Lde/telekom/epub/business/http/ConnectorDownload;->dataInputStream:Ljava/io/DataInputStream;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljavax/net/ssl/SSLProtocolException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/net/SocketTimeoutException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez p4, :cond_3

    .line 266
    :try_start_2
    invoke-direct {p0, p1, v2}, Lde/telekom/epub/business/http/ConnectorDownload;->checkMemory(Ljava/io/File;Ljava/net/HttpURLConnection;)V

    .line 268
    :cond_3
    iget-object p2, p0, Lde/telekom/epub/business/http/ConnectorDownload;->dataInputStream:Ljava/io/DataInputStream;

    invoke-direct {p0, p1, v2, p2, v0}, Lde/telekom/epub/business/http/ConnectorDownload;->downloadData(Ljava/io/File;Ljava/net/HttpURLConnection;Ljava/io/DataInputStream;Z)Z

    move-result p2
    :try_end_2
    .catch Ljavax/net/ssl/SSLProtocolException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/net/SocketTimeoutException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 288
    invoke-direct {p0, p1, v1}, Lde/telekom/epub/business/http/ConnectorDownload;->cleanUp(Ljava/io/File;Z)V

    return p2

    :cond_4
    :goto_1
    :try_start_3
    const-string v0, "Location"

    .line 251
    invoke-virtual {v2, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 253
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 254
    sget-object v0, Lde/telekom/epub/business/http/ConnectorDownload;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "URL "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " is redirected to "

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " with status code: "

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    move-object v4, p0

    move-object v5, p1

    move v7, p3

    move v8, p4

    move v9, p5

    .line 257
    invoke-direct/range {v4 .. v9}, Lde/telekom/epub/business/http/ConnectorDownload;->downloadFile(Ljava/io/File;Ljava/lang/String;ZZZ)Z

    move-result p2
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljavax/net/ssl/SSLProtocolException; {:try_start_3 .. :try_end_3} :catch_4
    .catch Ljava/net/SocketTimeoutException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 288
    invoke-direct {p0, p1, v1}, Lde/telekom/epub/business/http/ConnectorDownload;->cleanUp(Ljava/io/File;Z)V

    return p2

    :catch_0
    move-exception p2

    .line 262
    :try_start_4
    invoke-static {p2}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 263
    new-instance p3, Lde/telekom/epub/business/exceptions/BackendException;

    const-string p4, "Exception while getting the server\'s response message"

    invoke-direct {p3, p4, p2}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p3
    :try_end_4
    .catch Ljavax/net/ssl/SSLProtocolException; {:try_start_4 .. :try_end_4} :catch_4
    .catch Ljava/net/SocketTimeoutException; {:try_start_4 .. :try_end_4} :catch_3
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :catchall_0
    move-exception p2

    goto :goto_2

    :catch_1
    move-exception p2

    .line 285
    :try_start_5
    invoke-static {p2}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 286
    throw p2

    :catch_2
    move-exception p2

    .line 282
    invoke-static {p2}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 283
    new-instance p3, Lde/telekom/epub/business/exceptions/BackendException;

    invoke-direct {p3, p2}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/Throwable;)V

    throw p3

    :catch_3
    move-exception p2

    .line 274
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result p3

    if-nez p3, :cond_6

    .line 276
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result p3

    if-eqz p3, :cond_6

    .line 277
    sget-object p3, Lde/telekom/epub/business/http/ConnectorDownload;->LOG_TAG:Ljava/lang/String;

    const-string p4, "Could not delete local file."

    invoke-static {p3, p4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 280
    :cond_6
    new-instance p3, Lde/telekom/epub/business/exceptions/BackendException;

    invoke-direct {p3, p2}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/Throwable;)V

    throw p3

    :catch_4
    move-exception p2

    .line 271
    sget-object p3, Lde/telekom/epub/business/http/ConnectorDownload;->LOG_TAG:Ljava/lang/String;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "SSL Exception, download aborted, "

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljavax/net/ssl/SSLProtocolException;->getMessage()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p3, p4}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V

    .line 272
    new-instance p3, Lde/telekom/epub/business/exceptions/BackendException;

    invoke-direct {p3, p2}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/Throwable;)V

    throw p3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 288
    :goto_2
    invoke-direct {p0, p1, v1}, Lde/telekom/epub/business/http/ConnectorDownload;->cleanUp(Ljava/io/File;Z)V

    .line 289
    throw p2

    .line 231
    :cond_7
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Parameter remoteUrl has to be non null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 227
    :cond_8
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Parameter localFile has to be non null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private openHttpConnection(Ljava/lang/String;Ljava/io/File;Z)Ljava/net/HttpURLConnection;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 462
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 463
    sget-object v0, Lde/telekom/epub/business/http/ConnectorDownload;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "##### openHttpConnection -> ConnectorDownload => Execute download with: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 466
    :cond_0
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 469
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "bytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, "-"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 470
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 471
    sget-object p2, Lde/telekom/epub/business/http/ConnectorDownload;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "##### openHttpConnection -> Range: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    move-object v7, v1

    const/4 v6, 0x0

    if-nez p3, :cond_2

    const/4 v3, 0x0

    const/4 v5, 0x0

    const-string v4, "GET"

    move-object v2, p1

    .line 477
    invoke-static/range {v2 .. v7}, Lde/telekom/epub/business/http/HttpURLConnectionFactory;->openHttpConnection(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object p1

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v4, "GET"

    move-object v2, p1

    .line 480
    invoke-static/range {v2 .. v7}, Lde/telekom/epub/business/http/HttpURLConnectionFactory;->openHttpsConnection(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;)Ljavax/net/ssl/HttpsURLConnection;

    move-result-object p1

    :goto_0
    const p2, 0xea60

    .line 484
    invoke-virtual {p1, p2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    return-object p1
.end method

.method private openHttpConnection(Ljava/lang/String;ZZLjava/lang/String;Z)Ljava/net/HttpURLConnection;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 405
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 406
    sget-object v0, Lde/telekom/epub/business/http/ConnectorDownload;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ConnectorDownload => Execute download with: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v0, 0x0

    if-eqz p2, :cond_2

    .line 414
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 416
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object p2

    .line 417
    invoke-virtual {p2}, Lde/telekom/epub/business/TokenManager;->isAuthenticated()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 420
    invoke-virtual {p2}, Lde/telekom/epub/business/TokenManager;->getAccessToken()Ljava/lang/String;

    move-result-object p2

    const-string v1, "t_auth_token"

    .line 421
    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 422
    invoke-static {}, Lde/telekom/epub/application/Globals;->getUniqueDeviceId()Ljava/lang/String;

    move-result-object p2

    const-string v1, "hardware_id"

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 423
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p2

    .line 424
    invoke-virtual {p2}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getResellerIdStringValue()Ljava/lang/String;

    move-result-object p2

    const-string v1, "m_id"

    .line 423
    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 418
    :cond_1
    new-instance p1, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;

    invoke-direct {p1}, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;-><init>()V

    throw p1

    :cond_2
    :goto_0
    if-eqz p4, :cond_4

    .line 426
    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_4

    if-nez v0, :cond_3

    .line 428
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    move-object v0, p2

    :cond_3
    const-string p2, "Cookie"

    .line 430
    invoke-interface {v0, p2, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    if-eqz p5, :cond_6

    if-nez v0, :cond_5

    .line 435
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    move-object v0, p2

    :cond_5
    const-string p2, "Accept"

    const-string p4, "application/json"

    .line 437
    invoke-interface {v0, p2, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    move-object v5, v0

    if-nez p3, :cond_7

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const-string v3, "GET"

    move-object v1, p1

    .line 441
    invoke-static/range {v1 .. v6}, Lde/telekom/epub/business/http/HttpURLConnectionFactory;->openHttpConnection(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object p1

    goto :goto_1

    :cond_7
    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const-string v3, "GET"

    move-object v1, p1

    .line 444
    invoke-static/range {v1 .. v6}, Lde/telekom/epub/business/http/HttpURLConnectionFactory;->openHttpsConnection(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;)Ljavax/net/ssl/HttpsURLConnection;

    move-result-object p1

    :goto_1
    const p2, 0xea60

    .line 447
    invoke-virtual {p1, p2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    return-object p1
.end method


# virtual methods
.method public download(Ljava/io/File;Ljava/lang/String;ZZ)Z
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v5, p4

    .line 138
    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/business/http/ConnectorDownload;->downloadFile(Ljava/io/File;Ljava/lang/String;ZZZ)Z

    move-result p1

    return p1
.end method

.method public downloadFileResumeAble(Ljava/io/File;Ljava/lang/String;Z)Z
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    if-eqz p1, :cond_d

    if-eqz p2, :cond_c

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 315
    invoke-static {v0, v1}, Lde/telekom/epub/business/NetworkManager;->checkNetworkConnection(ZZ)V

    :try_start_0
    const-string v2, "https"

    .line 320
    invoke-virtual {p2, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 321
    invoke-direct {p0, p2, p1, v1}, Lde/telekom/epub/business/http/ConnectorDownload;->openHttpConnection(Ljava/lang/String;Ljava/io/File;Z)Ljava/net/HttpURLConnection;

    move-result-object v2

    goto :goto_0

    .line 323
    :cond_0
    invoke-direct {p0, p2, p1, v0}, Lde/telekom/epub/business/http/ConnectorDownload;->openHttpConnection(Ljava/lang/String;Ljava/io/File;Z)Ljava/net/HttpURLConnection;

    move-result-object v2

    :goto_0
    if-nez p3, :cond_1

    .line 326
    invoke-direct {p0, p1, v2}, Lde/telekom/epub/business/http/ConnectorDownload;->checkMemory(Ljava/io/File;Ljava/net/HttpURLConnection;)V

    .line 328
    :cond_1
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p3

    .line 329
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 330
    sget-object v3, Lde/telekom/epub/business/http/ConnectorDownload;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "##### downloadSystemUpdate -> Check if it is redirected for status code: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 332
    sget-object v3, Lde/telekom/epub/business/http/ConnectorDownload;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "##### downloadSystemUpdate -> ContentLength: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    const/16 v3, 0xce

    if-ne p3, v3, :cond_3

    .line 336
    invoke-static {p3, p2}, Lde/telekom/epub/business/http/HttpUtils;->checkHttpStatusCode(ILjava/lang/String;)V

    .line 337
    new-instance p2, Ljava/io/DataInputStream;

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p3

    invoke-direct {p2, p3}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object p2, p0, Lde/telekom/epub/business/http/ConnectorDownload;->dataInputStream:Ljava/io/DataInputStream;

    .line 339
    invoke-direct {p0, p1, v2, p2, v1}, Lde/telekom/epub/business/http/ConnectorDownload;->downloadData(Ljava/io/File;Ljava/net/HttpURLConnection;Ljava/io/DataInputStream;Z)Z

    move-result v1

    goto :goto_1

    :cond_3
    const/16 v3, 0xc8

    if-ne p3, v3, :cond_4

    .line 341
    invoke-static {p3, p2}, Lde/telekom/epub/business/http/HttpUtils;->checkHttpStatusCode(ILjava/lang/String;)V

    .line 342
    new-instance p2, Ljava/io/DataInputStream;

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p3

    invoke-direct {p2, p3}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object p2, p0, Lde/telekom/epub/business/http/ConnectorDownload;->dataInputStream:Ljava/io/DataInputStream;

    .line 344
    invoke-direct {p0, p1, v2, p2, v0}, Lde/telekom/epub/business/http/ConnectorDownload;->downloadData(Ljava/io/File;Ljava/net/HttpURLConnection;Ljava/io/DataInputStream;Z)Z

    move-result v1

    goto :goto_1

    :cond_4
    const/16 p2, 0x1a0

    if-ne p3, p2, :cond_7

    .line 347
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result p2

    if-eqz p2, :cond_5

    .line 348
    sget-object p2, Lde/telekom/epub/business/http/ConnectorDownload;->LOG_TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Requested Range not satisfiable Explained, probably the local file is already completely downloaded. File length: "

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 350
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-virtual {p3, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 348
    invoke-static {p2, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 356
    :cond_5
    :goto_1
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result p2

    if-eqz p2, :cond_6

    .line 357
    sget-object p2, Lde/telekom/epub/business/http/ConnectorDownload;->LOG_TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "result: "

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 358
    sget-object p2, Lde/telekom/epub/business/http/ConnectorDownload;->LOG_TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "file length: "

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-virtual {p3, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljavax/net/ssl/SSLProtocolException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 389
    :cond_6
    invoke-direct {p0, p1, v0}, Lde/telekom/epub/business/http/ConnectorDownload;->cleanUp(Ljava/io/File;Z)V

    return v1

    .line 354
    :cond_7
    :try_start_1
    new-instance p2, Lde/telekom/epub/business/exceptions/BackendHttpException;

    const-string v1, " Other response code "

    invoke-direct {p2, v1, p3}, Lde/telekom/epub/business/exceptions/BackendHttpException;-><init>(Ljava/lang/String;I)V

    throw p2
    :try_end_1
    .catch Ljavax/net/ssl/SSLProtocolException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/net/SocketTimeoutException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p2

    goto/16 :goto_2

    :catch_0
    move-exception p2

    .line 384
    :try_start_2
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p3

    invoke-virtual {p3}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getLogLevel()I

    move-result p3

    if-ltz p3, :cond_8

    .line 385
    invoke-static {p2}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 387
    :cond_8
    throw p2

    :catch_1
    move-exception p2

    .line 379
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p3

    invoke-virtual {p3}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getLogLevel()I

    move-result p3

    if-ltz p3, :cond_9

    .line 380
    invoke-static {p2}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 382
    :cond_9
    new-instance p3, Lde/telekom/epub/business/exceptions/BackendException;

    invoke-direct {p3, p2}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/Throwable;)V

    throw p3

    :catch_2
    move-exception p2

    .line 372
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p3

    invoke-virtual {p3}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getLogLevel()I

    move-result p3

    if-nez p3, :cond_a

    .line 373
    sget-object p3, Lde/telekom/epub/business/http/ConnectorDownload;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "downloadSystemUpdate -> SocketTimeoutException Exception, download aborted, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 374
    invoke-virtual {p2}, Ljava/net/SocketTimeoutException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 373
    invoke-static {p3, v1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 377
    :cond_a
    new-instance p3, Lde/telekom/epub/business/exceptions/BackendException;

    invoke-direct {p3, p2}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/Throwable;)V

    throw p3

    :catch_3
    move-exception p2

    .line 361
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p3

    invoke-virtual {p3}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getLogLevel()I

    move-result p3

    if-nez p3, :cond_b

    .line 362
    sget-object p3, Lde/telekom/epub/business/http/ConnectorDownload;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "downloadSystemUpdate -> SSL Exception, download aborted, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljavax/net/ssl/SSLProtocolException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p3, v1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 364
    :cond_b
    new-instance p3, Lde/telekom/epub/business/exceptions/BackendException;

    invoke-direct {p3, p2}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/Throwable;)V

    throw p3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 389
    :goto_2
    invoke-direct {p0, p1, v0}, Lde/telekom/epub/business/http/ConnectorDownload;->cleanUp(Ljava/io/File;Z)V

    .line 390
    throw p2

    .line 313
    :cond_c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Parameter remoteUrl has to be non null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 310
    :cond_d
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Parameter localFile has to be non null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setCookieHeaderValue(Ljava/lang/String;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lde/telekom/epub/business/http/ConnectorDownload;->cookieHeaderValue:Ljava/lang/String;

    return-void
.end method
