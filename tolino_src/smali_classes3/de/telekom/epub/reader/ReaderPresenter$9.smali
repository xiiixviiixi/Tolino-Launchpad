.class Lde/telekom/epub/reader/ReaderPresenter$9;
.super Ljava/lang/Object;
.source "ReaderPresenter.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/IRenderingEngine$LcpDecryptionHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/ReaderPresenter;->getLcpDecryptionHandler()Lde/telekom/epub/reader/renderingengine/IRenderingEngine$LcpDecryptionHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field decryptedEncKey:Ljava/lang/String;

.field lcpEncryptionXml:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml;

.field final synthetic this$0:Lde/telekom/epub/reader/ReaderPresenter;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/ReaderPresenter;)V
    .locals 0

    .line 616
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$9;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 617
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$9;->decryptedEncKey:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$1000(Lde/telekom/epub/reader/ReaderPresenter$9;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 616
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/ReaderPresenter$9;->sha256HashPassphrase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private checkPassphrase(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEncryptionKeyAcquired;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 14

    move-object v9, p0

    .line 657
    :try_start_0
    invoke-static {}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getInstance()Lde/telekom/epub/persistence/db/RoomDbHelper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getLcpPassphraseDao()Lde/telekom/epub/reader/model/LcpPassphraseDao;

    move-result-object v7

    move-object/from16 v0, p2

    move-object/from16 v5, p3

    .line 658
    invoke-direct {p0, v7, v0, v5}, Lde/telekom/epub/reader/ReaderPresenter$9;->checkSavedPassphrases(Lde/telekom/epub/reader/model/LcpPassphraseDao;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    move-object/from16 v6, p4

    .line 660
    invoke-static {v1, v0, v6}, Lde/telekom/epub/utils/LcpRustDecryptor;->decryptContentKeyNative(Ljava/lang/String;ZLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v9, Lde/telekom/epub/reader/ReaderPresenter$9;->decryptedEncKey:Ljava/lang/String;

    const-string v1, "\""

    const-string v2, ""

    .line 661
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v9, Lde/telekom/epub/reader/ReaderPresenter$9;->decryptedEncKey:Ljava/lang/String;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1

    move-object v10, p1

    .line 662
    :try_start_1
    invoke-interface {p1, v0}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEncryptionKeyAcquired;->done(Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    move-object v10, p1

    move-object/from16 v6, p4

    .line 664
    iget-object v1, v9, Lde/telekom/epub/reader/ReaderPresenter$9;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {v1}, Lde/telekom/epub/reader/ReaderPresenter;->access$000(Lde/telekom/epub/reader/ReaderPresenter;)Landroid/content/Context;

    move-result-object v11

    invoke-static/range {p5 .. p5}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->getDescHintFromLicenseContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    new-instance v13, Lde/telekom/epub/reader/ReaderPresenter$9$1;

    move-object v1, v13

    move-object v2, p0

    move-object/from16 v3, p5

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object v8, p1

    invoke-direct/range {v1 .. v8}, Lde/telekom/epub/reader/ReaderPresenter$9$1;-><init>(Lde/telekom/epub/reader/ReaderPresenter$9;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/reader/model/LcpPassphraseDao;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEncryptionKeyAcquired;)V

    invoke-static {v11, v12, v13}, Lde/telekom/epub/lcp/LcpDecryptionDialog;->getDecryptionDialog(Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/lcp/LcpDecryptionHandler;)Lde/telekom/epub/lcp/LcpDecryptionDialog;

    move-result-object v0

    .line 698
    invoke-virtual {v0}, Lde/telekom/epub/lcp/LcpDecryptionDialog;->show()V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    move-object v10, p1

    .line 701
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    .line 702
    invoke-interface {p1}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEncryptionKeyAcquired;->failed()V

    :goto_1
    return-void
.end method

.method private checkSavedPassphrases(Lde/telekom/epub/reader/model/LcpPassphraseDao;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 723
    invoke-interface {p1}, Lde/telekom/epub/reader/model/LcpPassphraseDao;->getAll()Ljava/util/List;

    move-result-object v0

    .line 724
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_1

    .line 725
    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter$9;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {v1}, Lde/telekom/epub/reader/ReaderPresenter;->access$000(Lde/telekom/epub/reader/ReaderPresenter;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->getLcpSharedPreferences(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    .line 726
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/SharedPreferences;

    .line 727
    invoke-interface {v2}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 728
    new-instance v4, Lde/telekom/epub/reader/model/LcpPassphrase;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-direct {v4, v3}, Lde/telekom/epub/reader/model/LcpPassphrase;-><init>(Ljava/lang/String;)V

    .line 729
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 730
    invoke-interface {p1, v4}, Lde/telekom/epub/reader/model/LcpPassphraseDao;->insert(Lde/telekom/epub/reader/model/LcpPassphrase;)V

    goto :goto_0

    .line 735
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/reader/model/LcpPassphrase;

    .line 736
    invoke-virtual {v0}, Lde/telekom/epub/reader/model/LcpPassphrase;->getHashesPassphrase()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v1, v2, p2, p3}, Lde/telekom/epub/utils/LcpRustDecryptor;->checkPassphraseNative(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 737
    invoke-virtual {v0}, Lde/telekom/epub/reader/model/LcpPassphrase;->getHashesPassphrase()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3
    const/4 p1, 0x0

    return-object p1
.end method

.method private sha256HashPassphrase(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    :try_start_0
    const-string v0, "SHA-256"

    .line 709
    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 710
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p1

    .line 711
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 712
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_0

    .line 713
    aget-byte v2, p1, v1

    and-int/lit16 v2, v2, 0xff

    or-int/lit16 v2, v2, 0x100

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x3

    const/4 v4, 0x1

    invoke-virtual {v2, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 715
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 717
    invoke-virtual {p1}, Ljava/security/NoSuchAlgorithmException;->printStackTrace()V

    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public getDecryptedFile([BLjava/lang/String;)[B
    .locals 5

    const/4 v0, 0x1

    if-nez p2, :cond_0

    .line 779
    iget-object p2, p0, Lde/telekom/epub/reader/ReaderPresenter$9;->decryptedEncKey:Ljava/lang/String;

    invoke-static {p2, p1, v0}, Lde/telekom/epub/utils/LcpRustDecryptor;->decryptFileNative(Ljava/lang/String;[BZ)[B

    move-result-object p1

    return-object p1

    .line 782
    :cond_0
    :try_start_0
    invoke-virtual {p0, p2}, Lde/telekom/epub/reader/ReaderPresenter$9;->isEncrypted(Ljava/lang/String;)Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData;

    move-result-object v1

    if-eqz v1, :cond_2

    const-string v2, "LcpRust calling decryptFile for: %s"

    new-array v3, v0, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p2, v3, v4

    .line 784
    invoke-static {v2, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 785
    invoke-virtual {v1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData;->getEncryptionProperties()Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$EncryptionProperties;

    move-result-object p2

    invoke-virtual {p2}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$EncryptionProperties;->getEncryptionProperty()Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$EncryptionProperties$EncryptionProperty;

    move-result-object p2

    invoke-virtual {p2}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$EncryptionProperties$EncryptionProperty;->getCompression()Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$EncryptionProperties$EncryptionProperty$Compression;

    move-result-object p2

    invoke-virtual {p2}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$EncryptionProperties$EncryptionProperty$Compression;->getMethod()Ljava/lang/String;

    move-result-object p2

    const-string v1, "0"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 786
    iget-object p2, p0, Lde/telekom/epub/reader/ReaderPresenter$9;->decryptedEncKey:Ljava/lang/String;

    invoke-static {p2, p1, v4}, Lde/telekom/epub/utils/LcpRustDecryptor;->decryptFileNative(Ljava/lang/String;[BZ)[B

    move-result-object p1

    return-object p1

    .line 788
    :cond_1
    iget-object p2, p0, Lde/telekom/epub/reader/ReaderPresenter$9;->decryptedEncKey:Ljava/lang/String;

    invoke-static {p2, p1, v0}, Lde/telekom/epub/utils/LcpRustDecryptor;->decryptFileNative(Ljava/lang/String;[BZ)[B

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p2

    .line 792
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    return-object p1
.end method

.method public getEncryptionKey(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEncryptionKeyAcquired;)V
    .locals 9

    .line 632
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$9;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {v0}, Lde/telekom/epub/reader/ReaderPresenter;->access$900(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/model/DocumentInfo;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/DocumentInfo;->getDocumentType()I

    move-result v0

    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v1}, Lde/telekom/epub/business/types/DocumentType;->toInt()I

    move-result v1

    const-string v2, ""

    if-ne v0, v1, :cond_0

    .line 634
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$9;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {v0}, Lde/telekom/epub/reader/ReaderPresenter;->access$900(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/model/DocumentInfo;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/DocumentInfo;->getContentPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->getEpubLcpLicenseContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 635
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 637
    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter$9;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {v1}, Lde/telekom/epub/reader/ReaderPresenter;->access$900(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/model/DocumentInfo;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/DocumentInfo;->getContentPath()Ljava/lang/String;

    move-result-object v1

    const-string v3, ".epub"

    const-string v4, ".lcpl"

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->getLcplLicenseContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    goto :goto_0

    :catch_1
    move-exception v1

    move-object v0, v2

    .line 639
    :goto_0
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1

    .line 641
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$9;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {v0}, Lde/telekom/epub/reader/ReaderPresenter;->access$900(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/model/DocumentInfo;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/DocumentInfo;->getContentPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->getLcplLicenseContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_1
    :goto_1
    move-object v8, v0

    .line 645
    :try_start_2
    invoke-static {v8}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->getLicenseIdFromLicenseContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_4

    .line 646
    :try_start_3
    invoke-static {v8}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->getContentKeyCheckFromLicenseContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_3

    .line 647
    :try_start_4
    invoke-static {v8}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->getEncContentKeyFromLicenseContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_3

    :catch_2
    move-exception v3

    goto :goto_2

    :catch_3
    move-exception v3

    move-object v1, v2

    goto :goto_2

    :catch_4
    move-exception v3

    move-object v0, v2

    move-object v1, v0

    .line 649
    :goto_2
    invoke-virtual {v3}, Lorg/json/JSONException;->printStackTrace()V

    :goto_3
    move-object v6, v0

    move-object v5, v1

    move-object v7, v2

    move-object v3, p0

    move-object v4, p1

    .line 652
    invoke-direct/range {v3 .. v8}, Lde/telekom/epub/reader/ReaderPresenter$9;->checkPassphrase(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEncryptionKeyAcquired;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public isEncrypted(Ljava/lang/String;)Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string v3, "checking if %s is in encryption.xml"

    .line 750
    invoke-static {v3, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 751
    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter$9;->lcpEncryptionXml:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml;

    const/4 v3, 0x0

    if-nez v1, :cond_1

    .line 752
    new-instance v1, Lorg/simpleframework/xml/core/Persister;

    invoke-direct {v1}, Lorg/simpleframework/xml/core/Persister;-><init>()V

    .line 753
    new-instance v4, Ljava/util/zip/ZipFile;

    iget-object v5, p0, Lde/telekom/epub/reader/ReaderPresenter$9;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {v5}, Lde/telekom/epub/reader/ReaderPresenter;->access$900(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/model/DocumentInfo;

    move-result-object v5

    invoke-virtual {v5}, Lde/telekom/epub/reader/model/DocumentInfo;->getContentPath()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V

    .line 754
    invoke-static {v4}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->getEpubLcpEncryptionXmlStream(Ljava/util/zip/ZipFile;)Ljava/io/InputStream;

    move-result-object v5

    if-nez v5, :cond_0

    .line 756
    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->close()V

    return-object v3

    .line 759
    :cond_0
    const-class v6, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml;

    invoke-virtual {v1, v6, v5, v2}, Lorg/simpleframework/xml/core/Persister;->read(Ljava/lang/Class;Ljava/io/InputStream;Z)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml;

    iput-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter$9;->lcpEncryptionXml:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml;

    .line 760
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 761
    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->close()V

    :cond_1
    const-string v1, "META-INF/encryption.xml"

    .line 763
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "META-INF/container.xml"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    .line 767
    :cond_2
    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter$9;->lcpEncryptionXml:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml;

    iget-object v1, v1, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml;->encryptedData:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData;

    .line 768
    invoke-virtual {v4}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData;->getCipherData()Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$CipherData;

    move-result-object v5

    invoke-virtual {v5}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$CipherData;->getReference()Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$CipherData$CipherReference;

    move-result-object v5

    invoke-virtual {v5}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$CipherData$CipherReference;->getUri()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-virtual {v4}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData;->getEncryptionMethod()Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$EncryptionMethod;

    move-result-object v5

    invoke-virtual {v5}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpEncryptionXml$EncryptedData$EncryptionMethod;->getAlgorithm()Ljava/lang/String;

    move-result-object v5

    const-string v6, "http://www.w3.org/2001/04/xmlenc#aes256-cbc"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v2

    const-string p1, "! FOUND %s in enc xml !"

    .line 769
    invoke-static {p1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v4

    :cond_4
    :goto_0
    return-object v3
.end method

.method public isReady()Z
    .locals 1

    .line 622
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$9;->decryptedEncKey:Ljava/lang/String;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
