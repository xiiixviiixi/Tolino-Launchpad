.class Lde/telekom/epub/ui/activities/HomeActivity$RecommendationAreaAsyncTask;
.super Landroid/os/AsyncTask;
.source "HomeActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/HomeActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RecommendationAreaAsyncTask"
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
.field final synthetic this$0:Lde/telekom/epub/ui/activities/HomeActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/HomeActivity;)V
    .locals 0

    .line 320
    iput-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/HomeActivity;Lde/telekom/epub/ui/activities/HomeActivity$1;)V
    .locals 0

    .line 320
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/HomeActivity$RecommendationAreaAsyncTask;-><init>(Lde/telekom/epub/ui/activities/HomeActivity;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 320
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/HomeActivity$RecommendationAreaAsyncTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 2

    .line 324
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 325
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/HomeActivity;->access$1802(Lde/telekom/epub/ui/activities/HomeActivity;I)I

    .line 326
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/HomeActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f090024

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->getHomeScreenRecos(I)Ljava/util/List;

    move-result-object v0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/HomeActivity;->access$1902(Lde/telekom/epub/ui/activities/HomeActivity;Ljava/util/List;)Ljava/util/List;

    .line 327
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isRecommendationsShuffleEnabled()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 328
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/HomeActivity;->access$1900(Lde/telekom/epub/ui/activities/HomeActivity;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Collections;->shuffle(Ljava/util/List;)V

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 320
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/HomeActivity$RecommendationAreaAsyncTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 0

    .line 336
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 337
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/HomeActivity;->access$1900(Lde/telekom/epub/ui/activities/HomeActivity;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/HomeActivity;->access$1900(Lde/telekom/epub/ui/activities/HomeActivity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    .line 338
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/HomeActivity;->access$2000(Lde/telekom/epub/ui/activities/HomeActivity;)V

    :cond_0
    return-void
.end method
