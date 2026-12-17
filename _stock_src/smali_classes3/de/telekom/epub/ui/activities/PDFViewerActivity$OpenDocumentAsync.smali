.class Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;
.super Landroid/os/AsyncTask;
.source "PDFViewerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/PDFViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OpenDocumentAsync"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field public documentOpen:Z

.field final synthetic this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/PDFViewerActivity;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/4 p1, 0x0

    .line 83
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->documentOpen:Z

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/PDFViewerActivity;Lde/telekom/epub/ui/activities/PDFViewerActivity$1;)V
    .locals 0

    .line 81
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;-><init>(Lde/telekom/epub/ui/activities/PDFViewerActivity;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 81
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 6

    .line 88
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 89
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->registerRmsdkErrorEventListener()V

    .line 90
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-object v0, p1, Lde/telekom/epub/ui/activities/PDFViewerActivity;->filePath:Ljava/lang/String;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/PDFViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->openDocument(Ljava/lang/String;Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result p1

    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->documentOpen:Z

    if-eqz p1, :cond_1

    .line 91
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/Document;->isOpen()Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    .line 95
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$200(Lde/telekom/epub/ui/activities/PDFViewerActivity;)D

    move-result-wide v1

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    add-double/2addr v1, v3

    invoke-interface {v0, v1, v2}, Lde/telekom/epub/dom/interfaces/Document;->navigateToPage(D)Z

    .line 96
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v1}, Lde/telekom/epub/dom/interfaces/Document;->getCurrentPageWidth()D

    move-result-wide v1

    iget-object v3, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v3}, Lde/telekom/epub/dom/interfaces/Document;->getCurrentPageHeight()D

    move-result-wide v3

    cmpl-double v5, v1, v3

    if-lez v5, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$302(Lde/telekom/epub/ui/activities/PDFViewerActivity;Z)Z

    .line 98
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$200(Lde/telekom/epub/ui/activities/PDFViewerActivity;)D

    move-result-wide v1

    invoke-interface {v0, v1, v2}, Lde/telekom/epub/dom/interfaces/Document;->navigateToPage(D)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 100
    :catch_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$302(Lde/telekom/epub/ui/activities/PDFViewerActivity;Z)Z

    :cond_1
    :goto_1
    const/4 p1, 0x0

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 81
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 1

    .line 110
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->documentOpen:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/Document;->isOpen()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 111
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/PageView;->setVisibility(I)V

    .line 112
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->initPageSlider()V

    .line 115
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->onDocumentLoadingComplete()V

    goto :goto_0

    .line 117
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/PDFViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz p1, :cond_1

    .line 118
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/PDFViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const-string v0, "RMSDK"

    invoke-static {p1, v0}, Lde/telekom/epub/persistence/CorruptContentManager;->putPdfUndisplayable(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;)V

    .line 121
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_2

    .line 122
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/PDFViewerActivity;->mRMErrorListener:Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMErrorEventListener;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/PDFViewerActivity;->mRMErrorListener:Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMErrorEventListener;

    invoke-interface {p1}, Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMErrorEventListener;->isForceClosingDocumentDialogAlreadyShown()Z

    move-result p1

    if-nez p1, :cond_2

    .line 123
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    const/high16 v0, 0x300000

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->showDialog(I)V

    .line 127
    :cond_2
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->enableHomeButton()V

    return-void
.end method

.method protected onPreExecute()V
    .locals 2

    .line 135
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->disableHomeButton()V

    .line 136
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PageView;->setVisibility(I)V

    return-void
.end method
