.class Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener$RecommendationClickAction;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RecommendationClickAction"
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener;)V
    .locals 0

    .line 1118
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener$RecommendationClickAction;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener;Lde/telekom/epub/ui/activities/BasicViewerActivity$1;)V
    .locals 0

    .line 1118
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener$RecommendationClickAction;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener;)V

    return-void
.end method


# virtual methods
.method public executeClickAction()V
    .locals 2

    .line 1122
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener$RecommendationClickAction;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener;->access$5400(Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener;)Lde/telekom/epub/business/beans/BeanRecommendation;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1123
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener$RecommendationClickAction;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener;->access$5400(Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener;)Lde/telekom/epub/business/beans/BeanRecommendation;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanRecommendation;->getRecoUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1124
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1125
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v1

    .line 1126
    invoke-virtual {v1, v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getUrlShopRecommendation(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1127
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener$RecommendationClickAction;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v1, v0}, Lde/telekom/epub/ui/utils/ActivitySwitcher;->startShop(Landroid/content/Context;Ljava/lang/String;)V

    .line 1128
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener$RecommendationClickAction;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->finish()V

    :cond_0
    return-void
.end method
