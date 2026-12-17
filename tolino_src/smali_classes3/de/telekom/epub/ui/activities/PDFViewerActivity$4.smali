.class Lde/telekom/epub/ui/activities/PDFViewerActivity$4;
.super Ljava/lang/Object;
.source "PDFViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/PDFViewerActivity;->updateDogearVisibility(Lde/telekom/epub/business/beans/BeanDogear;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

.field final synthetic val$pageNum:D


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/PDFViewerActivity;D)V
    .locals 0

    .line 1185
    iput-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$4;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iput-wide p2, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$4;->val$pageNum:D

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1189
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$4;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object v0

    iget-wide v1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$4;->val$pageNum:D

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/views/PageView;->showDogear(D)V

    return-void
.end method
