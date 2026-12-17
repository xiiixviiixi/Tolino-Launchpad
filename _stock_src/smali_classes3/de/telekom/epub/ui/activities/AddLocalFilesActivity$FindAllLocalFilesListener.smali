.class Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;
.super Ljava/lang/Object;
.source "AddLocalFilesActivity.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessBaseListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/AddLocalFilesActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FindAllLocalFilesListener"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lde/telekom/epub/business/listener/BusinessBaseListener<",
        "Ljava/util/List<",
        "Ljava/lang/String;",
        ">;>;"
    }
.end annotation


# instance fields
.field private offerDeletionOption:Z

.field final synthetic this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;Z)V
    .locals 0

    .line 443
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 440
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;->offerDeletionOption:Z

    .line 444
    iput-boolean p2, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;->offerDeletionOption:Z

    return-void
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;)Z
    .locals 0

    .line 438
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;->offerDeletionOption:Z

    return p0
.end method


# virtual methods
.method public onCallCanceled()V
    .locals 1

    .line 450
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->hideProgressDialog()V

    .line 451
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$200(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)V

    return-void
.end method

.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 457
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 458
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener$1;-><init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public bridge synthetic onCallFinished(Ljava/lang/Object;)V
    .locals 0

    .line 438
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;->onCallFinished(Ljava/util/List;)V

    return-void
.end method

.method public onCallFinished(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 472
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener$2;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener$2;-><init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;Ljava/util/List;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
