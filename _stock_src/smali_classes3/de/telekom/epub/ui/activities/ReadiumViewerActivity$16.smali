.class Lde/telekom/epub/ui/activities/ReadiumViewerActivity$16;
.super Ljava/lang/Object;
.source "ReadiumViewerActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->handleLcpLicenseExpiredError()V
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

    .line 922
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$16;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 925
    iget-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$16;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v0, p2, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {p2, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$800(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 926
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    .line 927
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$16;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->finish()V

    return-void
.end method
