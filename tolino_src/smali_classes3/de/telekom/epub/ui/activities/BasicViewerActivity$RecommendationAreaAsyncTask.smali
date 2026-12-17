.class Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;
.super Landroid/os/AsyncTask;
.source "BasicViewerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RecommendationAreaAsyncTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Landroid/view/ViewGroup;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field private recommendationAreas:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/ViewGroup;",
            ">;"
        }
    .end annotation
.end field

.field private shopRecommendations:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanRecommendation;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 0

    .line 978
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/activities/BasicViewerActivity$1;)V
    .locals 0

    .line 978
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    return-void
.end method

.method static synthetic lambda$onPostExecute$2(Landroid/widget/CheckBox;Landroid/view/View;)V
    .locals 0

    .line 1049
    invoke-virtual {p0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 978
    check-cast p1, [Landroid/view/ViewGroup;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->doInBackground([Landroid/view/ViewGroup;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Landroid/view/ViewGroup;)Ljava/lang/Void;
    .locals 2

    .line 986
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 987
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->recommendationAreas:Ljava/util/ArrayList;

    .line 988
    invoke-static {v0, p1}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 989
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$4800(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$4800(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 990
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$4800(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Ljava/util/List;

    move-result-object p1

    goto :goto_1

    .line 989
    :cond_1
    :goto_0
    array-length p1, p1

    .line 990
    invoke-static {p1}, Lde/telekom/epub/business/DataFacade;->getHomeScreenRecos(I)Ljava/util/List;

    move-result-object p1

    :goto_1
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->shopRecommendations:Ljava/util/List;

    const/4 p1, 0x0

    return-object p1
.end method

.method public synthetic lambda$onPostExecute$0$BasicViewerActivity$RecommendationAreaAsyncTask(Landroid/view/View;)V
    .locals 1

    .line 1033
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->finishReader(Z)V

    return-void
.end method

.method public synthetic lambda$onPostExecute$1$BasicViewerActivity$RecommendationAreaAsyncTask(Landroid/widget/CompoundButton;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 1041
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {p1}, Lde/telekom/epub/business/DataFacade;->addDeliverableToCollectionFinishedReadings(Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    goto :goto_0

    .line 1043
    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 1044
    iget-object p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1045
    invoke-static {p1}, Lde/telekom/epub/business/DataFacade;->removeDeliverablesFromCollectionFinishedReadings(Ljava/util/List;)V

    :goto_0
    return-void
.end method

.method public synthetic lambda$onPostExecute$3$BasicViewerActivity$RecommendationAreaAsyncTask(Landroid/view/View;)V
    .locals 1

    .line 1056
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$5300(Lde/telekom/epub/ui/activities/BasicViewerActivity;Z)V

    return-void
.end method

.method public synthetic lambda$onPostExecute$4$BasicViewerActivity$RecommendationAreaAsyncTask(Landroid/view/View;)V
    .locals 2

    .line 1062
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/business/TokenManager;->hasRefreshToken()Z

    move-result p1

    if-nez p1, :cond_0

    .line 1063
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isAResellerBrandedDevice()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 1064
    :goto_0
    new-instance v0, Lde/telekom/epub/ui/activities/BaseActivity$StartShopAction;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-direct {v0, v1, p1}, Lde/telekom/epub/ui/activities/BaseActivity$StartShopAction;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Z)V

    .line 1065
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$5200(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;)V

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 978
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 14

    .line 997
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 998
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->shopRecommendations:Ljava/util/List;

    if-eqz p1, :cond_4

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    .line 999
    sget-object p1, Lde/telekom/epub/business/types/PublishingType;->BOOK:Lde/telekom/epub/business/types/PublishingType;

    .line 1000
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$4900(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/provider/CoverImageProvider;

    move-result-object v0

    if-nez v0, :cond_0

    .line 1001
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    new-instance v1, Lde/telekom/epub/provider/CoverImageProvider;

    invoke-direct {v1}, Lde/telekom/epub/provider/CoverImageProvider;-><init>()V

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$4902(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/provider/CoverImageProvider;)Lde/telekom/epub/provider/CoverImageProvider;

    :cond_0
    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 1003
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->shopRecommendations:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v10, v0, :cond_4

    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->recommendationAreas:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v10, v0, :cond_4

    .line 1004
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->shopRecommendations:Ljava/util/List;

    invoke-interface {v0, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Lde/telekom/epub/business/beans/BeanRecommendation;

    if-eqz v11, :cond_3

    .line 1006
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->recommendationAreas:Ljava/util/ArrayList;

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Landroid/view/ViewGroup;

    const v0, 0x7f08051c

    .line 1008
    invoke-virtual {v12, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Lde/telekom/epub/ui/views/GridCoverImageView;

    .line 1009
    invoke-virtual {v11}, Lde/telekom/epub/business/beans/BeanRecommendation;->getCoverUrl()Ljava/lang/String;

    move-result-object v2

    .line 1010
    invoke-virtual {v11}, Lde/telekom/epub/business/beans/BeanRecommendation;->getTitle()Ljava/lang/String;

    move-result-object v5

    .line 1011
    invoke-virtual {v11}, Lde/telekom/epub/business/beans/BeanRecommendation;->getAuthor()Ljava/lang/String;

    move-result-object v6

    .line 1012
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$4900(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/provider/CoverImageProvider;

    move-result-object v1

    const/4 v4, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, v13

    move-object v3, p1

    invoke-virtual/range {v0 .. v8}, Lde/telekom/epub/ui/views/GridCoverImageView;->initialize(Lde/telekom/epub/provider/CoverImageProvider;Ljava/lang/String;Lde/telekom/epub/business/types/PublishingType;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const v0, 0x7f08051d

    .line 1015
    invoke-virtual {v12, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 1016
    sget-object v1, Lde/telekom/epub/ui/activities/HomeActivity;->bariolTypeFace:Landroid/graphics/Typeface;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 1018
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0x19

    invoke-static {v1, v3}, Lde/telekom/epub/utils/Utils;->genEllipsis(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    .line 1019
    iget-object v3, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v4, v3, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {v3, v4}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$5000(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result v4

    if-eqz v4, :cond_1

    const v4, 0x7f0e0424

    goto :goto_1

    :cond_1
    const v4, 0x7f0e041e

    :goto_1
    invoke-virtual {v3, v4}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "%s"

    .line 1020
    invoke-virtual {v3, v4, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    .line 1019
    invoke-static {v3}, Lde/telekom/epub/utils/Utils;->renderHtmlText(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v3

    .line 1022
    iget-object v5, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const v6, 0x7f080523

    invoke-virtual {v5, v6}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1024
    iget-object v3, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const v5, 0x7f0e0116

    invoke-virtual {v3, v5}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 1025
    iget-object v5, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const v6, 0x7f0e0422

    invoke-virtual {v5, v6}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 1026
    invoke-virtual {v5, v4, v1}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1027
    invoke-virtual {v1, v4, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 1025
    invoke-static {v1}, Lde/telekom/epub/utils/Utils;->renderHtmlText(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    .line 1029
    iget-object v3, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const v4, 0x7f080524

    invoke-virtual {v3, v4}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1030
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const v3, 0x7f080498

    invoke-virtual {v1, v3}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lde/telekom/epub/ui/views/GridCoverImageView;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    .line 1031
    invoke-static {v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$4900(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/provider/CoverImageProvider;

    move-result-object v4

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v5, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x0

    invoke-virtual/range {v3 .. v8}, Lde/telekom/epub/ui/views/GridCoverImageView;->initialize(Lde/telekom/epub/provider/CoverImageProvider;Lde/telekom/epub/business/beans/BeanDeliverable;ZZZ)V

    .line 1033
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const v3, 0x7f080522

    invoke-virtual {v1, v3}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v3, Lde/telekom/epub/ui/activities/-$$Lambda$BasicViewerActivity$RecommendationAreaAsyncTask$dvHJ_yj9Z-Ea_HjNCvkNqpXpBGE;

    invoke-direct {v3, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$BasicViewerActivity$RecommendationAreaAsyncTask$dvHJ_yj9Z-Ea_HjNCvkNqpXpBGE;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1035
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const v3, 0x7f080428

    invoke-virtual {v1, v3}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 1036
    sget-object v3, Lde/telekom/epub/ui/activities/HomeActivity;->bariolTypeFace:Landroid/graphics/Typeface;

    invoke-virtual {v1, v3, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 1037
    iget-object v3, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const v4, 0x7f080427

    invoke-virtual {v3, v4}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/CheckBox;

    .line 1038
    iget-object v4, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v4, v4, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v4}, Lde/telekom/epub/business/beans/BeanDeliverable;->isFinishedReading()Z

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 1039
    new-instance v4, Lde/telekom/epub/ui/activities/-$$Lambda$BasicViewerActivity$RecommendationAreaAsyncTask$F_-TYlIJ0bmHcg5d1UEWD4xGEmw;

    invoke-direct {v4, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$BasicViewerActivity$RecommendationAreaAsyncTask$F_-TYlIJ0bmHcg5d1UEWD4xGEmw;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;)V

    invoke-virtual {v3, v4}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 1048
    new-instance v4, Lde/telekom/epub/ui/activities/-$$Lambda$BasicViewerActivity$RecommendationAreaAsyncTask$tyWodNYAuIJ7tX-X2zyZyktIh4Y;

    invoke-direct {v4, v3}, Lde/telekom/epub/ui/activities/-$$Lambda$BasicViewerActivity$RecommendationAreaAsyncTask$tyWodNYAuIJ7tX-X2zyZyktIh4Y;-><init>(Landroid/widget/CheckBox;)V

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1052
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const v3, 0x7f080525

    invoke-virtual {v1, v3}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 1053
    sget-object v3, Lde/telekom/epub/ui/activities/HomeActivity;->bariolTypeFace:Landroid/graphics/Typeface;

    invoke-virtual {v1, v3, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 1055
    iget-object v3, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v4, v3, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {v3, v4}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$5000(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v4, v3, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {v3, v4}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$5100(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v3, 0x0

    goto :goto_2

    :cond_2
    const/16 v3, 0x8

    :goto_2
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1056
    new-instance v3, Lde/telekom/epub/ui/activities/-$$Lambda$BasicViewerActivity$RecommendationAreaAsyncTask$6ong36tf8WKqEfvhKZRF-PWvLgY;

    invoke-direct {v3, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$BasicViewerActivity$RecommendationAreaAsyncTask$6ong36tf8WKqEfvhKZRF-PWvLgY;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1058
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const v3, 0x7f080521

    invoke-virtual {v1, v3}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 1059
    sget-object v3, Lde/telekom/epub/ui/activities/HomeActivity;->bariolTypeFace:Landroid/graphics/Typeface;

    invoke-virtual {v1, v3, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 1060
    new-instance v3, Lde/telekom/epub/ui/activities/-$$Lambda$BasicViewerActivity$RecommendationAreaAsyncTask$BDiGiYc4aJuMJXokRIoO6_hOzbk;

    invoke-direct {v3, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$BasicViewerActivity$RecommendationAreaAsyncTask$BDiGiYc4aJuMJXokRIoO6_hOzbk;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f080520

    .line 1067
    invoke-virtual {v12, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const v3, 0x7f08051f

    .line 1068
    invoke-virtual {v12, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 1069
    sget-object v4, Lde/telekom/epub/ui/activities/HomeActivity;->bariolTypeFace:Landroid/graphics/Typeface;

    invoke-virtual {v1, v4, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 1070
    sget-object v4, Lde/telekom/epub/ui/activities/HomeActivity;->bariolTypeFace:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 1071
    invoke-static {v1, v3}, Lde/telekom/epub/utils/Utils;->refreshMaxCommonWidth(Landroid/view/View;Landroid/view/View;)V

    const v1, 0x7f08051b

    .line 1074
    invoke-virtual {v12, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 1076
    invoke-virtual {v11}, Lde/telekom/epub/business/beans/BeanRecommendation;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 1077
    invoke-virtual {v11}, Lde/telekom/epub/business/beans/BeanRecommendation;->getAuthor()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 1078
    new-instance v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-direct {v0, v1, v11}, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/business/beans/BeanRecommendation;)V

    .line 1080
    invoke-virtual {v13, v0}, Lde/telekom/epub/ui/views/GridCoverImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1081
    invoke-virtual {v12, v0}, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_3
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_0

    :cond_4
    return-void
.end method
