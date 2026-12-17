.class Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;
.super Landroid/os/AsyncTask;
.source "EpubViewerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/EpubViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ChangeFontAsyncTask"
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
.field private final fontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

.field private reOpened:Z

.field private final reopenDocument:Z

.field private screenLocation:Ljava/lang/String;

.field final synthetic this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;Ljava/lang/String;Lde/telekom/epub/ui/utils/DocumentFontSettings;Z)V
    .locals 0

    .line 108
    iput-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/4 p1, 0x0

    .line 103
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->reOpened:Z

    .line 109
    iput-object p3, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->fontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    .line 110
    iput-object p2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->screenLocation:Ljava/lang/String;

    .line 111
    iput-boolean p4, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->reopenDocument:Z

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 100
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 6

    .line 117
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 118
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz p1, :cond_0

    .line 119
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {p1}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->cleanupHighlights()V

    .line 123
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$000(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->stopAllRequests()V

    .line 124
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$000(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->clearCache()V

    .line 126
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->reopenDocument:Z

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_2

    .line 127
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->screenLocation:Ljava/lang/String;

    if-nez p1, :cond_1

    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-eqz p1, :cond_1

    .line 129
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/Document;->getScreenBeginningLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 132
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->screenLocation:Ljava/lang/String;

    .line 135
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->closeDocument()V

    .line 136
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object v2, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->filePath:Ljava/lang/String;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/EpubViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->screenLocation:Ljava/lang/String;

    iget-object v5, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->fontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-static {p1, v2, v3, v4, v5}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$100(Lde/telekom/epub/ui/activities/EpubViewerActivity;Ljava/lang/String;Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;Lde/telekom/epub/ui/utils/DocumentFontSettings;)Z

    move-result p1

    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->reOpened:Z

    if-eqz p1, :cond_3

    .line 137
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    if-eqz p1, :cond_3

    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz p1, :cond_3

    .line 138
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-virtual {p1, v2}, Lde/telekom/epub/ui/controller/ControllerDogears;->existsDogearOnCurrentPage(Lde/telekom/epub/dom/interfaces/Document;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 139
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->updateDogearVisibility(Lde/telekom/epub/business/beans/BeanDogear;ZZ)V

    goto :goto_0

    .line 144
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->fontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontSizeCategory()Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/types/FontSizeCategory;->toPoints()I

    move-result p1

    .line 145
    iget-object v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object v2

    invoke-virtual {v2, p1}, Lde/telekom/epub/ui/views/EpubView;->setFontsize(I)V

    .line 146
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object p1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->fontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {p1, v2}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->setLineHeight(Lde/telekom/epub/ui/utils/DocumentFontSettings;)V

    .line 147
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object p1

    sget-object v2, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->FULL_REFRESH_PARTIAL_WAIT:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    iget v2, v2, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    invoke-virtual {p1, v1, v2}, Lde/telekom/epub/ui/views/EpubView;->requestRedraw(ZI)V

    :cond_3
    :goto_0
    return-object v0
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 100
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 2

    .line 155
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 156
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->changingFontsInProgress:Z

    .line 157
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->fontSettingsDialog:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    if-eqz p1, :cond_0

    .line 158
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->fontSettingsDialog:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->setIgnoreFurtherInputs(Z)V

    .line 160
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$300(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Landroid/widget/ImageView;

    move-result-object p1

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 161
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object p1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/EpubView;->setVisibility(I)V

    .line 164
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->reopenDocument:Z

    if-eqz p1, :cond_2

    .line 165
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->reOpened:Z

    if-eqz p1, :cond_1

    .line 166
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->onDocumentLoadingComplete()V

    .line 167
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->initPageSlider()V

    .line 168
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$400(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V

    .line 170
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {p1}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->getAllHighlights()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 171
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {p1}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->reloadHighlights()V

    .line 174
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->hideProgressDialog()V

    .line 177
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->updateContentDescription()V

    return-void
.end method
