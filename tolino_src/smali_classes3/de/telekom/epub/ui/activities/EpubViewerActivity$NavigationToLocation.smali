.class Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;
.super Landroid/os/AsyncTask;
.source "EpubViewerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/EpubViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "NavigationToLocation"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/String;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field private screenRefresh:Z

.field final synthetic this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;ZLjava/lang/Runnable;)V
    .locals 1

    .line 943
    iput-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/4 v0, 0x0

    .line 941
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;->screenRefresh:Z

    .line 944
    iput-boolean p2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;->screenRefresh:Z

    .line 945
    iput-object p3, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->navigateToLocationRunnable:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 939
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;->doInBackground([Ljava/lang/String;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/String;)Ljava/lang/Void;
    .locals 3

    .line 951
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 952
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 953
    aget-object v2, p1, v1

    aput-object v2, v0, v1

    const-string v2, "NavigationToLocation.doInBackground(%s)"

    invoke-static {v2, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 954
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$000(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->clearCache()V

    .line 955
    aget-object p1, p1, v1

    invoke-static {p1}, Lde/telekom/epub/dom/LocationFactory;->createLocationFromBookmark(Ljava/lang/String;)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 956
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 957
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object v0

    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;->screenRefresh:Z

    invoke-virtual {v0, p1, v1}, Lde/telekom/epub/ui/views/EpubView;->navigateToLocation(Lde/telekom/epub/dom/interfaces/Location;Z)V

    .line 958
    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/Location;->release()V

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 939
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 3

    .line 967
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 968
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->hideProgressDialog()V

    .line 969
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->makeMenuInvisible()V

    .line 970
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->isNavigating:Z

    .line 971
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$2200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 972
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object p1

    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getCurrentPageLocation()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v2}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getCurrentPageNumber()I

    move-result v2

    invoke-virtual {p1, v1, v2}, Lde/telekom/epub/ui/views/EpubView;->setStartLocationAndPage(Ljava/lang/String;I)V

    .line 973
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$2202(Lde/telekom/epub/ui/activities/EpubViewerActivity;Z)Z

    .line 976
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object p1

    const/4 v0, 0x1

    sget-object v1, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->DEFAULT_UI_MODE:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    iget v1, v1, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    invoke-static {p1, v0, v1}, Lde/telekom/epub/utils/ScreenHelper;->refreshPartial(Landroid/view/View;ZI)V

    .line 977
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->navigateToLocationRunnable:Ljava/lang/Runnable;

    if-eqz p1, :cond_1

    .line 978
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->navigateToLocationRunnable:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 979
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    const/4 v0, 0x0

    iput-object v0, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->navigateToLocationRunnable:Ljava/lang/Runnable;

    :cond_1
    return-void
.end method

.method protected onPreExecute()V
    .locals 3

    .line 986
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "NavigationToLocation.onPreExecute()"

    .line 987
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 988
    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->isNavigating:Z

    .line 989
    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$NavigationToLocation;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v1, v2, v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->showProgressDialog(ZZ)V

    return-void
.end method
