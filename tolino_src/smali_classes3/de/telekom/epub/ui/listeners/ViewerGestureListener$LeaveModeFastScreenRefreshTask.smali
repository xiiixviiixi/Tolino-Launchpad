.class Lde/telekom/epub/ui/listeners/ViewerGestureListener$LeaveModeFastScreenRefreshTask;
.super Ljava/lang/Object;
.source "ViewerGestureListener.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/listeners/ViewerGestureListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LeaveModeFastScreenRefreshTask"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/listeners/ViewerGestureListener;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/listeners/ViewerGestureListener;)V
    .locals 0

    .line 452
    iput-object p1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener$LeaveModeFastScreenRefreshTask;->this$0:Lde/telekom/epub/ui/listeners/ViewerGestureListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/listeners/ViewerGestureListener;Lde/telekom/epub/ui/listeners/ViewerGestureListener$1;)V
    .locals 0

    .line 452
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/listeners/ViewerGestureListener$LeaveModeFastScreenRefreshTask;-><init>(Lde/telekom/epub/ui/listeners/ViewerGestureListener;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 456
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener$LeaveModeFastScreenRefreshTask;->this$0:Lde/telekom/epub/ui/listeners/ViewerGestureListener;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->access$502(Lde/telekom/epub/ui/listeners/ViewerGestureListener;Z)Z

    .line 457
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener$LeaveModeFastScreenRefreshTask;->this$0:Lde/telekom/epub/ui/listeners/ViewerGestureListener;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->access$602(Lde/telekom/epub/ui/listeners/ViewerGestureListener;Z)Z

    .line 458
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->disableMandatoryMode()V

    .line 459
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener$LeaveModeFastScreenRefreshTask;->this$0:Lde/telekom/epub/ui/listeners/ViewerGestureListener;

    invoke-static {v0}, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->access$400(Lde/telekom/epub/ui/listeners/ViewerGestureListener;)Lde/telekom/epub/ui/interfaces/ViewerGestureAction;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/ui/interfaces/ViewerGestureAction;->invalidate()V

    .line 460
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener$LeaveModeFastScreenRefreshTask;->this$0:Lde/telekom/epub/ui/listeners/ViewerGestureListener;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->access$702(Lde/telekom/epub/ui/listeners/ViewerGestureListener;Z)Z

    return-void
.end method
