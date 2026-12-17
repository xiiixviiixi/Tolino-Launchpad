.class public Lde/telekom/epub/business/http/FileUploadEntity;
.super Lorg/apache/http/entity/mime/MultipartEntity;
.source "FileUploadEntity.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private file:Ljava/io/File;

.field private fileSize:J

.field private progressListener:Lde/telekom/epub/business/listener/BusinessProgressListener;

.field private final transactionID:Ljava/util/UUID;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 28
    const-class v0, Lde/telekom/epub/business/http/FileUploadEntity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/http/FileUploadEntity;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Ljava/util/UUID;Lde/telekom/epub/business/listener/BusinessProgressListener;Ljava/lang/String;)V
    .locals 2

    .line 37
    sget-object v0, Lorg/apache/http/entity/mime/HttpMultipartMode;->BROWSER_COMPATIBLE:Lorg/apache/http/entity/mime/HttpMultipartMode;

    const-string v1, "UTF-8"

    invoke-static {v1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v1

    invoke-direct {p0, v0, p4, v1}, Lorg/apache/http/entity/mime/MultipartEntity;-><init>(Lorg/apache/http/entity/mime/HttpMultipartMode;Ljava/lang/String;Ljava/nio/charset/Charset;)V

    const/4 p4, 0x0

    .line 29
    iput-object p4, p0, Lde/telekom/epub/business/http/FileUploadEntity;->file:Ljava/io/File;

    .line 30
    iput-object p4, p0, Lde/telekom/epub/business/http/FileUploadEntity;->progressListener:Lde/telekom/epub/business/listener/BusinessProgressListener;

    .line 38
    iput-object p1, p0, Lde/telekom/epub/business/http/FileUploadEntity;->file:Ljava/io/File;

    .line 39
    iput-object p2, p0, Lde/telekom/epub/business/http/FileUploadEntity;->transactionID:Ljava/util/UUID;

    .line 40
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide p1

    iput-wide p1, p0, Lde/telekom/epub/business/http/FileUploadEntity;->fileSize:J

    .line 41
    iput-object p3, p0, Lde/telekom/epub/business/http/FileUploadEntity;->progressListener:Lde/telekom/epub/business/listener/BusinessProgressListener;

    return-void
.end method


# virtual methods
.method public addControlPart()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;,
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 54
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "transactionId"

    iget-object v2, p0, Lde/telekom/epub/business/http/FileUploadEntity;->transactionID:Ljava/util/UUID;

    invoke-virtual {v2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "filesize"

    iget-wide v2, p0, Lde/telekom/epub/business/http/FileUploadEntity;->fileSize:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    .line 55
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 61
    new-instance v1, Lorg/apache/http/entity/mime/content/StringBody;

    const-string v2, "UTF-8"

    invoke-static {v2}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lorg/apache/http/entity/mime/content/StringBody;-><init>(Ljava/lang/String;Ljava/nio/charset/Charset;)V

    const-string v0, "control"

    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/business/http/FileUploadEntity;->addPart(Ljava/lang/String;Lorg/apache/http/entity/mime/content/ContentBody;)V

    return-void

    :catch_0
    move-exception v0

    .line 57
    sget-object v1, Lde/telekom/epub/business/http/FileUploadEntity;->LOG_TAG:Ljava/lang/String;

    const-string v2, "there was an error building the json for the upload control part..."

    invoke-static {v1, v2, v0}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 59
    new-instance v1, Lde/telekom/epub/business/exceptions/BackendException;

    invoke-direct {v1, v0}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public addDataPart()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;,
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 72
    new-instance v0, Lde/telekom/epub/business/http/FileUploadStreamBody;

    iget-object v1, p0, Lde/telekom/epub/business/http/FileUploadEntity;->file:Ljava/io/File;

    iget-object v2, p0, Lde/telekom/epub/business/http/FileUploadEntity;->progressListener:Lde/telekom/epub/business/listener/BusinessProgressListener;

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/business/http/FileUploadStreamBody;-><init>(Ljava/io/File;Lde/telekom/epub/business/listener/BusinessProgressListener;)V

    const-string v1, "file"

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/business/http/FileUploadEntity;->addPart(Ljava/lang/String;Lorg/apache/http/entity/mime/content/ContentBody;)V

    return-void
.end method

.method public addIdentifierPart(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 83
    new-instance v0, Lorg/apache/http/entity/mime/content/StringBody;

    const-string v1, "UTF-8"

    invoke-static {v1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lorg/apache/http/entity/mime/content/StringBody;-><init>(Ljava/lang/String;Ljava/nio/charset/Charset;)V

    const-string p1, "deliverableId"

    invoke-virtual {p0, p1, v0}, Lde/telekom/epub/business/http/FileUploadEntity;->addPart(Ljava/lang/String;Lorg/apache/http/entity/mime/content/ContentBody;)V

    return-void
.end method
