.class Lde/telekom/epub/ui/listeners/ViewerGestureListener$1;
.super Ljava/lang/Object;
.source "ViewerGestureListener.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/listeners/ViewerGestureListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/listeners/ViewerGestureListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/listeners/ViewerGestureListener;)V
    .locals 0

    .line 294
    iput-object p1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener$1;->this$0:Lde/telekom/epub/ui/listeners/ViewerGestureListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 298
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener$1;->this$0:Lde/telekom/epub/ui/listeners/ViewerGestureListener;

    invoke-static {v0}, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->access$100(Lde/telekom/epub/ui/listeners/ViewerGestureListener;)I

    move-result v0

    iget-object v1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener$1;->this$0:Lde/telekom/epub/ui/listeners/ViewerGestureListener;

    invoke-static {v1}, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->access$200(Lde/telekom/epub/ui/listeners/ViewerGestureListener;)I

    move-result v1

    sub-int/2addr v0, v1

    .line 299
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v1

    sget v2, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->MIN_GESTURE_DISTANCE_PIXEL:I

    const/4 v3, 0x0

    const/16 v4, 0x64

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-le v1, v2, :cond_0

    iget-object v1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener$1;->this$0:Lde/telekom/epub/ui/listeners/ViewerGestureListener;

    .line 300
    invoke-static {v1}, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->access$100(Lde/telekom/epub/ui/listeners/ViewerGestureListener;)I

    move-result v1

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v2

    sub-int/2addr v2, v4

    if-le v1, v2, :cond_0

    if-lez v0, :cond_0

    .line 302
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener$1;->this$0:Lde/telekom/epub/ui/listeners/ViewerGestureListener;

    new-instance v1, Lde/telekom/epub/ui/listeners/ViewerGestureListener$FastpageturnAsyncTask;

    iget-object v2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener$1;->this$0:Lde/telekom/epub/ui/listeners/ViewerGestureListener;

    invoke-direct {v1, v2, v3}, Lde/telekom/epub/ui/listeners/ViewerGestureListener$FastpageturnAsyncTask;-><init>(Lde/telekom/epub/ui/listeners/ViewerGestureListener;Lde/telekom/epub/ui/listeners/ViewerGestureListener$1;)V

    iput-object v1, v0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->fastpageturnTask:Lde/telekom/epub/ui/listeners/ViewerGestureListener$FastpageturnAsyncTask;

    .line 303
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener$1;->this$0:Lde/telekom/epub/ui/listeners/ViewerGestureListener;

    iget-object v0, v0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->fastpageturnTask:Lde/telekom/epub/ui/listeners/ViewerGestureListener$FastpageturnAsyncTask;

    new-array v1, v6, [Ljava/lang/Boolean;

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    aput-object v2, v1, v5

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/listeners/ViewerGestureListener$FastpageturnAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0

    .line 304
    :cond_0
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v1

    sget v2, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->MIN_GESTURE_DISTANCE_PIXEL:I

    if-le v1, v2, :cond_1

    iget-object v1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener$1;->this$0:Lde/telekom/epub/ui/listeners/ViewerGestureListener;

    .line 305
    invoke-static {v1}, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->access$100(Lde/telekom/epub/ui/listeners/ViewerGestureListener;)I

    move-result v1

    if-ge v1, v4, :cond_1

    if-gez v0, :cond_1

    .line 306
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener$1;->this$0:Lde/telekom/epub/ui/listeners/ViewerGestureListener;

    new-instance v1, Lde/telekom/epub/ui/listeners/ViewerGestureListener$FastpageturnAsyncTask;

    iget-object v2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener$1;->this$0:Lde/telekom/epub/ui/listeners/ViewerGestureListener;

    invoke-direct {v1, v2, v3}, Lde/telekom/epub/ui/listeners/ViewerGestureListener$FastpageturnAsyncTask;-><init>(Lde/telekom/epub/ui/listeners/ViewerGestureListener;Lde/telekom/epub/ui/listeners/ViewerGestureListener$1;)V

    iput-object v1, v0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->fastpageturnTask:Lde/telekom/epub/ui/listeners/ViewerGestureListener$FastpageturnAsyncTask;

    .line 307
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener$1;->this$0:Lde/telekom/epub/ui/listeners/ViewerGestureListener;

    iget-object v0, v0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->fastpageturnTask:Lde/telekom/epub/ui/listeners/ViewerGestureListener$FastpageturnAsyncTask;

    new-array v1, v6, [Ljava/lang/Boolean;

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    aput-object v2, v1, v5

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/listeners/ViewerGestureListener$FastpageturnAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :cond_1
    :goto_0
    return-void
.end method
