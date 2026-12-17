.class Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$1;
.super Ljava/lang/Object;
.source "EpubViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;)V
    .locals 0

    .line 454
    iput-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$1;->this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 458
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$1;->this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->access$1500(Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$1;->this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->access$1600(Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;)I

    move-result v0

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 461
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$1;->this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->access$1500(Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;)I

    move-result v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$1;->this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->access$1600(Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;)I

    move-result v1

    sub-int/2addr v0, v1

    .line 462
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v1

    sget v2, Lde/telekom/epub/ui/activities/BasicViewerActivity;->MIN_GESTURE_DISTANCE_PIXEL:I

    const/4 v3, 0x0

    const/16 v4, 0x64

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-le v1, v2, :cond_1

    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$1;->this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;

    .line 463
    invoke-static {v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->access$1500(Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;)I

    move-result v1

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v2

    sub-int/2addr v2, v4

    if-le v1, v2, :cond_1

    if-lez v0, :cond_1

    .line 465
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$1;->this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;

    new-instance v1, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$1;->this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;

    invoke-direct {v1, v2, v3}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;Lde/telekom/epub/ui/activities/EpubViewerActivity$1;)V

    iput-object v1, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->fastpageturnTask:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;

    .line 466
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$1;->this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->fastpageturnTask:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;

    new-array v1, v6, [Ljava/lang/Boolean;

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    aput-object v2, v1, v5

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0

    .line 467
    :cond_1
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v1

    sget v2, Lde/telekom/epub/ui/activities/BasicViewerActivity;->MIN_GESTURE_DISTANCE_PIXEL:I

    if-le v1, v2, :cond_2

    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$1;->this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;

    .line 468
    invoke-static {v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->access$1500(Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;)I

    move-result v1

    if-ge v1, v4, :cond_2

    if-gez v0, :cond_2

    .line 469
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$1;->this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;

    new-instance v1, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$1;->this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;

    invoke-direct {v1, v2, v3}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;Lde/telekom/epub/ui/activities/EpubViewerActivity$1;)V

    iput-object v1, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->fastpageturnTask:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;

    .line 470
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$1;->this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->fastpageturnTask:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;

    new-array v1, v6, [Ljava/lang/Boolean;

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    aput-object v2, v1, v5

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :cond_2
    :goto_0
    return-void
.end method
