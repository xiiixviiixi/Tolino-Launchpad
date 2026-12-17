.class Lde/telekom/epub/ui/activities/BasicViewerActivity$27;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;->initRecommendations()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 0

    .line 3099
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$27;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 3102
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$27;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->recommendationsLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 3103
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$27;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->recommendationsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 3104
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$27;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iput-object v1, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->recommendationsLayout:Landroid/widget/LinearLayout;

    .line 3106
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$27;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v2

    const v3, 0x7f0b010c

    invoke-virtual {v2, v3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    iput-object v2, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->recommendationsLayout:Landroid/widget/LinearLayout;

    .line 3107
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$27;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->rootView:Landroid/view/View;

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$27;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/BasicViewerActivity;->recommendationsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 3109
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$27;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v2, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->recommendationsLayout:Landroid/widget/LinearLayout;

    invoke-static {v0, v2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$7500(Lde/telekom/epub/ui/activities/BasicViewerActivity;Landroid/view/View;)V

    .line 3111
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$27;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const v2, 0x7f08051e

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 3112
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getUrlResellerLogo()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    const-string v3, ""

    .line 3113
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 3114
    new-instance v3, Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$27;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-direct {v3, v4, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Landroid/widget/ImageView;)V

    invoke-static {v3, v2}, Lde/telekom/epub/business/ContentFacade;->getBitmapAsync(Lde/telekom/epub/business/listener/BusinessBaseListener;Ljava/lang/String;)Lde/telekom/epub/business/CommandCallBean;

    .line 3116
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$27;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const v2, 0x7f080517

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 3117
    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$27;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const v3, 0x7f080518

    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    .line 3118
    iget-object v3, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$27;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const v4, 0x7f080519

    invoke-virtual {v3, v4}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    .line 3119
    iget-object v4, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$27;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const v5, 0x7f08051a

    invoke-virtual {v4, v5}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup;

    .line 3121
    iget-object v5, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$27;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v5}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$7600(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;

    move-result-object v5

    const/4 v6, 0x1

    if-eqz v5, :cond_2

    .line 3122
    iget-object v5, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$27;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v5}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$7600(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;

    move-result-object v5

    invoke-virtual {v5, v6}, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->cancel(Z)Z

    .line 3123
    iget-object v5, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$27;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v5, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$7602(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;)Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;

    .line 3125
    :cond_2
    iget-object v5, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$27;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    new-instance v7, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;

    iget-object v8, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$27;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-direct {v7, v8, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/activities/BasicViewerActivity$1;)V

    invoke-static {v5, v7}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$7602(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;)Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;

    .line 3126
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$27;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$7600(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;

    move-result-object v1

    const/4 v5, 0x4

    new-array v5, v5, [Landroid/view/ViewGroup;

    const/4 v7, 0x0

    aput-object v0, v5, v7

    aput-object v2, v5, v6

    const/4 v0, 0x2

    aput-object v3, v5, v0

    const/4 v0, 0x3

    aput-object v4, v5, v0

    invoke-virtual {v1, v5}, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method
