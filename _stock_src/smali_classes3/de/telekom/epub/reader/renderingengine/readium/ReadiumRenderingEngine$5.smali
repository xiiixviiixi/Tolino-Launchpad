.class Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$5;
.super Ljava/lang/Object;
.source "ReadiumRenderingEngine.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$LcpDecryptionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->initLcpService()Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)V
    .locals 0

    .line 288
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$5;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDecryptionFailed()V
    .locals 3

    .line 327
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$5;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$1900(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "Decryption failed/aborted, closing reader !"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 328
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$5;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$1900(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    const-string v0, "LCP_Status"

    const-string v1, "onDecryptionFailed"

    .line 329
    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onDecryptionSuccessfulyFinished()V
    .locals 4

    const-string v0, "LCP_Status"

    const-string v1, "onDecryptionSuccessfulyFinished"

    .line 291
    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 292
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$5;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$1400(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 293
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$5;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$1402(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;Z)Z

    .line 294
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$5;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$1500(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)I

    move-result v1

    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$5;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v2}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$1600(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)I

    move-result v2

    invoke-static {v0, v1, v2}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$1200(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;II)V

    .line 296
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$5;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$1700(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 297
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$5;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$1300(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$5;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$1800(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ".epub"

    const-string v3, ".lcpl"

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;->onRequestContentDeletion(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onStatusCancelled()V
    .locals 3

    .line 315
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$5;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$1900(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "Publication cancelled, closing reader !"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 316
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$5;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$1900(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    const-string v0, "LCP_Status"

    const-string v1, "onStatusCancelled"

    .line 317
    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onStatusInactive()V
    .locals 3

    .line 303
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$5;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$1900(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "Publication inactive, closing reader !"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 304
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$5;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$1900(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    const-string v0, "LCP_Status"

    const-string v1, "onStatusInactive"

    .line 305
    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onStatusReturned()V
    .locals 3

    .line 321
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$5;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$1900(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "Publication returned, , closing reader !"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 322
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$5;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$1900(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    const-string v0, "LCP_Status"

    const-string v1, "onStatusReturned"

    .line 323
    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onStatusRevoked()V
    .locals 3

    .line 309
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$5;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$1900(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "Publication revoked, closing reader !"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 310
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$5;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$1900(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    const-string v0, "LCP_Status"

    const-string v1, "onStatusRevoked"

    .line 311
    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
