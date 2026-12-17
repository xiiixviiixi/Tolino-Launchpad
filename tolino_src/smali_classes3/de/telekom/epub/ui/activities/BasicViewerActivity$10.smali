.class Lde/telekom/epub/ui/activities/BasicViewerActivity$10;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;->showMarkAsFinishedDialogForReadingSample(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

.field final synthetic val$homeButton:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Z)V
    .locals 0

    .line 2003
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$10;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iput-boolean p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$10;->val$homeButton:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2006
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 2007
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$10;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-boolean p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$10;->val$homeButton:Z

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->finishReader(Z)V

    .line 2008
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$10;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide p1

    invoke-static {p1, p2}, Lde/telekom/epub/business/DataFacade;->getExtractPurchaseUrl(J)Ljava/lang/String;

    move-result-object p1

    .line 2009
    iget-object p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$10;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p2, p1}, Lde/telekom/epub/ui/utils/ActivitySwitcher;->startShop(Landroid/content/Context;Ljava/lang/String;)V

    .line 2010
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$10;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->finish()V

    return-void
.end method
