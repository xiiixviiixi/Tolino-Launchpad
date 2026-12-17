.class public Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;
.super Ljava/lang/Object;
.source "LcpHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$LcpDecryptionListener;
    }
.end annotation


# instance fields
.field private bookPath:Ljava/lang/String;

.field private credentialHandler:Lorg/readium/sdk/lcp/CredentialHandler;

.field private lcpNetProvider:Lorg/readium/sdk/lcp/NetProvider;

.field private lcpService:Lorg/readium/sdk/lcp/Service;

.field private lcpStorageProvider:Lorg/readium/sdk/lcp/StorageProvider;

.field private listener:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$LcpDecryptionListener;

.field private statusDocumentHandler:Lorg/readium/sdk/lcp/StatusDocumentHandler;

.field private statusDocumentProcessing:Lorg/readium/sdk/lcp/StatusDocumentProcessing;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$LcpDecryptionListener;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p3, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->listener:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$LcpDecryptionListener;

    .line 45
    iput-object p2, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->bookPath:Ljava/lang/String;

    .line 46
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->initLcpService(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;)Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$LcpDecryptionListener;
    .locals 0

    .line 31
    iget-object p0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->listener:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$LcpDecryptionListener;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;)Lorg/readium/sdk/lcp/StatusDocumentProcessing;
    .locals 0

    .line 31
    iget-object p0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->statusDocumentProcessing:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    return-object p0
.end method

.method static synthetic access$102(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;Lorg/readium/sdk/lcp/StatusDocumentProcessing;)Lorg/readium/sdk/lcp/StatusDocumentProcessing;
    .locals 0

    .line 31
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->statusDocumentProcessing:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    return-object p1
.end method

.method static synthetic access$200(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;)Lorg/readium/sdk/lcp/Service;
    .locals 0

    .line 31
    iget-object p0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->lcpService:Lorg/readium/sdk/lcp/Service;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;)Ljava/lang/String;
    .locals 0

    .line 31
    iget-object p0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->bookPath:Ljava/lang/String;

    return-object p0
.end method

.method private getCredentialHandler(Landroid/content/Context;)Lorg/readium/sdk/lcp/CredentialHandler;
    .locals 1

    .line 141
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->credentialHandler:Lorg/readium/sdk/lcp/CredentialHandler;

    if-nez v0, :cond_0

    .line 142
    new-instance v0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$2;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$2;-><init>(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;Landroid/content/Context;)V

    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->credentialHandler:Lorg/readium/sdk/lcp/CredentialHandler;

    .line 166
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->credentialHandler:Lorg/readium/sdk/lcp/CredentialHandler;

    return-object p1
.end method

.method private getNetProvider(Landroid/content/Context;)Lorg/readium/sdk/lcp/NetProvider;
    .locals 2

    .line 129
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->lcpNetProvider:Lorg/readium/sdk/lcp/NetProvider;

    if-nez v0, :cond_0

    .line 130
    new-instance v0, Lorg/readium/sdk/lcp/NetProvider;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lorg/readium/sdk/lcp/NetProvider;-><init>(Landroid/content/Context;Landroid/app/Activity;)V

    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->lcpNetProvider:Lorg/readium/sdk/lcp/NetProvider;

    .line 132
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->lcpNetProvider:Lorg/readium/sdk/lcp/NetProvider;

    return-object p1
.end method

.method private getStatusDocumentHandler(Landroid/content/Context;)Lorg/readium/sdk/lcp/StatusDocumentHandler;
    .locals 1

    .line 175
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->statusDocumentHandler:Lorg/readium/sdk/lcp/StatusDocumentHandler;

    if-nez v0, :cond_0

    .line 176
    new-instance v0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$3;-><init>(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;Landroid/content/Context;)V

    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->statusDocumentHandler:Lorg/readium/sdk/lcp/StatusDocumentHandler;

    .line 208
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->statusDocumentHandler:Lorg/readium/sdk/lcp/StatusDocumentHandler;

    return-object p1
.end method

.method private getStorageProvider(Landroid/content/Context;)Lorg/readium/sdk/lcp/StorageProvider;
    .locals 1

    .line 117
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->lcpStorageProvider:Lorg/readium/sdk/lcp/StorageProvider;

    if-nez v0, :cond_0

    .line 118
    new-instance v0, Lorg/readium/sdk/lcp/StorageProvider;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/readium/sdk/lcp/StorageProvider;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->lcpStorageProvider:Lorg/readium/sdk/lcp/StorageProvider;

    .line 120
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->lcpStorageProvider:Lorg/readium/sdk/lcp/StorageProvider;

    return-object p1
.end method

.method private initLcpService(Landroid/content/Context;)V
    .locals 4

    .line 54
    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->getCertificateContent(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->getStorageProvider(Landroid/content/Context;)Lorg/readium/sdk/lcp/StorageProvider;

    move-result-object v1

    invoke-direct {p0, p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->getNetProvider(Landroid/content/Context;)Lorg/readium/sdk/lcp/NetProvider;

    move-result-object v2

    .line 55
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->getCredentialHandler(Landroid/content/Context;)Lorg/readium/sdk/lcp/CredentialHandler;

    move-result-object v3

    invoke-direct {p0, p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->getStatusDocumentHandler(Landroid/content/Context;)Lorg/readium/sdk/lcp/StatusDocumentHandler;

    move-result-object p1

    .line 53
    invoke-static {v0, v1, v2, v3, p1}, Lorg/readium/sdk/lcp/ServiceFactory;->build(Ljava/lang/String;Lorg/readium/sdk/lcp/StorageProvider;Lorg/readium/sdk/lcp/NetProvider;Lorg/readium/sdk/lcp/CredentialHandler;Lorg/readium/sdk/lcp/StatusDocumentHandler;)Lorg/readium/sdk/lcp/Service;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->lcpService:Lorg/readium/sdk/lcp/Service;

    return-void
.end method


# virtual methods
.method public getLcpLicense(Ljava/lang/String;)Lorg/readium/sdk/lcp/License;
    .locals 3

    const/4 v0, 0x0

    .line 67
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1

    .line 75
    :try_start_1
    invoke-virtual {v1}, Ljava/io/InputStream;->available()I

    move-result p1

    new-array p1, p1, [B

    .line 76
    invoke-virtual {v1, p1}, Ljava/io/InputStream;->read([B)I

    .line 77
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 78
    new-instance v1, Ljava/lang/String;

    const-string v2, "UTF-8"

    invoke-direct {v1, p1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 84
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 85
    new-instance v2, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$1;

    invoke-direct {v2, p0, p1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$1;-><init>(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;Ljava/util/List;)V

    invoke-static {v2}, Lorg/readium/sdk/android/EPub3;->setSdkErrorHandler(Lorg/readium/sdk/android/SdkErrorHandler;)V

    .line 93
    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->lcpService:Lorg/readium/sdk/lcp/Service;

    invoke-virtual {v2, v1}, Lorg/readium/sdk/lcp/Service;->openLicense(Ljava/lang/String;)Lorg/readium/sdk/lcp/License;

    move-result-object v1

    .line 94
    invoke-static {v0}, Lorg/readium/sdk/android/EPub3;->setSdkErrorHandler(Lorg/readium/sdk/android/SdkErrorHandler;)V

    .line 95
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_0

    return-object v0

    :cond_0
    return-object v1

    :catch_0
    move-exception p1

    .line 80
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    return-object v0

    :catch_1
    move-exception p1

    .line 69
    invoke-virtual {p1}, Ljava/io/FileNotFoundException;->printStackTrace()V

    return-object v0
.end method

.method public onDestroy()V
    .locals 1

    const/4 v0, 0x0

    .line 212
    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->listener:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$LcpDecryptionListener;

    .line 213
    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->lcpService:Lorg/readium/sdk/lcp/Service;

    .line 214
    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->lcpStorageProvider:Lorg/readium/sdk/lcp/StorageProvider;

    .line 215
    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->lcpNetProvider:Lorg/readium/sdk/lcp/NetProvider;

    .line 216
    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->credentialHandler:Lorg/readium/sdk/lcp/CredentialHandler;

    .line 217
    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->statusDocumentHandler:Lorg/readium/sdk/lcp/StatusDocumentHandler;

    return-void
.end method

.method public setDownloadedBookInfromation(Ljava/lang/String;Lorg/readium/sdk/lcp/License;)V
    .locals 1

    .line 107
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->lcpService:Lorg/readium/sdk/lcp/Service;

    invoke-virtual {v0, p1, p2}, Lorg/readium/sdk/lcp/Service;->injectLicense(Ljava/lang/String;Lorg/readium/sdk/lcp/License;)V

    return-void
.end method
