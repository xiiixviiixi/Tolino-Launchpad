.class Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RecommendationClickListener"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener$RecommendationClickAction;
    }
.end annotation


# instance fields
.field private final beanRecommendation:Lde/telekom/epub/business/beans/BeanRecommendation;

.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/business/beans/BeanRecommendation;)V
    .locals 0

    .line 1137
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1138
    iput-object p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener;->beanRecommendation:Lde/telekom/epub/business/beans/BeanRecommendation;

    return-void
.end method

.method static synthetic access$5400(Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener;)Lde/telekom/epub/business/beans/BeanRecommendation;
    .locals 0

    .line 1116
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener;->beanRecommendation:Lde/telekom/epub/business/beans/BeanRecommendation;

    return-object p0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1144
    new-instance p1, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener$RecommendationClickAction;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener$RecommendationClickAction;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener;Lde/telekom/epub/ui/activities/BasicViewerActivity$1;)V

    .line 1145
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->alertOptionalUpdateIfAvailable(ZLde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1146
    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener$RecommendationClickAction;->executeClickAction()V

    :cond_0
    return-void
.end method
