.class Lde/telekom/epub/ui/activities/ReadiumViewerActivity$7;
.super Ljava/lang/Object;
.source "ReadiumViewerActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->handleSuccessfulLicenseRenewing()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 0

    .line 566
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$7;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 569
    iget-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$7;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v0, p2, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$602(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 570
    iget-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$7;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$700(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    move-result-object p2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$7;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$600(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->setBookPath(Ljava/lang/String;)V

    .line 571
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    .line 572
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$7;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    const/4 p2, 0x0

    invoke-static {p1, p2, p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$000(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;[B[B)Z

    return-void
.end method
