.class Lde/telekom/epub/reader/ReaderPresenter$9$1;
.super Ljava/lang/Object;
.source "ReaderPresenter.java"

# interfaces
.implements Lde/telekom/epub/lcp/LcpDecryptionHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/ReaderPresenter$9;->checkPassphrase(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEncryptionKeyAcquired;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/reader/ReaderPresenter$9;

.field final synthetic val$contentKeyCheck:Ljava/lang/String;

.field final synthetic val$encContentKey:Ljava/lang/String;

.field final synthetic val$lcpDao:Lde/telekom/epub/reader/model/LcpPassphraseDao;

.field final synthetic val$license:Ljava/lang/String;

.field final synthetic val$licenseId:Ljava/lang/String;

.field final synthetic val$onEncryptionKeyAcquired:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEncryptionKeyAcquired;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/ReaderPresenter$9;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/reader/model/LcpPassphraseDao;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEncryptionKeyAcquired;)V
    .locals 0

    .line 664
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$9$1;->this$1:Lde/telekom/epub/reader/ReaderPresenter$9;

    iput-object p2, p0, Lde/telekom/epub/reader/ReaderPresenter$9$1;->val$license:Ljava/lang/String;

    iput-object p3, p0, Lde/telekom/epub/reader/ReaderPresenter$9$1;->val$contentKeyCheck:Ljava/lang/String;

    iput-object p4, p0, Lde/telekom/epub/reader/ReaderPresenter$9$1;->val$licenseId:Ljava/lang/String;

    iput-object p5, p0, Lde/telekom/epub/reader/ReaderPresenter$9$1;->val$encContentKey:Ljava/lang/String;

    iput-object p6, p0, Lde/telekom/epub/reader/ReaderPresenter$9$1;->val$lcpDao:Lde/telekom/epub/reader/model/LcpPassphraseDao;

    iput-object p7, p0, Lde/telekom/epub/reader/ReaderPresenter$9$1;->val$onEncryptionKeyAcquired:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEncryptionKeyAcquired;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDecryptionDataEntered(Lde/telekom/epub/lcp/LcpDecryptionDialog;Ljava/lang/String;)V
    .locals 5

    .line 667
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$9$1;->val$license:Ljava/lang/String;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->isEncProfileOne(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 669
    invoke-static {p2}, Lde/telekom/epub/utils/LcpRustDecryptor;->lcpProfileOneifyPassphrase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 672
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter$9$1;->val$contentKeyCheck:Ljava/lang/String;

    iget-object v2, p0, Lde/telekom/epub/reader/ReaderPresenter$9$1;->val$licenseId:Ljava/lang/String;

    invoke-static {p2, v0, v1, v2}, Lde/telekom/epub/utils/LcpRustDecryptor;->checkPassphraseNative(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 673
    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter$9$1;->this$1:Lde/telekom/epub/reader/ReaderPresenter$9;

    iget-object v2, p0, Lde/telekom/epub/reader/ReaderPresenter$9$1;->val$encContentKey:Ljava/lang/String;

    invoke-static {p2, v0, v2}, Lde/telekom/epub/utils/LcpRustDecryptor;->decryptContentKeyNative(Ljava/lang/String;ZLjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lde/telekom/epub/reader/ReaderPresenter$9;->decryptedEncKey:Ljava/lang/String;

    .line 674
    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter$9$1;->this$1:Lde/telekom/epub/reader/ReaderPresenter$9;

    iget-object v2, v1, Lde/telekom/epub/reader/ReaderPresenter$9;->decryptedEncKey:Ljava/lang/String;

    const-string v3, "\""

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lde/telekom/epub/reader/ReaderPresenter$9;->decryptedEncKey:Ljava/lang/String;

    .line 675
    invoke-virtual {p1}, Lde/telekom/epub/lcp/LcpDecryptionDialog;->cancel()V

    if-nez v0, :cond_1

    .line 680
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$9$1;->this$1:Lde/telekom/epub/reader/ReaderPresenter$9;

    invoke-static {p1, p2}, Lde/telekom/epub/reader/ReaderPresenter$9;->access$1000(Lde/telekom/epub/reader/ReaderPresenter$9;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :cond_1
    if-eqz p2, :cond_2

    .line 683
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$9$1;->val$lcpDao:Lde/telekom/epub/reader/model/LcpPassphraseDao;

    new-instance v0, Lde/telekom/epub/reader/model/LcpPassphrase;

    invoke-direct {v0, p2}, Lde/telekom/epub/reader/model/LcpPassphrase;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, v0}, Lde/telekom/epub/reader/model/LcpPassphraseDao;->insert(Lde/telekom/epub/reader/model/LcpPassphrase;)V

    .line 686
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$9$1;->val$onEncryptionKeyAcquired:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEncryptionKeyAcquired;

    iget-object p2, p0, Lde/telekom/epub/reader/ReaderPresenter$9$1;->this$1:Lde/telekom/epub/reader/ReaderPresenter$9;

    iget-object p2, p2, Lde/telekom/epub/reader/ReaderPresenter$9;->decryptedEncKey:Ljava/lang/String;

    invoke-interface {p1, p2}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEncryptionKeyAcquired;->done(Ljava/lang/String;)V

    goto :goto_0

    .line 688
    :cond_3
    invoke-virtual {p1}, Lde/telekom/epub/lcp/LcpDecryptionDialog;->onWrongPassphrase()V

    :goto_0
    return-void
.end method

.method public onDecryptionFailure(Lde/telekom/epub/lcp/LcpDecryptionDialog;)V
    .locals 0

    .line 694
    invoke-virtual {p1}, Lde/telekom/epub/lcp/LcpDecryptionDialog;->cancel()V

    .line 695
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$9$1;->val$onEncryptionKeyAcquired:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEncryptionKeyAcquired;

    invoke-interface {p1}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEncryptionKeyAcquired;->failed()V

    .line 696
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$9$1;->this$1:Lde/telekom/epub/reader/ReaderPresenter$9;

    iget-object p1, p1, Lde/telekom/epub/reader/ReaderPresenter$9;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-virtual {p1}, Lde/telekom/epub/reader/ReaderPresenter;->handleFinish()V

    return-void
.end method
