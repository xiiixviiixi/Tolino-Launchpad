.class public Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;
.super Ljava/lang/Object;
.source "LCPReadiumContentProtection.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LcpDecryptionListener;,
        Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStateUpdateListener;,
        Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;
    }
.end annotation


# static fields
.field public static final ErrorOpeningContentProviderCertificateExpired:Ljava/lang/String; = "ErrorOpeningContentProviderCertificateExpired"

.field public static final ErrorOpeningContentProviderCertificateNotValid:Ljava/lang/String; = "ErrorOpeningContentProviderCertificateNotValid"

.field public static final ErrorOpeningContentProviderCertificateRevoked:Ljava/lang/String; = "ErrorOpeningContentProviderCertificateRevoked"

.field public static final ErrorOpeningLicenseNotValid:Ljava/lang/String; = "ErrorOpeningLicenseNotValid"

.field public static final ErrorOpeningLicenseSignatureNotValid:Ljava/lang/String; = "ErrorOpeningLicenseSignatureNotValid"

.field public static final ErrorOpeningRootCertificateNotValid:Ljava/lang/String; = "ErrorOpeningRootCertificateNotValid"

.field private static final LCP_PASSPHRASE_PREF_PREFIX:Ljava/lang/String; = "org.readium.sdk.lcp."

.field public static final LcpLicenseStatusErrorCancelled:Ljava/lang/String; = "LcpLicenseStatusErrorCancelled"

.field public static final LcpLicenseStatusErrorLicenseNotActive:Ljava/lang/String; = "LcpLicenseStatusErrorLicenseNotActive"

.field public static final LcpLicenseStatusErrorReturned:Ljava/lang/String; = "LcpLicenseStatusErrorReturned"

.field public static final LcpLicenseStatusErrorRevoked:Ljava/lang/String; = "LcpLicenseStatusErrorRevoked"

.field public static final LcpLicenseStatusErrorUndecryptable:Ljava/lang/String; = "LcpLicenseStatusErrorUndecryptable"

.field public static final LicenseExpiredError:Ljava/lang/String; = "ErrorOpeningLicenseExpired"

.field public static final LicenseNotStartedError:Ljava/lang/String; = "ErrorOpeningLicenseNotStarted"

.field public static final NoRootCertificateError:Ljava/lang/String; = "ErrorOpeningNoRootCertificate"


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private activity:Landroid/app/Activity;

.field private bookPath:Ljava/lang/String;

.field private context:Landroid/content/Context;

.field private credentialHandler:Lorg/readium/sdk/lcp/CredentialHandler;

.field private lcpLicense:Lorg/readium/sdk/lcp/License;

.field private lcpNetProvider:Lorg/readium/sdk/lcp/NetProvider;

.field private lcpService:Lorg/readium/sdk/lcp/Service;

.field private lcpStorageProvider:Lorg/readium/sdk/lcp/StorageProvider;

.field private listener:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LcpDecryptionListener;

.field private statusDocumentHandler:Lorg/readium/sdk/lcp/StatusDocumentHandler;

.field private statusDocumentProcessing:Lorg/readium/sdk/lcp/StatusDocumentProcessing;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LcpDecryptionListener;)V
    .locals 1

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->LOG_TAG:Ljava/lang/String;

    .line 89
    iput-object p1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->activity:Landroid/app/Activity;

    .line 90
    iput-object p2, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->context:Landroid/content/Context;

    .line 91
    iput-object p3, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->bookPath:Ljava/lang/String;

    .line 92
    iput-object p4, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->listener:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LcpDecryptionListener;

    .line 93
    invoke-direct {p0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->initLcpService()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;)Lorg/readium/sdk/lcp/StatusDocumentProcessing;
    .locals 0

    .line 50
    iget-object p0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->statusDocumentProcessing:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    return-object p0
.end method

.method static synthetic access$002(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;Lorg/readium/sdk/lcp/StatusDocumentProcessing;)Lorg/readium/sdk/lcp/StatusDocumentProcessing;
    .locals 0

    .line 50
    iput-object p1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->statusDocumentProcessing:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    return-object p1
.end method

.method static synthetic access$100(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;)Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LcpDecryptionListener;
    .locals 0

    .line 50
    iget-object p0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->listener:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LcpDecryptionListener;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;)Landroid/content/Context;
    .locals 0

    .line 50
    iget-object p0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;)Landroid/app/Activity;
    .locals 0

    .line 50
    iget-object p0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;)Lorg/readium/sdk/lcp/License;
    .locals 0

    .line 50
    iget-object p0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->lcpLicense:Lorg/readium/sdk/lcp/License;

    return-object p0
.end method

.method static synthetic access$402(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;Lorg/readium/sdk/lcp/License;)Lorg/readium/sdk/lcp/License;
    .locals 0

    .line 50
    iput-object p1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->lcpLicense:Lorg/readium/sdk/lcp/License;

    return-object p1
.end method

.method static synthetic access$500(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;)Ljava/lang/String;
    .locals 0

    .line 50
    iget-object p0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->LOG_TAG:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$600(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;)V
    .locals 0

    .line 50
    invoke-direct {p0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->launchStatusDocumentProcessing()V

    return-void
.end method

.method static synthetic access$700(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;Lorg/readium/sdk/lcp/License;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->handleDecryption(Lorg/readium/sdk/lcp/License;)V

    return-void
.end method

.method public static deleteAllSavedLcpPassphrases(Landroid/content/Context;)V
    .locals 1

    .line 562
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->getLcpSharedPreferences(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 564
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/SharedPreferences;

    .line 565
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_0

    .line 568
    :cond_0
    invoke-static {}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getInstance()Lde/telekom/epub/persistence/db/RoomDbHelper;

    move-result-object p0

    invoke-virtual {p0}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getLcpPassphraseDao()Lde/telekom/epub/reader/model/LcpPassphraseDao;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 570
    invoke-interface {p0}, Lde/telekom/epub/reader/model/LcpPassphraseDao;->clearTable()V

    :cond_1
    return-void
.end method

.method private getCertificateContent()Ljava/lang/String;
    .locals 11

    const-string v0, "\n"

    const-string v1, "-----END CERTIFICATE-----"

    .line 435
    :try_start_0
    iget-object v2, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    const-string v3, "lcp/lcp.crt"

    invoke-virtual {v2, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    .line 436
    invoke-virtual {v2}, Ljava/io/InputStream;->available()I

    move-result v3

    new-array v3, v3, [B

    .line 437
    invoke-virtual {v2, v3}, Ljava/io/InputStream;->read([B)I

    .line 438
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 441
    new-instance v2, Ljava/lang/String;

    const-string v4, "UTF-8"

    invoke-direct {v2, v3, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 442
    invoke-virtual {v2, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 459
    array-length v3, v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v4, 0x0

    const-string v5, ""

    move-object v6, v5

    :goto_0
    if-ge v4, v3, :cond_0

    :try_start_1
    aget-object v7, v2, v4

    .line 460
    invoke-virtual {v7, v0, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "\r"

    .line 461
    invoke-virtual {v7, v8, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "-----BEGIN CERTIFICATE-----"

    .line 462
    invoke-virtual {v7, v8, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    .line 463
    invoke-virtual {v7, v1, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    .line 464
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 465
    iget-object v8, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Add Certificate: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v8, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    const-string/jumbo v0, "wingAndyB"

    .line 468
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cert is: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v6

    :catch_0
    move-exception v0

    .line 473
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method

.method private getCredentialHandler()Lorg/readium/sdk/lcp/CredentialHandler;
    .locals 1

    .line 536
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->credentialHandler:Lorg/readium/sdk/lcp/CredentialHandler;

    if-nez v0, :cond_0

    .line 537
    new-instance v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$6;

    invoke-direct {v0, p0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$6;-><init>(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;)V

    iput-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->credentialHandler:Lorg/readium/sdk/lcp/CredentialHandler;

    .line 555
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->credentialHandler:Lorg/readium/sdk/lcp/CredentialHandler;

    return-object v0
.end method

.method public static getEpubLcpLicenseContent(Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 173
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getting license out of:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LCPReadiumContentProtec"

    invoke-static {v1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 175
    new-instance v0, Ljava/util/zip/ZipFile;

    invoke-direct {v0, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V

    .line 177
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object p0

    const-string v2, ""

    .line 179
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 180
    invoke-interface {p0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/zip/ZipEntry;

    .line 181
    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, ".lcpl"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 183
    invoke-virtual {v0, v3}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v2

    .line 185
    invoke-virtual {v2}, Ljava/io/InputStream;->available()I

    move-result v3

    new-array v3, v3, [B

    .line 186
    invoke-virtual {v2, v3}, Ljava/io/InputStream;->read([B)I

    .line 187
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 188
    new-instance v2, Ljava/lang/String;

    const-string v4, "UTF-8"

    invoke-direct {v2, v3, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    goto :goto_0

    .line 193
    :cond_1
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V

    .line 194
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Licence content: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v2
.end method

.method public static getExpireDate(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 691
    new-instance v0, Lorg/json/JSONObject;

    invoke-static {p0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->getLcplLicenseContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "rights"

    .line 692
    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "end"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getExpireDateAsLong(Ljava/lang/String;)J
    .locals 4

    .line 665
    :try_start_0
    invoke-static {p0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->getExpireDate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_1

    .line 667
    :try_start_1
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string/jumbo v1, "yyyy-MM-dd\'T\'HH:mm:ssZ"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 668
    invoke-virtual {v0, p0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/text/ParseException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    const-string p0, ""

    .line 672
    :goto_0
    invoke-virtual {v0}, Ljava/text/ParseException;->printStackTrace()V

    .line 675
    :try_start_2
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string/jumbo v1, "yyyy-MM-dd\'T\'HH:mm:ss\'Z\'"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 676
    invoke-virtual {v0, p0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide v0
    :try_end_2
    .catch Ljava/text/ParseException; {:try_start_2 .. :try_end_2} :catch_2

    const-wide/32 v2, 0x36ee80

    add-long/2addr v0, v2

    goto :goto_2

    :catch_2
    move-exception p0

    .line 678
    invoke-virtual {p0}, Ljava/text/ParseException;->printStackTrace()V

    goto :goto_1

    :catch_3
    move-exception p0

    .line 670
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    const-wide/16 v0, -0x1

    :goto_2
    return-wide v0
.end method

.method public static getExpireDateFromLicenseContent(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 701
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "rights"

    .line 702
    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "end"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getLcpSharedPreferences(Landroid/content/Context;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Landroid/content/SharedPreferences;",
            ">;"
        }
    .end annotation

    .line 788
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 789
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/data/de.telekom.epub/shared_prefs"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 790
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 791
    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_1

    aget-object v5, v1, v4

    .line 792
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "org.readium.sdk.lcp."

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 793
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    .line 794
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    const-string v7, ".xml"

    invoke-virtual {v5, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v5, v3, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private static getLcplLicenseContent(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 580
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 583
    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, p0}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 586
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 587
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0xa

    .line 588
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 590
    :cond_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 592
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 594
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static getLicenseExpireDateAsLong(Ljava/lang/String;)J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 608
    :try_start_0
    invoke-static {p0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->getExpireDateFromLicenseContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_1

    .line 610
    :try_start_1
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string/jumbo v1, "yyyy-MM-dd\'T\'HH:mm:ssZ"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 611
    invoke-virtual {v0, p0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/text/ParseException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    const-string p0, ""

    .line 615
    :goto_0
    invoke-virtual {v0}, Ljava/text/ParseException;->printStackTrace()V

    .line 618
    :try_start_2
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string/jumbo v1, "yyyy-MM-dd\'T\'HH:mm:ss\'Z\'"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 619
    invoke-virtual {v0, p0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide v0
    :try_end_2
    .catch Ljava/text/ParseException; {:try_start_2 .. :try_end_2} :catch_2

    const-wide/32 v2, 0x36ee80

    add-long/2addr v0, v2

    goto :goto_2

    :catch_2
    move-exception p0

    .line 621
    invoke-virtual {p0}, Ljava/text/ParseException;->printStackTrace()V

    goto :goto_1

    :catch_3
    move-exception p0

    .line 613
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    const-wide/16 v0, -0x1

    :goto_2
    return-wide v0
.end method

.method private getNetProvider()Lorg/readium/sdk/lcp/NetProvider;
    .locals 3

    .line 495
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->lcpNetProvider:Lorg/readium/sdk/lcp/NetProvider;

    if-nez v0, :cond_0

    .line 496
    new-instance v0, Lorg/readium/sdk/lcp/NetProvider;

    iget-object v1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/readium/sdk/lcp/NetProvider;-><init>(Landroid/content/Context;Landroid/app/Activity;)V

    iput-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->lcpNetProvider:Lorg/readium/sdk/lcp/NetProvider;

    .line 498
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->lcpNetProvider:Lorg/readium/sdk/lcp/NetProvider;

    return-object v0
.end method

.method public static getStartDateAsLong(Ljava/lang/String;)J
    .locals 4

    const-string v0, ""

    const-wide/16 v1, -0x1

    .line 636
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-static {p0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->getLcplLicenseContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v3, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "rights"

    .line 637
    invoke-virtual {v3, p0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    const-string/jumbo v3, "start"

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 638
    new-instance p0, Ljava/text/SimpleDateFormat;

    const-string/jumbo v3, "yyyy-MM-dd\'T\'HH:mm:ssZ"

    invoke-direct {p0, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 639
    invoke-virtual {p0, v0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide v1
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 650
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception p0

    .line 641
    invoke-virtual {p0}, Ljava/text/ParseException;->printStackTrace()V

    .line 644
    :try_start_1
    new-instance p0, Ljava/text/SimpleDateFormat;

    const-string/jumbo v3, "yyyy-MM-dd\'T\'HH:mm:ss\'Z\'"

    invoke-direct {p0, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 645
    invoke-virtual {p0, v0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide v0
    :try_end_1
    .catch Ljava/text/ParseException; {:try_start_1 .. :try_end_1} :catch_2

    const-wide/32 v2, 0x36ee80

    add-long/2addr v0, v2

    move-wide v1, v0

    goto :goto_0

    :catch_2
    move-exception p0

    .line 647
    invoke-virtual {p0}, Ljava/text/ParseException;->printStackTrace()V

    :goto_0
    return-wide v1
.end method

.method public static getStartDateAsLongFromLicenseContent(Ljava/lang/String;)J
    .locals 4

    const-string v0, ""

    const-wide/16 v1, -0x1

    .line 715
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "rights"

    .line 716
    invoke-virtual {v3, p0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    const-string/jumbo v3, "start"

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 717
    new-instance p0, Ljava/text/SimpleDateFormat;

    const-string/jumbo v3, "yyyy-MM-dd\'T\'HH:mm:ssZ"

    invoke-direct {p0, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 718
    invoke-virtual {p0, v0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide v1
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 729
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception p0

    .line 720
    invoke-virtual {p0}, Ljava/text/ParseException;->printStackTrace()V

    .line 723
    :try_start_1
    new-instance p0, Ljava/text/SimpleDateFormat;

    const-string/jumbo v3, "yyyy-MM-dd\'T\'HH:mm:ss\'Z\'"

    invoke-direct {p0, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 724
    invoke-virtual {p0, v0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide v0
    :try_end_1
    .catch Ljava/text/ParseException; {:try_start_1 .. :try_end_1} :catch_2

    const-wide/32 v2, 0x36ee80

    add-long/2addr v0, v2

    move-wide v1, v0

    goto :goto_0

    :catch_2
    move-exception p0

    .line 726
    invoke-virtual {p0}, Ljava/text/ParseException;->printStackTrace()V

    :goto_0
    return-wide v1
.end method

.method private getStatusDocumentHandler()Lorg/readium/sdk/lcp/StatusDocumentHandler;
    .locals 1

    .line 506
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->statusDocumentHandler:Lorg/readium/sdk/lcp/StatusDocumentHandler;

    if-nez v0, :cond_0

    .line 507
    new-instance v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$5;

    invoke-direct {v0, p0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$5;-><init>(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;)V

    iput-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->statusDocumentHandler:Lorg/readium/sdk/lcp/StatusDocumentHandler;

    .line 528
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->statusDocumentHandler:Lorg/readium/sdk/lcp/StatusDocumentHandler;

    return-object v0
.end method

.method private getStorageProvider()Lorg/readium/sdk/lcp/StorageProvider;
    .locals 2

    .line 484
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->lcpStorageProvider:Lorg/readium/sdk/lcp/StorageProvider;

    if-nez v0, :cond_0

    .line 485
    new-instance v0, Lorg/readium/sdk/lcp/StorageProvider;

    iget-object v1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/readium/sdk/lcp/StorageProvider;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->lcpStorageProvider:Lorg/readium/sdk/lcp/StorageProvider;

    .line 487
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->lcpStorageProvider:Lorg/readium/sdk/lcp/StorageProvider;

    return-object v0
.end method

.method private handleDecryption(Lorg/readium/sdk/lcp/License;)V
    .locals 7

    .line 343
    new-instance v6, Lde/telekom/epub/lcp/care/CareExtension;

    iget-object v1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->context:Landroid/content/Context;

    iget-object v2, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->lcpService:Lorg/readium/sdk/lcp/Service;

    iget-object v3, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->bookPath:Ljava/lang/String;

    const/4 v5, 0x0

    move-object v0, v6

    move-object v4, p1

    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/lcp/care/CareExtension;-><init>(Landroid/content/Context;Lorg/readium/sdk/lcp/Service;Ljava/lang/String;Lorg/readium/sdk/lcp/License;Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;)V

    new-instance v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$3;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$3;-><init>(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;Lorg/readium/sdk/lcp/License;)V

    invoke-virtual {v6, v0}, Lde/telekom/epub/lcp/care/CareExtension;->launchCareAuthenticationProcessing(Lde/telekom/epub/lcp/care/CareExtension$OnCareProcessingFinishedListener;)V

    return-void
.end method

.method private initLcpService()V
    .locals 5

    .line 332
    invoke-direct {p0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->getCertificateContent()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->getStorageProvider()Lorg/readium/sdk/lcp/StorageProvider;

    move-result-object v1

    invoke-direct {p0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->getNetProvider()Lorg/readium/sdk/lcp/NetProvider;

    move-result-object v2

    .line 333
    invoke-direct {p0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->getCredentialHandler()Lorg/readium/sdk/lcp/CredentialHandler;

    move-result-object v3

    invoke-direct {p0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->getStatusDocumentHandler()Lorg/readium/sdk/lcp/StatusDocumentHandler;

    move-result-object v4

    .line 331
    invoke-static {v0, v1, v2, v3, v4}, Lorg/readium/sdk/lcp/ServiceFactory;->build(Ljava/lang/String;Lorg/readium/sdk/lcp/StorageProvider;Lorg/readium/sdk/lcp/NetProvider;Lorg/readium/sdk/lcp/CredentialHandler;Lorg/readium/sdk/lcp/StatusDocumentHandler;)Lorg/readium/sdk/lcp/Service;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->lcpService:Lorg/readium/sdk/lcp/Service;

    return-void
.end method

.method private initializeStatusDocumentProcessing(Ljava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 321
    new-instance v5, Lde/telekom/epub/lcp/LCPDeviceIDManager;

    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v5, v0}, Lde/telekom/epub/lcp/LCPDeviceIDManager;-><init>(Landroid/content/Context;)V

    .line 322
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "new StatusdocumentProcessing 2("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->context:Landroid/content/Context;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->lcpService:Lorg/readium/sdk/lcp/Service;

    if-eqz v4, :cond_1

    const/4 v2, 0x1

    :cond_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->bookPath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "wingwing"

    invoke-static {v1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 324
    new-instance v6, Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->lcpService:Lorg/readium/sdk/lcp/Service;

    invoke-static {p1}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->getEpubLcpLicenseContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lorg/readium/sdk/lcp/Service;->openLicense(Ljava/lang/String;)Lorg/readium/sdk/lcp/License;

    move-result-object v4

    move-object v0, v6

    move-object v3, p1

    invoke-direct/range {v0 .. v5}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;-><init>(Landroid/content/Context;Lorg/readium/sdk/lcp/Service;Ljava/lang/String;Lorg/readium/sdk/lcp/License;Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;)V

    iput-object v6, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->statusDocumentProcessing:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    return-void
.end method

.method public static isLcpContent(Ljava/lang/String;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p0, :cond_3

    const-string v0, ".lcpl"

    .line 149
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    return v2

    .line 153
    :cond_0
    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-direct {v1, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V

    .line 154
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object p0

    .line 156
    :cond_1
    invoke-interface {p0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 157
    invoke-interface {p0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/zip/ZipEntry;

    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 158
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V

    return v2

    .line 162
    :cond_2
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V

    const/4 p0, 0x0

    return p0

    .line 147
    :cond_3
    new-instance p0, Ljava/io/IOException;

    const-string v0, "BookPath null"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :goto_0
    throw p0

    :goto_1
    goto :goto_0
.end method

.method public static isLcplFile(Ljava/lang/String;)Z
    .locals 1

    if-eqz p0, :cond_0

    const-string v0, ".lcpl"

    .line 128
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private launchStatusDocumentProcessing()V
    .locals 7

    .line 383
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->statusDocumentProcessing:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    if-eqz v0, :cond_0

    .line 384
    invoke-virtual {v0}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->cancel()V

    const/4 v0, 0x0

    .line 385
    iput-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->statusDocumentProcessing:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    .line 388
    :cond_0
    new-instance v6, Lde/telekom/epub/lcp/LCPDeviceIDManager;

    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v6, v0}, Lde/telekom/epub/lcp/LCPDeviceIDManager;-><init>(Landroid/content/Context;)V

    .line 390
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "new StatusdocumentProcessing 3("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->context:Landroid/content/Context;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->lcpService:Lorg/readium/sdk/lcp/Service;

    if-eqz v4, :cond_2

    const/4 v2, 0x1

    :cond_2
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->bookPath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "wingwing"

    invoke-static {v1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 391
    new-instance v0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    iget-object v1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->lcpService:Lorg/readium/sdk/lcp/Service;

    iget-object v4, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->bookPath:Ljava/lang/String;

    iget-object v5, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->lcpLicense:Lorg/readium/sdk/lcp/License;

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;-><init>(Landroid/content/Context;Lorg/readium/sdk/lcp/Service;Ljava/lang/String;Lorg/readium/sdk/lcp/License;Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;)V

    iput-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->statusDocumentProcessing:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    .line 393
    new-instance v1, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4;

    invoke-direct {v1, p0, v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$4;-><init>(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;Lorg/readium/sdk/lcp/StatusDocumentProcessing;)V

    invoke-virtual {v0, v1}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->start(Lorg/readium/sdk/lcp/StatusDocumentProcessing$IListener;)V

    return-void
.end method

.method public static verifyLcpIsNotSupported(Lde/telekom/epub/business/beans/BeanDeliverable;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 135
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->isLcpContent(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 136
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p0

    invoke-virtual {p0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isLcpActive()Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p0

    invoke-virtual {p0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getResellerIdStringValue()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public getLcpContentUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 741
    invoke-virtual {p0, p1}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->getLcpLicense(Ljava/lang/String;)Lorg/readium/sdk/lcp/License;

    move-result-object p1

    invoke-virtual {p1}, Lorg/readium/sdk/lcp/License;->getLink_Publication()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getLcpLicense(Ljava/lang/String;)Lorg/readium/sdk/lcp/License;
    .locals 3

    const/4 v0, 0x0

    .line 752
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1

    .line 760
    :try_start_1
    invoke-virtual {v1}, Ljava/io/InputStream;->available()I

    move-result p1

    new-array p1, p1, [B

    .line 761
    invoke-virtual {v1, p1}, Ljava/io/InputStream;->read([B)I

    .line 762
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 763
    new-instance v1, Ljava/lang/String;

    const-string v2, "UTF-8"

    invoke-direct {v1, p1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 768
    iget-object p1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->lcpService:Lorg/readium/sdk/lcp/Service;

    invoke-virtual {p1, v1}, Lorg/readium/sdk/lcp/Service;->openLicense(Ljava/lang/String;)Lorg/readium/sdk/lcp/License;

    move-result-object p1

    return-object p1

    :catch_0
    move-exception p1

    .line 765
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    return-object v0

    :catch_1
    move-exception p1

    .line 754
    invoke-virtual {p1}, Ljava/io/FileNotFoundException;->printStackTrace()V

    return-object v0
.end method

.method public initialize(Ljava/lang/String;)V
    .locals 7

    .line 203
    iput-object p1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->bookPath:Ljava/lang/String;

    .line 205
    :try_start_0
    invoke-static {p1}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->getEpubLcpLicenseContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 206
    iget-object v1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->lcpService:Lorg/readium/sdk/lcp/Service;

    invoke-virtual {v1, p1, v0}, Lorg/readium/sdk/lcp/Service;->injectLicense(Ljava/lang/String;Ljava/lang/String;)V

    .line 207
    iget-object v1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->lcpService:Lorg/readium/sdk/lcp/Service;

    invoke-virtual {v1, v0}, Lorg/readium/sdk/lcp/Service;->openLicense(Ljava/lang/String;)Lorg/readium/sdk/lcp/License;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->lcpLicense:Lorg/readium/sdk/lcp/License;

    if-nez v0, :cond_0

    .line 209
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->LOG_TAG:Ljava/lang/String;

    const-string v1, "lcpLicense seems to be null!"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 212
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 215
    :cond_0
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->statusDocumentProcessing:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 216
    iput-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->statusDocumentProcessing:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    .line 219
    :cond_1
    new-instance v6, Lde/telekom/epub/lcp/LCPDeviceIDManager;

    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v6, v0}, Lde/telekom/epub/lcp/LCPDeviceIDManager;-><init>(Landroid/content/Context;)V

    .line 220
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "new StatusdocumentProcessing 1("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->context:Landroid/content/Context;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    const/4 v1, 0x1

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->lcpService:Lorg/readium/sdk/lcp/Service;

    if-eqz v4, :cond_3

    const/4 v2, 0x1

    :cond_3
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "wingwing"

    invoke-static {v1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 221
    new-instance v0, Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    iget-object v1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->lcpService:Lorg/readium/sdk/lcp/Service;

    iget-object v5, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->lcpLicense:Lorg/readium/sdk/lcp/License;

    move-object v1, v0

    move-object v4, p1

    invoke-direct/range {v1 .. v6}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;-><init>(Landroid/content/Context;Lorg/readium/sdk/lcp/Service;Ljava/lang/String;Lorg/readium/sdk/lcp/License;Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;)V

    iput-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->statusDocumentProcessing:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    return-void
.end method

.method public onDestroy()V
    .locals 1

    const/4 v0, 0x0

    .line 772
    iput-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->context:Landroid/content/Context;

    .line 773
    iput-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->activity:Landroid/app/Activity;

    .line 774
    iput-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->listener:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LcpDecryptionListener;

    .line 775
    iput-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->lcpService:Lorg/readium/sdk/lcp/Service;

    .line 776
    iput-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->lcpStorageProvider:Lorg/readium/sdk/lcp/StorageProvider;

    .line 777
    iput-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->lcpNetProvider:Lorg/readium/sdk/lcp/NetProvider;

    .line 778
    iput-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->credentialHandler:Lorg/readium/sdk/lcp/CredentialHandler;

    .line 779
    iput-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->statusDocumentProcessing:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    .line 780
    iput-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->statusDocumentHandler:Lorg/readium/sdk/lcp/StatusDocumentHandler;

    return-void
.end method

.method public onRenewLicense(Ljava/lang/String;Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStateUpdateListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 250
    invoke-direct {p0, p1}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->initializeStatusDocumentProcessing(Ljava/lang/String;)V

    .line 251
    iget-object p1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->statusDocumentProcessing:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    invoke-virtual {p1}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->isLicenseStatusUrlAvailable()Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 254
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->statusDocumentProcessing:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    new-instance v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$1;

    invoke-direct {v0, p0, p1, p2}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$1;-><init>(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;Lorg/readium/sdk/lcp/StatusDocumentProcessing;Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStateUpdateListener;)V

    invoke-virtual {p1, v0}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->start(Lorg/readium/sdk/lcp/StatusDocumentProcessing$IListener;)V

    return-void
.end method

.method public onReturnLicense(Ljava/lang/String;Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStateUpdateListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 287
    invoke-direct {p0, p1}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->initializeStatusDocumentProcessing(Ljava/lang/String;)V

    .line 288
    iget-object p1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->statusDocumentProcessing:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    invoke-virtual {p1}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->isLicenseStatusUrlAvailable()Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 291
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->statusDocumentProcessing:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    new-instance v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$2;

    invoke-direct {v0, p0, p1, p2}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$2;-><init>(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;Lorg/readium/sdk/lcp/StatusDocumentProcessing;Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStateUpdateListener;)V

    invoke-virtual {p1, v0}, Lorg/readium/sdk/lcp/StatusDocumentProcessing;->start(Lorg/readium/sdk/lcp/StatusDocumentProcessing$IListener;)V

    return-void
.end method

.method public setBookPath(Ljava/lang/String;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->bookPath:Ljava/lang/String;

    return-void
.end method

.method public setDownloadedBookInfromation(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 110
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->lcpService:Lorg/readium/sdk/lcp/Service;

    invoke-virtual {p0, p2}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->getLcpLicense(Ljava/lang/String;)Lorg/readium/sdk/lcp/License;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lorg/readium/sdk/lcp/Service;->injectLicense(Ljava/lang/String;Lorg/readium/sdk/lcp/License;)V

    return-void
.end method

.method public setDownloadedBookInfromation(Ljava/lang/String;Lorg/readium/sdk/lcp/License;)V
    .locals 1

    .line 119
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->lcpService:Lorg/readium/sdk/lcp/Service;

    invoke-virtual {v0, p1, p2}, Lorg/readium/sdk/lcp/Service;->injectLicense(Ljava/lang/String;Lorg/readium/sdk/lcp/License;)V

    return-void
.end method
