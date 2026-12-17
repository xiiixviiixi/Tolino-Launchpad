.class Lde/telekom/epub/ui/activities/EpubViewerActivity$8;
.super Ljava/lang/Object;
.source "EpubViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/EpubViewerActivity;->initPagingButtons()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V
    .locals 0

    .line 2329
    iput-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$8;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private getMotionEvent(ZZ)Landroid/view/MotionEvent;
    .locals 8

    .line 2356
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 2357
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    const/4 v4, 0x1

    xor-int/2addr p1, v4

    if-eqz p2, :cond_0

    .line 2359
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v4

    .line 2360
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result p2

    div-int/lit8 p2, p2, 0x2

    const/4 v7, 0x0

    int-to-float v5, v4

    int-to-float v6, p2

    move v4, p1

    .line 2362
    invoke-static/range {v0 .. v7}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object p1

    return-object p1
.end method

.method private simulatePagingTouch(Z)V
    .locals 3

    .line 2348
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$8;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/EpubView;->getOnTouchLister()Landroid/view/View$OnTouchListener;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$8;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object v1

    const/4 v2, 0x1

    invoke-direct {p0, v2, p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$8;->getMotionEvent(ZZ)Landroid/view/MotionEvent;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/view/View$OnTouchListener;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    .line 2349
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$8;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/EpubView;->getOnTouchLister()Landroid/view/View$OnTouchListener;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$8;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {p0, v2, p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$8;->getMotionEvent(ZZ)Landroid/view/MotionEvent;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Landroid/view/View$OnTouchListener;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    return-void
.end method


# virtual methods
.method public onNextView()V
    .locals 3

    .line 2333
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$8;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-boolean v0, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->touchEnabled:Z

    .line 2334
    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$8;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->touchEnabled:Z

    .line 2335
    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$8;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-boolean v1, v1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->leftHandModeActivated:Z

    xor-int/2addr v1, v2

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$8;->simulatePagingTouch(Z)V

    .line 2336
    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$8;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iput-boolean v0, v1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->touchEnabled:Z

    return-void
.end method

.method public onPreviousView()V
    .locals 3

    .line 2341
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$8;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-boolean v0, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->touchEnabled:Z

    .line 2342
    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$8;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->touchEnabled:Z

    .line 2343
    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$8;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-boolean v1, v1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->leftHandModeActivated:Z

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$8;->simulatePagingTouch(Z)V

    .line 2344
    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$8;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iput-boolean v0, v1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->touchEnabled:Z

    return-void
.end method
