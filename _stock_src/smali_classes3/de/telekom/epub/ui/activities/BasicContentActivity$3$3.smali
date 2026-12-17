.class Lde/telekom/epub/ui/activities/BasicContentActivity$3$3;
.super Ljava/lang/Object;
.source "BasicContentActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicContentActivity$3;->onCallFinished()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$3;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicContentActivity$3;)V
    .locals 0

    .line 315
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$3$3;->this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 318
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$3$3;->this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$3;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicContentActivity$3;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->refreshContentList()V

    .line 319
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$3$3;->this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$3;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicContentActivity$3;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->hideProgressDialog()V

    .line 320
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$3$3;->this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$3;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicContentActivity$3;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->isSelectionMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 321
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$3$3;->this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$3;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicContentActivity$3;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->leaveSelectionMode(Z)V

    :cond_0
    return-void
.end method
