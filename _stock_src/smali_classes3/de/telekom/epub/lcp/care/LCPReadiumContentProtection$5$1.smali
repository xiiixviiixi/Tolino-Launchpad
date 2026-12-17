.class Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$5$1;
.super Ljava/lang/Object;
.source "LCPReadiumContentProtection.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$5;->process(Lorg/readium/sdk/lcp/License;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$5;


# direct methods
.method constructor <init>(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$5;)V
    .locals 0

    .line 515
    iput-object p1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$5$1;->this$1:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 518
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$5$1;->this$1:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$5;

    iget-object v0, v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$5;->this$0:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    invoke-static {v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->access$400(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;)Lorg/readium/sdk/lcp/License;

    move-result-object v0

    invoke-virtual {v0}, Lorg/readium/sdk/lcp/License;->isDecrypted()Z

    move-result v0

    if-nez v0, :cond_0

    .line 519
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$5$1;->this$1:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$5;

    iget-object v0, v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$5;->this$0:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    invoke-static {v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->access$500(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Decryption failed..."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 521
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$5$1;->this$1:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$5;

    iget-object v0, v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$5;->this$0:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    invoke-static {v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->access$500(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Status document processing."

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 522
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$5$1;->this$1:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$5;

    iget-object v0, v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$5;->this$0:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    invoke-static {v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->access$600(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;)V

    return-void
.end method
