.class Lde/telekom/epub/ui/activities/NativeReaderActivity$10;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity;->scheduleLongPress(FF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

.field final synthetic val$x:F

.field final synthetic val$y:F


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;FF)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1039
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iput p2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10;->val$x:F

    iput p3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10;->val$y:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1041
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->longPressRunnable:Ljava/lang/Runnable;
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$3602(Lde/telekom/epub/ui/activities/NativeReaderActivity;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    .line 1042
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1300(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Z

    move-result v0

    if-nez v0, :cond_60

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget-boolean v0, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->touchEnabled:Z

    if-eqz v0, :cond_60

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget-boolean v0, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity;->isMenuVisible:Z

    if-nez v0, :cond_60

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->opened:Z
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1900(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Z

    move-result v0

    if-eqz v0, :cond_60

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2500(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeReaderView;

    move-result-object v0

    if-nez v0, :cond_2b

    goto :goto_60

    .line 1043
    :cond_2b
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    const/4 v1, 0x1

    # setter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->longPressFired:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$3702(Lde/telekom/epub/ui/activities/NativeReaderActivity;Z)Z

    .line 1044
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2500(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeReaderView;

    move-result-object v0

    iget v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10;->val$x:F

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderView;->viewToPageX(F)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 1045
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageView:Lde/telekom/epub/ui/activities/NativeReaderView;
    invoke-static {v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2500(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeReaderView;

    move-result-object v1

    iget v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10;->val$y:F

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/activities/NativeReaderView;->viewToPageY(F)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 1046
    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->worker:Ljava/util/concurrent/ExecutorService;
    invoke-static {v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$4100(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Ljava/util/concurrent/ExecutorService;

    move-result-object v2

    new-instance v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1;

    invoke-direct {v3, p0, v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity$10;II)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1064
    return-void

    .line 1042
    :cond_60
    :goto_60
    return-void
.end method
