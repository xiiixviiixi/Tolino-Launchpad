.class Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener$2;
.super Ljava/lang/Object;
.source "AddLocalFilesActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;->onCallFinished(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;

.field final synthetic val$result:Ljava/util/List;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;Ljava/util/List;)V
    .locals 0

    .line 472
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener$2;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener$2;->val$result:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 476
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener$2;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->hideProgressDialog()V

    .line 481
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener$2;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;->access$600(Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 482
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener$2;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener$2;->val$result:Ljava/util/List;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$700(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;Ljava/util/List;)V

    goto :goto_0

    .line 484
    :cond_0
    invoke-static {}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$800()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " dupa "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener$2;->val$result:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 485
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener$2;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener$2;->val$result:Ljava/util/List;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$900(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;Ljava/util/List;)V

    :goto_0
    return-void
.end method
