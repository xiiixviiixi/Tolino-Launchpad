.class Lde/telekom/epub/ui/activities/ReaderChrome$16;
.super Ljava/lang/Object;
.source "ReaderChrome.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ReaderChrome;->onSelectionStarted(Landroid/app/Activity;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$fx:I

.field final synthetic val$fy:I

.field final synthetic val$h:Landroid/os/Handler;

.field final synthetic val$tries:[I


# direct methods
.method constructor <init>(Landroid/app/Activity;[ILandroid/os/Handler;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReaderChrome$16;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/ReaderChrome$16;->val$tries:[I

    iput-object p3, p0, Lde/telekom/epub/ui/activities/ReaderChrome$16;->val$h:Landroid/os/Handler;

    iput p4, p0, Lde/telekom/epub/ui/activities/ReaderChrome$16;->val$fx:I

    iput p5, p0, Lde/telekom/epub/ui/activities/ReaderChrome$16;->val$fy:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReaderChrome$16;->val$a:Landroid/app/Activity;

    const-string v1, "epub_viewer_activity_context_menu"

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->access$1500(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    const-string v1, "TOLINO_SEL"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "sched menu="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-nez v0, :cond_0

    const-string v3, "null"

    goto :goto_0

    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "x"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_2

    :cond_1
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-nez v1, :cond_2

    return-void

    :cond_2
    move-object v1, v0

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_4

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    if-gtz v1, :cond_3

    goto :goto_1

    :cond_3
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReaderChrome$16;->val$a:Landroid/app/Activity;

    iget v2, p0, Lde/telekom/epub/ui/activities/ReaderChrome$16;->val$fx:I

    iget v3, p0, Lde/telekom/epub/ui/activities/ReaderChrome$16;->val$fy:I

    invoke-static {v1, v0, v2, v3}, Lde/telekom/epub/ui/activities/ReaderChrome;->access$1600(Landroid/app/Activity;Landroid/view/View;II)V

    goto :goto_3

    :cond_4
    :goto_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReaderChrome$16;->val$tries:[I

    aget v1, v0, v3

    add-int/lit8 v2, v1, 0x1

    aput v2, v0, v3

    const/16 v0, 0xa

    if-ge v1, v0, :cond_5

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReaderChrome$16;->val$h:Landroid/os/Handler;

    const-wide/16 v1, 0x3c

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_5
    return-void

    :cond_6
    :goto_2
    return-void

    :catchall_0
    move-exception v0

    :goto_3
    return-void
.end method
