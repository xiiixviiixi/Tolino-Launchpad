.class Lde/telekom/epub/ui/views/PageView$1;
.super Ljava/lang/Object;
.source "PageView.java"

# interfaces
.implements Lde/telekom/epub/ui/views/PageView$PageDrawableFunction;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/views/PageView;->preparePage(ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/views/PageView;

.field final synthetic val$startedByGesture:Z

.field final synthetic val$use_A2_refresh:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/views/PageView;ZZ)V
    .locals 0

    .line 454
    iput-object p1, p0, Lde/telekom/epub/ui/views/PageView$1;->this$0:Lde/telekom/epub/ui/views/PageView;

    iput-boolean p2, p0, Lde/telekom/epub/ui/views/PageView$1;->val$startedByGesture:Z

    iput-boolean p3, p0, Lde/telekom/epub/ui/views/PageView$1;->val$use_A2_refresh:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(Lde/telekom/epub/ui/drawable/PageDrawable;)V
    .locals 1

    .line 459
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/PageView$1;->val$startedByGesture:Z

    if-eqz v0, :cond_0

    .line 460
    invoke-virtual {p1}, Lde/telekom/epub/ui/drawable/PageDrawable;->prepareTiles()V

    .line 461
    iget-object p1, p0, Lde/telekom/epub/ui/views/PageView$1;->this$0:Lde/telekom/epub/ui/views/PageView;

    invoke-static {p1}, Lde/telekom/epub/ui/views/PageView;->access$700(Lde/telekom/epub/ui/views/PageView;)Lde/telekom/epub/ui/listeners/PageRenderingFinished;

    move-result-object p1

    iget-boolean v0, p0, Lde/telekom/epub/ui/views/PageView$1;->val$use_A2_refresh:Z

    invoke-interface {p1, v0}, Lde/telekom/epub/ui/listeners/PageRenderingFinished;->preparation_finished(Z)V

    goto :goto_0

    .line 463
    :cond_0
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/PageView$1;->val$use_A2_refresh:Z

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/drawable/PageDrawable;->startAsyncTaskPrepare(Z)V

    :goto_0
    return-void
.end method
