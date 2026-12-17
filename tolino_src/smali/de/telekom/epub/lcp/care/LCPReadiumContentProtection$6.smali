.class Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$6;
.super Ljava/lang/Object;
.source "LCPReadiumContentProtection.java"

# interfaces
.implements Lorg/readium/sdk/lcp/CredentialHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->getCredentialHandler()Lorg/readium/sdk/lcp/CredentialHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;


# direct methods
.method constructor <init>(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;)V
    .locals 0

    .line 537
    iput-object p1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$6;->this$0:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public decrypt(Lorg/readium/sdk/lcp/License;)V
    .locals 1

    .line 540
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$6;->this$0:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    invoke-static {v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->access$400(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;)Lorg/readium/sdk/lcp/License;

    .line 543
    iget-object v0, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$6;->this$0:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    invoke-static {v0, p1}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->access$402(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;Lorg/readium/sdk/lcp/License;)Lorg/readium/sdk/lcp/License;

    .line 545
    iget-object p1, p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$6;->this$0:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    invoke-static {p1}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->access$300(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;)Landroid/app/Activity;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$6$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$6$1;-><init>(Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$6;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
