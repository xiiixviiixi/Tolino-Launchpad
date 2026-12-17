.class Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;
.super Landroid/os/AsyncTask;
.source "EpubViewerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/EpubViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PagingAsyncTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Boolean;",
        "Ljava/lang/String;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V
    .locals 0

    .line 1095
    iput-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;Lde/telekom/epub/ui/activities/EpubViewerActivity$1;)V
    .locals 0

    .line 1095
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1095
    check-cast p1, [Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;->doInBackground([Ljava/lang/Boolean;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Boolean;)Ljava/lang/Void;
    .locals 2

    .line 1099
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 1100
    aget-object p1, p1, v0

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 1101
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_2_STEPS_SUSPEND_DEVICE()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_PRELOADING()Z

    move-result v1

    if-eqz v1, :cond_3

    if-eqz p1, :cond_3

    .line 1102
    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->setEpubDialogOpened(Z)V

    .line 1103
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->isInFastmode()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1104
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/EpubView;->setAlreadyPreparedNextPage(Z)V

    .line 1105
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/EpubView;->nextPage()Z

    goto/16 :goto_0

    .line 1106
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/EpubView;->isNextPageNotForPreloading()Z

    move-result p1

    if-nez p1, :cond_2

    .line 1107
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->entryPreloading()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1109
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/utils/ScreenHelper;->enable2Stepssuspend(Landroid/content/Context;)V

    .line 1111
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object p1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/EpubView;->setAlreadyPreparedNextPage(Z)V

    .line 1112
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/EpubView;->preloadNextPage()Z

    goto :goto_0

    .line 1117
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object p1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/EpubView;->setAlreadyPreparedNextPage(Z)V

    .line 1118
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->leavePreloading()Z

    .line 1119
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/utils/ScreenHelper;->disable2Stepssuspend(Landroid/content/Context;)V

    .line 1120
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/EpubView;->nextPage()Z

    goto :goto_0

    .line 1123
    :cond_3
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_2_STEPS_SUSPEND_DEVICE()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_PRELOADING()Z

    move-result v1

    if-eqz v1, :cond_5

    if-nez p1, :cond_5

    .line 1124
    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->setEpubDialogOpened(Z)V

    .line 1125
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object p1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/EpubView;->setAlreadyPreparedNextPage(Z)V

    .line 1130
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->isInFastmode()Z

    move-result p1

    if-nez p1, :cond_4

    .line 1131
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/utils/ScreenHelper;->enable2Stepssuspend(Landroid/content/Context;)V

    .line 1133
    :cond_4
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->leavePreloading()Z

    .line 1134
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/EpubView;->previousPage()Z

    goto :goto_0

    :cond_5
    if-eqz p1, :cond_6

    .line 1136
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/EpubView;->nextPage()Z

    goto :goto_0

    .line 1138
    :cond_6
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/EpubView;->previousPage()Z

    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 1095
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 1

    .line 1146
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 1147
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->hideProgressDialog()V

    .line 1148
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/EpubView;->setPagingInProgress(Z)V

    .line 1149
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$802(Lde/telekom/epub/ui/activities/EpubViewerActivity;Z)Z

    .line 1150
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object p1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/EpubView;->notifyPageChanged(Z)V

    .line 1151
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/EpubView;->refresh()V

    .line 1152
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->updateContentDescription()V

    return-void
.end method

.method protected onPreExecute()V
    .locals 2

    .line 1158
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    .line 1159
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/EpubView;->setDrawingStatus(Z)V

    .line 1160
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/EpubView;->setPagingInProgress(Z)V

    .line 1161
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$802(Lde/telekom/epub/ui/activities/EpubViewerActivity;Z)Z

    return-void
.end method
