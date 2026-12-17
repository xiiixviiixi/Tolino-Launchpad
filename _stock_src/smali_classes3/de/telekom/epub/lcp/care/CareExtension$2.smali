.class Lde/telekom/epub/lcp/care/CareExtension$2;
.super Lorg/readium/sdk/lcp/DoneCallback;
.source "CareExtension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/lcp/care/CareExtension;->launchCareAuthenticationProcessing(Lde/telekom/epub/lcp/care/CareExtension$OnCareProcessingFinishedListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/lcp/care/CareExtension;

.field final synthetic val$listener:Lde/telekom/epub/lcp/care/CareExtension$OnCareProcessingFinishedListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/lcp/care/CareExtension;Lde/telekom/epub/lcp/care/CareExtension$OnCareProcessingFinishedListener;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lde/telekom/epub/lcp/care/CareExtension$2;->this$0:Lde/telekom/epub/lcp/care/CareExtension;

    iput-object p2, p0, Lde/telekom/epub/lcp/care/CareExtension$2;->val$listener:Lde/telekom/epub/lcp/care/CareExtension$OnCareProcessingFinishedListener;

    invoke-direct {p0}, Lorg/readium/sdk/lcp/DoneCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public Done(Z)V
    .locals 3

    if-eqz p1, :cond_1

    .line 74
    iget-object p1, p0, Lde/telekom/epub/lcp/care/CareExtension$2;->this$0:Lde/telekom/epub/lcp/care/CareExtension;

    invoke-static {p1}, Lde/telekom/epub/lcp/care/CareExtension;->access$200(Lde/telekom/epub/lcp/care/CareExtension;)Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    move-result-object p1

    invoke-virtual {p1}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->getUserKey()Ljava/lang/String;

    move-result-object p1

    .line 75
    iget-object v0, p0, Lde/telekom/epub/lcp/care/CareExtension$2;->this$0:Lde/telekom/epub/lcp/care/CareExtension;

    invoke-static {v0}, Lde/telekom/epub/lcp/care/CareExtension;->access$300(Lde/telekom/epub/lcp/care/CareExtension;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DoneCallback: key="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_4

    .line 77
    iget-object v0, p0, Lde/telekom/epub/lcp/care/CareExtension$2;->this$0:Lde/telekom/epub/lcp/care/CareExtension;

    invoke-static {v0}, Lde/telekom/epub/lcp/care/CareExtension;->access$400(Lde/telekom/epub/lcp/care/CareExtension;)Lorg/readium/sdk/lcp/License;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/readium/sdk/lcp/License;->decryptByUserKey(Ljava/lang/String;)V

    .line 78
    iget-object p1, p0, Lde/telekom/epub/lcp/care/CareExtension$2;->this$0:Lde/telekom/epub/lcp/care/CareExtension;

    invoke-static {p1}, Lde/telekom/epub/lcp/care/CareExtension;->access$400(Lde/telekom/epub/lcp/care/CareExtension;)Lorg/readium/sdk/lcp/License;

    move-result-object p1

    invoke-virtual {p1}, Lorg/readium/sdk/lcp/License;->isDecrypted()Z

    move-result p1

    if-nez p1, :cond_0

    .line 80
    iget-object p1, p0, Lde/telekom/epub/lcp/care/CareExtension$2;->this$0:Lde/telekom/epub/lcp/care/CareExtension;

    invoke-static {p1}, Lde/telekom/epub/lcp/care/CareExtension;->access$300(Lde/telekom/epub/lcp/care/CareExtension;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Wrong userkey: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/lcp/care/CareExtension$2;->this$0:Lde/telekom/epub/lcp/care/CareExtension;

    invoke-static {v1}, Lde/telekom/epub/lcp/care/CareExtension;->access$500(Lde/telekom/epub/lcp/care/CareExtension;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 83
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/lcp/care/CareExtension$2;->this$0:Lde/telekom/epub/lcp/care/CareExtension;

    invoke-static {p1}, Lde/telekom/epub/lcp/care/CareExtension;->access$000(Lde/telekom/epub/lcp/care/CareExtension;)Lde/telekom/epub/lcp/care/CareLoginDialog;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/lcp/care/CareLoginDialog;->cancel()V

    .line 84
    iget-object p1, p0, Lde/telekom/epub/lcp/care/CareExtension$2;->val$listener:Lde/telekom/epub/lcp/care/CareExtension$OnCareProcessingFinishedListener;

    invoke-interface {p1}, Lde/telekom/epub/lcp/care/CareExtension$OnCareProcessingFinishedListener;->onCareHandlingSuccessful()V

    goto :goto_0

    .line 88
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/lcp/care/CareExtension$2;->this$0:Lde/telekom/epub/lcp/care/CareExtension;

    invoke-static {p1}, Lde/telekom/epub/lcp/care/CareExtension;->access$200(Lde/telekom/epub/lcp/care/CareExtension;)Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    move-result-object p1

    invoke-virtual {p1}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->isError()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 89
    iget-object p1, p0, Lde/telekom/epub/lcp/care/CareExtension$2;->this$0:Lde/telekom/epub/lcp/care/CareExtension;

    invoke-static {p1}, Lde/telekom/epub/lcp/care/CareExtension;->access$300(Lde/telekom/epub/lcp/care/CareExtension;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error in Care Authentication: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/lcp/care/CareExtension$2;->this$0:Lde/telekom/epub/lcp/care/CareExtension;

    invoke-static {v1}, Lde/telekom/epub/lcp/care/CareExtension;->access$200(Lde/telekom/epub/lcp/care/CareExtension;)Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    move-result-object v1

    invoke-virtual {v1}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->getErrorMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/lcp/care/CareExtension$2;->this$0:Lde/telekom/epub/lcp/care/CareExtension;

    invoke-static {p1}, Lde/telekom/epub/lcp/care/CareExtension;->access$200(Lde/telekom/epub/lcp/care/CareExtension;)Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    move-result-object p1

    invoke-virtual {p1}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->getShouldRetry()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 92
    iget-object p1, p0, Lde/telekom/epub/lcp/care/CareExtension$2;->this$0:Lde/telekom/epub/lcp/care/CareExtension;

    invoke-static {p1}, Lde/telekom/epub/lcp/care/CareExtension;->access$000(Lde/telekom/epub/lcp/care/CareExtension;)Lde/telekom/epub/lcp/care/CareLoginDialog;

    move-result-object p1

    .line 93
    invoke-virtual {p1}, Lde/telekom/epub/lcp/care/CareLoginDialog;->show()V

    .line 94
    invoke-virtual {p1}, Lde/telekom/epub/lcp/care/CareLoginDialog;->onWrongPassphrase()V

    goto :goto_0

    .line 96
    :cond_3
    iget-object p1, p0, Lde/telekom/epub/lcp/care/CareExtension$2;->this$0:Lde/telekom/epub/lcp/care/CareExtension;

    invoke-static {p1}, Lde/telekom/epub/lcp/care/CareExtension;->access$000(Lde/telekom/epub/lcp/care/CareExtension;)Lde/telekom/epub/lcp/care/CareLoginDialog;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/lcp/care/CareLoginDialog;->cancel()V

    .line 97
    iget-object p1, p0, Lde/telekom/epub/lcp/care/CareExtension$2;->val$listener:Lde/telekom/epub/lcp/care/CareExtension$OnCareProcessingFinishedListener;

    invoke-interface {p1}, Lde/telekom/epub/lcp/care/CareExtension$OnCareProcessingFinishedListener;->onCareHandlingFailed()V

    :cond_4
    :goto_0
    return-void
.end method
