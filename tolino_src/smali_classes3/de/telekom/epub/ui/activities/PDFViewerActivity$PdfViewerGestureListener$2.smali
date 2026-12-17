.class Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener$2;
.super Ljava/lang/Object;
.source "PDFViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->previousPartOfPageLeftCore(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;)V
    .locals 0

    .line 433
    iput-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener$2;->this$1:Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 436
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener$2;->this$1:Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PageView;->previousPartOfPageLeft(Z)V

    return-void
.end method
