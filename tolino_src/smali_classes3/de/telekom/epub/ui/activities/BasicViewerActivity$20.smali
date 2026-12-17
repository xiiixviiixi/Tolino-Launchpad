.class Lde/telekom/epub/ui/activities/BasicViewerActivity$20;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;->onPause()V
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

    .line 2620
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$20;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 2624
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 2625
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v2, 0x10000000

    .line 2626
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 2627
    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 2628
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$20;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isFinishingSynchonious:Ljava/util/HashSet;

    monitor-enter v0

    .line 2629
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$20;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isFinishingSynchonious:Ljava/util/HashSet;

    const-string v2, "newbookimport"

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 2630
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
