.class Lde/telekom/epub/ui/activities/BasicViewerActivity$12;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;->handleUpdateOfSleepscreen()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 0

    .line 2318
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$12;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 2321
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$12;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v0

    const-string v1, "lcpl"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2322
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$12;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$6500(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    return-void

    .line 2326
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$12;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->updateDeliverableMetadata()V

    .line 2327
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$12;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/utils/SleepscreenUtil;->onSleepScreenChanged(Landroid/content/Context;)V

    return-void
.end method
