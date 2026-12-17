.class Lde/telekom/epub/ui/activities/BasicContentActivity$14;
.super Ljava/lang/Object;
.source "BasicContentActivity.java"

# interfaces
.implements Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMDRMWorkflowListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicContentActivity;->startReturn()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private shownResult:Z

.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicContentActivity;)V
    .locals 0

    .line 1398
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$14;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 1400
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$14;->shownResult:Z

    return-void
.end method


# virtual methods
.method public onWorkflowDocumentWritten(Ljava/lang/String;)V
    .locals 3

    .line 1404
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$14;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicContentActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onWorkflowDocumentWritten("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onWorkflowDone(Ljava/lang/String;Z)V
    .locals 3

    .line 1409
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$14;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicContentActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onWorkflowDone("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_0

    const-string p2, "DW_LOAN_RETURN"

    .line 1410
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1411
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$14;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->access$900(Lde/telekom/epub/ui/activities/BasicContentActivity;)V

    .line 1412
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$14;->shownResult:Z

    if-nez p1, :cond_0

    const/4 p1, 0x1

    .line 1413
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$14;->shownResult:Z

    .line 1414
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$14;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    const p2, 0x7f0e05c9

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lde/telekom/epub/ui/dialog/TelekomToast;->showToast(Landroid/content/Context;Ljava/lang/String;)Lde/telekom/epub/ui/dialog/TelekomToast;

    .line 1417
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$14;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    const/4 p2, 0x0

    iput p2, p1, Lde/telekom/epub/ui/activities/BasicContentActivity;->currentActionType:I

    return-void
.end method

.method public onWorkflowError(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 1422
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$14;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicContentActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onWorkflowError("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1423
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$14;->shownResult:Z

    if-nez p1, :cond_0

    const/4 p1, 0x1

    .line 1424
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$14;->shownResult:Z

    .line 1425
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$14;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    const p2, 0x7f0e05c8

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lde/telekom/epub/ui/dialog/TelekomToast;->showToast(Landroid/content/Context;Ljava/lang/String;)Lde/telekom/epub/ui/dialog/TelekomToast;

    :cond_0
    return-void
.end method

.method public onWorkflowFollowUpURL(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 1431
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$14;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicContentActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onWorkflowFollowUpURL("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onWorkflowProgress(Ljava/lang/String;Ljava/lang/String;D)V
    .locals 3

    .line 1436
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$14;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicContentActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onWorkflowProgress("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3, p4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
