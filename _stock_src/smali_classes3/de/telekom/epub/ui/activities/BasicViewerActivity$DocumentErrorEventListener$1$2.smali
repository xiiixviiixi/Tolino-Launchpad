.class Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1$2;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1;)V
    .locals 0

    .line 383
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1$2;->this$2:Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 387
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 388
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 389
    iget-object p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1$2;->this$2:Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p2, 0x0

    const/4 v0, 0x0

    .line 390
    invoke-static {p1, p2, v0}, Lde/telekom/epub/business/DataFacade;->deleteDeliverable(Ljava/util/List;ZLde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;

    .line 391
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1$2;->this$2:Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->finish()V

    return-void
.end method
