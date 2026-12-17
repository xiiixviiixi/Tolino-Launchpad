.class Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomMenuButtonListener;
.super Ljava/lang/Object;
.source "PDFViewerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/PDFViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ZoomMenuButtonListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/PDFViewerActivity;)V
    .locals 0

    .line 529
    iput-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomMenuButtonListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/PDFViewerActivity;Lde/telekom/epub/ui/activities/PDFViewerActivity$1;)V
    .locals 0

    .line 529
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomMenuButtonListener;-><init>(Lde/telekom/epub/ui/activities/PDFViewerActivity;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 533
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomMenuButtonListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$600(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Landroid/view/View;

    move-result-object v0

    const-wide/16 v1, 0x14

    if-ne p1, v0, :cond_0

    .line 536
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomMenuButtonListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$1500(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomMenuButtonListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$1400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 537
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomMenuButtonListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$700(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_1

    .line 538
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomMenuButtonListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$1500(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomMenuButtonListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$1600(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 539
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomMenuButtonListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$800(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_2

    .line 540
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomMenuButtonListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$1500(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomMenuButtonListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$1700(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    :goto_0
    return-void
.end method
