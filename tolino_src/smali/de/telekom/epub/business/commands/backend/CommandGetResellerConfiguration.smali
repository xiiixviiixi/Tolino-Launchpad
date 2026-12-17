.class public Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;
.super Ljava/lang/Object;
.source "CommandGetResellerConfiguration.java"

# interfaces
.implements Lde/telekom/epub/business/commands/ServiceCommand;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration$GetResellerConfigurationListener;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private listener:Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration$GetResellerConfigurationListener;

.field private resellerId:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 50
    const-class v0, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 52
    iput-wide v0, p0, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;->resellerId:J

    return-void
.end method

.method public constructor <init>(JLde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration$GetResellerConfigurationListener;)V
    .locals 2

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 52
    iput-wide v0, p0, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;->resellerId:J

    .line 59
    iput-object p3, p0, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;->listener:Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration$GetResellerConfigurationListener;

    .line 60
    iput-wide p1, p0, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;->resellerId:J

    return-void
.end method

.method private checkToOverrideConfigFromFile(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 156
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "/reseller.conf"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 157
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 158
    invoke-direct {p0, v0}, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;->getResellerConfFromFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    .line 159
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefResellerConfigurationFromFile(Z)V

    goto :goto_0

    .line 161
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePrefResellerConfigurationFromFile()V

    :goto_0
    return-object p1
.end method

.method private checkToStoreConfigLocally(Ljava/lang/String;)V
    .locals 3

    if-eqz p1, :cond_0

    .line 168
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 169
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "/reseller.dump"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 170
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 171
    invoke-direct {p0, p1, v0}, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;->dumpResellerConfToFile(Ljava/lang/String;Ljava/io/File;)V

    :cond_0
    return-void
.end method

.method private dumpResellerConfToFile(Ljava/lang/String;Ljava/io/File;)V
    .locals 3

    .line 75
    :try_start_0
    new-instance v0, Ljava/io/PrintWriter;

    invoke-direct {v0, p2}, Ljava/io/PrintWriter;-><init>(Ljava/io/File;)V

    if-eqz p1, :cond_0

    .line 77
    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->write(Ljava/lang/String;)V

    const-string p1, "dumping resellerconfig to file: %s"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 78
    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    aput-object p2, v1, v2

    invoke-static {p1, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 80
    :cond_0
    invoke-virtual {v0}, Ljava/io/PrintWriter;->close()V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 83
    invoke-virtual {p1}, Ljava/io/FileNotFoundException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private executeBackendCall(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/apache/http/Header;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 188
    invoke-static {p2}, Lde/telekom/epub/business/rxnet/ApiClient;->mapHeaders(Ljava/util/List;)Ljava/util/HashMap;

    move-result-object p2

    invoke-static {p1, p2}, Lde/telekom/epub/business/rxnet/ApiClient;->createGenericClient(Ljava/lang/String;Ljava/util/HashMap;)Lde/telekom/epub/business/rxnet/ApiInterface;

    move-result-object p2

    .line 189
    invoke-interface {p2, p1}, Lde/telekom/epub/business/rxnet/ApiInterface;->get(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p2

    sget-object v0, Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;

    .line 190
    invoke-virtual {p2, v0}, Lio/reactivex/rxjava3/core/Observable;->doOnError(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p2

    .line 191
    invoke-virtual {p2}, Lio/reactivex/rxjava3/core/Observable;->blockingFirst()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lretrofit2/Response;

    .line 192
    invoke-virtual {p2}, Lretrofit2/Response;->code()I

    move-result v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    .line 193
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "rs status: %s"

    invoke-static {v3, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v2, 0x0

    const/16 v3, 0x130

    if-ne v0, v3, :cond_0

    new-array p1, v4, [Ljava/lang/Object;

    const-string p2, "Local configuration properties are still valid, no changes on the server"

    .line 198
    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v2

    :cond_0
    const/16 v3, 0xcc

    if-eq v0, v3, :cond_3

    const/16 v3, 0x190

    if-eq v0, v3, :cond_3

    const/16 v3, 0x194

    if-ne v0, v3, :cond_1

    goto :goto_1

    .line 211
    :cond_1
    invoke-static {v0, p1}, Lde/telekom/epub/business/http/HttpUtils;->checkHttpStatusCode(ILjava/lang/String;)V

    .line 215
    :try_start_0
    invoke-virtual {p2}, Lretrofit2/Response;->body()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 216
    invoke-virtual {p2}, Lretrofit2/Response;->body()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lokhttp3/ResponseBody;

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v2

    const-string p1, "rs: %s"

    new-array p2, v1, [Ljava/lang/Object;

    aput-object v2, p2, v4

    .line 217
    invoke-static {p1, p2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 220
    invoke-static {p1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    return-object v2

    :cond_3
    :goto_1
    new-array p1, v1, [Ljava/lang/Object;

    .line 207
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, p1, v4

    const-string p2, "Didn\'t receive a reseller configuration due to HTTP status code %s"

    invoke-static {p2, p1}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v2
.end method

.method private getResellerConfFromFile(Ljava/io/File;)Ljava/lang/String;
    .locals 5

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 227
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "loading resellerconfig from file: %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 228
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 233
    :try_start_0
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 234
    :try_start_1
    new-instance p1, Ljava/io/InputStreamReader;

    invoke-direct {p1, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 235
    :try_start_2
    new-instance v3, Ljava/io/BufferedReader;

    invoke-direct {v3, p1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 236
    :try_start_3
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    :goto_0
    if-eqz v1, :cond_0

    .line 238
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 239
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_0

    .line 245
    :cond_0
    :try_start_4
    invoke-virtual {p1}, Ljava/io/InputStreamReader;->close()V

    .line 246
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    .line 247
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_5

    :catch_0
    move-exception v1

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object v3, v1

    goto :goto_6

    :catch_1
    move-exception v3

    move-object v4, v3

    move-object v3, v1

    move-object v1, v4

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object v3, v1

    goto :goto_7

    :catch_2
    move-exception p1

    move-object v3, v1

    goto :goto_1

    :catchall_2
    move-exception v0

    move-object v2, v1

    move-object v3, v2

    goto :goto_7

    :catch_3
    move-exception p1

    move-object v2, v1

    move-object v3, v2

    :goto_1
    move-object v1, p1

    move-object p1, v3

    .line 242
    :goto_2
    :try_start_5
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    if-eqz p1, :cond_1

    .line 245
    :try_start_6
    invoke-virtual {p1}, Ljava/io/InputStreamReader;->close()V

    goto :goto_3

    :catch_4
    move-exception p1

    goto :goto_4

    :cond_1
    :goto_3
    if-eqz v2, :cond_2

    .line 246
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    :cond_2
    if-eqz v3, :cond_3

    .line 247
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_4

    goto :goto_5

    .line 249
    :goto_4
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 252
    :cond_3
    :goto_5
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :catchall_3
    move-exception v0

    :goto_6
    move-object v1, p1

    :goto_7
    if-eqz v1, :cond_4

    .line 245
    :try_start_7
    invoke-virtual {v1}, Ljava/io/InputStreamReader;->close()V

    goto :goto_8

    :catch_5
    move-exception p1

    goto :goto_9

    :cond_4
    :goto_8
    if-eqz v2, :cond_5

    .line 246
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    :cond_5
    if-eqz v3, :cond_6

    .line 247
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_5

    goto :goto_a

    .line 249
    :goto_9
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 251
    :cond_6
    :goto_a
    goto :goto_c

    :goto_b
    throw v0

    :goto_c
    goto :goto_b
.end method

.method private getResellerId()I
    .locals 2

    .line 178
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefSelectedResellerId()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 180
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getResellerId()I

    move-result v0

    :cond_0
    return v0
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public execute()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 111
    invoke-static {v0, v0}, Lde/telekom/epub/business/NetworkManager;->checkNetworkConnection(ZZ)V

    .line 114
    iget-wide v0, p0, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;->resellerId:J

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    cmp-long v5, v0, v2

    if-gtz v5, :cond_0

    .line 115
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;->getResellerId()I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p0, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;->resellerId:J

    cmp-long v5, v0, v2

    if-gtz v5, :cond_0

    new-array v0, v4, [Ljava/lang/Object;

    const-string v1, "Reseller unknown, no resellerId is set. ResellerConfig can\'t be requested. The device has to be activated again."

    .line 118
    invoke-static {v1, v0}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 123
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getResellerConfigUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    .line 124
    iget-wide v1, p0, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;->resellerId:J

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v1

    const-string v2, "client-types"

    invoke-virtual {v1, v2}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v1

    invoke-static {}, Lde/telekom/epub/application/Globals;->getClientType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v1

    const-string v2, "config"

    invoke-virtual {v1, v2}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 125
    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    .line 127
    iget-object v1, p0, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;->listener:Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration$GetResellerConfigurationListener;

    const/4 v2, 0x0

    if-nez v1, :cond_3

    .line 128
    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->getResellerConfigurationTimestamp()Ljava/lang/String;

    move-result-object v1

    .line 129
    invoke-static {v1, v4, v2}, Lde/telekom/epub/business/http/HttpUtils;->createHeaderListV2(Ljava/lang/String;ZLjava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 130
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;->executeBackendCall(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    .line 136
    invoke-direct {p0, v0}, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;->checkToStoreConfigLocally(Ljava/lang/String;)V

    .line 137
    invoke-direct {p0, v0}, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;->checkToOverrideConfigFromFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 139
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 141
    :try_start_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v1

    .line 142
    invoke-virtual {v1, v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->initResellerConfiguration(Ljava/lang/String;)V

    .line 143
    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 145
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefResellerConfigurationJSON(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 150
    :cond_1
    invoke-static {v0}, Lde/telekom/epub/business/parser/JsonParser;->parseAndSetResellerConfigurationTimestampNew(Ljava/lang/String;)V

    goto :goto_0

    :catch_0
    move-exception v0

    .line 148
    new-instance v1, Lde/telekom/epub/business/exceptions/BackendException;

    invoke-direct {v1, v0}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_2
    :goto_0
    return-void

    :cond_3
    const-string v1, "0"

    .line 132
    invoke-static {v1, v4, v2}, Lde/telekom/epub/business/http/HttpUtils;->createHeaderListV2(Ljava/lang/String;ZLjava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 133
    iget-object v2, p0, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;->listener:Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration$GetResellerConfigurationListener;

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;->executeBackendCall(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration$GetResellerConfigurationListener;->onResellerConfiguration(Ljava/lang/String;)V

    return-void
.end method

.method public getUniqueIdentifier()Ljava/lang/String;
    .locals 1

    .line 258
    sget-object v0, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method
