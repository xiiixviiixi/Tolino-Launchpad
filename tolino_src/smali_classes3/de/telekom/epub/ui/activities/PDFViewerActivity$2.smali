.class Lde/telekom/epub/ui/activities/PDFViewerActivity$2;
.super Ljava/lang/Object;
.source "PDFViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/PDFViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/PDFViewerActivity;)V
    .locals 0

    .line 505
    iput-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$2;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 508
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$2;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PageView;->zoomOut()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 509
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$2;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$1102(Lde/telekom/epub/ui/activities/PDFViewerActivity;Z)Z

    goto :goto_0

    .line 511
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$2;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$1102(Lde/telekom/epub/ui/activities/PDFViewerActivity;Z)Z

    .line 512
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$2;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0, v2}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$1202(Lde/telekom/epub/ui/activities/PDFViewerActivity;Z)Z

    .line 514
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$2;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$1002(Lde/telekom/epub/ui/activities/PDFViewerActivity;Z)Z

    return-void
.end method
