.class Lde/telekom/epub/lcp/care/CareExtension$1$1;
.super Ljava/lang/Object;
.source "CareExtension.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/lcp/care/CareExtension$1;->decrypt(Lorg/readium/sdk/lcp/License;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/lcp/care/CareExtension$1;


# direct methods
.method constructor <init>(Lde/telekom/epub/lcp/care/CareExtension$1;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lde/telekom/epub/lcp/care/CareExtension$1$1;->this$1:Lde/telekom/epub/lcp/care/CareExtension$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 64
    invoke-static {}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->getInstance()Lde/telekom/epub/utils/QuicklyOpenedBookFaker;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->deactivate()V

    .line 65
    iget-object v0, p0, Lde/telekom/epub/lcp/care/CareExtension$1$1;->this$1:Lde/telekom/epub/lcp/care/CareExtension$1;

    iget-object v0, v0, Lde/telekom/epub/lcp/care/CareExtension$1;->this$0:Lde/telekom/epub/lcp/care/CareExtension;

    invoke-static {v0}, Lde/telekom/epub/lcp/care/CareExtension;->access$000(Lde/telekom/epub/lcp/care/CareExtension;)Lde/telekom/epub/lcp/care/CareLoginDialog;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/lcp/care/CareLoginDialog;->show()V

    return-void
.end method
