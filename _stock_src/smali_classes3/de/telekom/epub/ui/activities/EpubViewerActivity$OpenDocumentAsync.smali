.class Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;
.super Landroid/os/AsyncTask;
.source "EpubViewerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/EpubViewerActivity;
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

.field final synthetic this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V
    .locals 0

    .line 1042
    iput-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/4 p1, 0x0

    .line 1044
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;->documentOpen:Z

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;Lde/telekom/epub/ui/activities/EpubViewerActivity$1;)V
    .locals 0

    .line 1042
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1042
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 2

    .line 1049
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 1050
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->registerRmsdkErrorEventListener()V

    .line 1051
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$2302(Lde/telekom/epub/ui/activities/EpubViewerActivity;Z)Z

    .line 1052
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object v0, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->filePath:Ljava/lang/String;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {p1, v0, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$2400(Lde/telekom/epub/ui/activities/EpubViewerActivity;Ljava/lang/String;Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result p1

    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;->documentOpen:Z

    .line 1053
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$2302(Lde/telekom/epub/ui/activities/EpubViewerActivity;Z)Z

    .line 1054
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;->documentOpen:Z

    const-string v0, "RMSDK"

    if-eqz p1, :cond_0

    .line 1056
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object v1, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {p1, v1, v0}, Lde/telekom/epub/utils/UtilsCorruptContent;->setLastOpenedDeliverableAsync(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;)V

    goto :goto_0

    .line 1059
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {p1, v0}, Lde/telekom/epub/persistence/CorruptContentManager;->putEpubUndisplayable(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;)V

    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 1042
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 2

    .line 1067
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;->documentOpen:Z

    if-eqz p1, :cond_0

    .line 1068
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/EpubView;->setVisibility(I)V

    .line 1069
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->initPageSlider()V

    .line 1070
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->onDocumentLoadingComplete()V

    .line 1071
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$400(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V

    goto :goto_0

    .line 1073
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->hideProgressDialog()V

    .line 1075
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$2502(Lde/telekom/epub/ui/activities/EpubViewerActivity;Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;)Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;

    .line 1076
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->enableHomeButton()V

    .line 1078
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$502(Lde/telekom/epub/ui/activities/EpubViewerActivity;J)J

    .line 1080
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->updateContentDescription()V

    return-void
.end method

.method protected onPreExecute()V
    .locals 2

    .line 1086
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->disableHomeButton()V

    .line 1087
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$OpenDocumentAsync;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/EpubView;->setVisibility(I)V

    return-void
.end method
