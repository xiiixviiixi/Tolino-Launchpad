.class Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToPage;
.super Landroid/os/AsyncTask;
.source "EpubViewerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/EpubViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "NavigationToPage"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Double;",
        "Ljava/lang/Integer;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field private forceNavigation:Z

.field final synthetic this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V
    .locals 0

    .line 993
    iput-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToPage;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/4 p1, 0x0

    .line 994
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToPage;->forceNavigation:Z

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;Lde/telekom/epub/ui/activities/EpubViewerActivity$1;)V
    .locals 0

    .line 993
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToPage;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 993
    check-cast p1, [Ljava/lang/Double;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToPage;->doInBackground([Ljava/lang/Double;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Double;)Ljava/lang/Void;
    .locals 4

    .line 1003
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 1004
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v0

    if-nez v0, :cond_0

    const-wide/16 v0, 0xc8

    .line 1007
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1009
    invoke-static {v0}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    const/4 v0, 0x0

    .line 1012
    aget-object p1, p1, v0

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    .line 1013
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToPage;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/EpubView;->getPageCount()D

    move-result-wide v2

    cmpg-double p1, v0, v2

    if-gez p1, :cond_1

    .line 1014
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToPage;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object p1

    iget-boolean v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToPage;->forceNavigation:Z

    invoke-virtual {p1, v2, v0, v1}, Lde/telekom/epub/ui/views/EpubView;->navigateToPage(ZD)Z

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 993
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToPage;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 2

    .line 1029
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 1030
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToPage;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToPage;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getCurrentPageLocation()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToPage;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getCurrentPageNumber()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/ui/views/EpubView;->setStartLocationAndPage(Ljava/lang/String;I)V

    .line 1031
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToPage;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->isNavigating:Z

    return-void
.end method

.method protected onPreExecute()V
    .locals 2

    .line 1037
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    .line 1038
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToPage;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->isNavigating:Z

    return-void
.end method

.method protected varargs onProgressUpdate([Ljava/lang/Integer;)V
    .locals 1

    .line 1022
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onProgressUpdate([Ljava/lang/Object;)V

    .line 1023
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToPage;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    const/4 v0, 0x1

    invoke-virtual {p1, v0, v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->showProgressDialog(ZZ)V

    return-void
.end method

.method protected bridge synthetic onProgressUpdate([Ljava/lang/Object;)V
    .locals 0

    .line 993
    check-cast p1, [Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToPage;->onProgressUpdate([Ljava/lang/Integer;)V

    return-void
.end method

.method public setForceNavigation(Z)V
    .locals 0

    .line 997
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToPage;->forceNavigation:Z

    return-void
.end method
