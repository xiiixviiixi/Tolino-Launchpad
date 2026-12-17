.class Lde/telekom/epub/lcp/care/CareExtension$1;
.super Ljava/lang/Object;
.source "CareExtension.java"

# interfaces
.implements Lorg/readium/sdk/lcp/CredentialHandler;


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


# direct methods
.method constructor <init>(Lde/telekom/epub/lcp/care/CareExtension;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lde/telekom/epub/lcp/care/CareExtension$1;->this$0:Lde/telekom/epub/lcp/care/CareExtension;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public decrypt(Lorg/readium/sdk/lcp/License;)V
    .locals 1

    .line 61
    iget-object p1, p0, Lde/telekom/epub/lcp/care/CareExtension$1;->this$0:Lde/telekom/epub/lcp/care/CareExtension;

    invoke-static {p1}, Lde/telekom/epub/lcp/care/CareExtension;->access$100(Lde/telekom/epub/lcp/care/CareExtension;)Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    new-instance v0, Lde/telekom/epub/lcp/care/CareExtension$1$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/lcp/care/CareExtension$1$1;-><init>(Lde/telekom/epub/lcp/care/CareExtension$1;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
