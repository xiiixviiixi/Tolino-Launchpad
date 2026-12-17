.class Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener$1;
.super Ljava/lang/Object;
.source "BasicContentActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;->onCallFailed(Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;

.field final synthetic val$fail:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;Ljava/lang/Throwable;)V
    .locals 0

    .line 121
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener$1;->val$fail:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 125
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->hideProgressDialog()V

    .line 126
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->access$000(Lde/telekom/epub/ui/activities/BasicContentActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 127
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener$1;->val$fail:Ljava/lang/Throwable;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method
