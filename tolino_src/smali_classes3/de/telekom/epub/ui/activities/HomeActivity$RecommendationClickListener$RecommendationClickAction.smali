.class Lde/telekom/epub/ui/activities/HomeActivity$RecommendationClickListener$RecommendationClickAction;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/HomeActivity$RecommendationClickListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RecommendationClickAction"
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/HomeActivity$RecommendationClickListener;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/HomeActivity$RecommendationClickListener;)V
    .locals 0

    .line 346
    iput-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$RecommendationClickListener$RecommendationClickAction;->this$1:Lde/telekom/epub/ui/activities/HomeActivity$RecommendationClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/HomeActivity$RecommendationClickListener;Lde/telekom/epub/ui/activities/HomeActivity$1;)V
    .locals 0

    .line 346
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/HomeActivity$RecommendationClickListener$RecommendationClickAction;-><init>(Lde/telekom/epub/ui/activities/HomeActivity$RecommendationClickListener;)V

    return-void
.end method


# virtual methods
.method public executeClickAction()V
    .locals 2

    .line 350
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$RecommendationClickListener$RecommendationClickAction;->this$1:Lde/telekom/epub/ui/activities/HomeActivity$RecommendationClickListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/HomeActivity$RecommendationClickListener;->access$2100(Lde/telekom/epub/ui/activities/HomeActivity$RecommendationClickListener;)Lde/telekom/epub/business/beans/BeanRecommendation;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 351
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$RecommendationClickListener$RecommendationClickAction;->this$1:Lde/telekom/epub/ui/activities/HomeActivity$RecommendationClickListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/HomeActivity$RecommendationClickListener;->access$2100(Lde/telekom/epub/ui/activities/HomeActivity$RecommendationClickListener;)Lde/telekom/epub/business/beans/BeanRecommendation;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanRecommendation;->getRecoUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 352
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    .line 353
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v1

    .line 354
    invoke-virtual {v1, v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getUrlShopRecommendation(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 355
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity$RecommendationClickListener$RecommendationClickAction;->this$1:Lde/telekom/epub/ui/activities/HomeActivity$RecommendationClickListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/HomeActivity$RecommendationClickListener;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/HomeActivity;->access$1000(Lde/telekom/epub/ui/activities/HomeActivity;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 356
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity$RecommendationClickListener$RecommendationClickAction;->this$1:Lde/telekom/epub/ui/activities/HomeActivity$RecommendationClickListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/HomeActivity$RecommendationClickListener;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-static {v1, v0}, Lde/telekom/epub/utils/Utils;->promtLogin(Landroid/app/Activity;Ljava/lang/String;)V

    goto :goto_0

    .line 358
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity$RecommendationClickListener$RecommendationClickAction;->this$1:Lde/telekom/epub/ui/activities/HomeActivity$RecommendationClickListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/HomeActivity$RecommendationClickListener;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-static {v1, v0}, Lde/telekom/epub/ui/utils/ActivitySwitcher;->startShop(Landroid/content/Context;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method
