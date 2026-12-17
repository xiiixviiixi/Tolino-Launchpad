.class public Lde/telekom/epub/utils/RecommandationManager;
.super Ljava/lang/Object;
.source "RecommandationManager.java"


# static fields
.field public static final CONTEXT_HOME:Ljava/lang/String; = "homescreen"

.field public static final CONTEXT_SHOPPING:Ljava/lang/String; = "shopping_mall"

.field private static final DEFAULT_RECO_AMOUNT:I = 0x4

.field public static final TYPE_AUDIOBOOK:Ljava/lang/String; = "audiobook"

.field public static final TYPE_EBOOK:Ljava/lang/String; = "ebook"

.field private static instance:Lde/telekom/epub/utils/RecommandationManager;


# instance fields
.field private recos:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/reader/model/Recommendation;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lde/telekom/epub/utils/RecommandationManager;
    .locals 1

    .line 28
    sget-object v0, Lde/telekom/epub/utils/RecommandationManager;->instance:Lde/telekom/epub/utils/RecommandationManager;

    if-nez v0, :cond_0

    .line 29
    new-instance v0, Lde/telekom/epub/utils/RecommandationManager;

    invoke-direct {v0}, Lde/telekom/epub/utils/RecommandationManager;-><init>()V

    sput-object v0, Lde/telekom/epub/utils/RecommandationManager;->instance:Lde/telekom/epub/utils/RecommandationManager;

    .line 31
    :cond_0
    sget-object v0, Lde/telekom/epub/utils/RecommandationManager;->instance:Lde/telekom/epub/utils/RecommandationManager;

    return-object v0
.end method

.method private loadRecos(Ljava/lang/Integer;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Integer;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/reader/model/Recommendation;",
            ">;"
        }
    .end annotation

    .line 47
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/utils/RecommandationManager;->recos:Ljava/util/List;

    if-eqz p1, :cond_0

    .line 49
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x4

    :goto_0
    invoke-static {p1}, Lde/telekom/epub/business/DataFacade;->getHomeScreenRecos(I)Ljava/util/List;

    move-result-object p1

    .line 50
    invoke-direct {p0, p1}, Lde/telekom/epub/utils/RecommandationManager;->processRecoBeans(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method private processRecoBeans(Ljava/util/List;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanRecommendation;",
            ">;)",
            "Ljava/util/List<",
            "Lde/telekom/epub/reader/model/Recommendation;",
            ">;"
        }
    .end annotation

    .line 55
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/beans/BeanRecommendation;

    .line 56
    iget-object v1, p0, Lde/telekom/epub/utils/RecommandationManager;->recos:Ljava/util/List;

    new-instance v2, Lde/telekom/epub/reader/model/Recommendation;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanRecommendation;->getAuthor()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanRecommendation;->getTitle()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanRecommendation;->getRecoUrl()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanRecommendation;->getCoverUrl()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v3, v4, v5, v0}, Lde/telekom/epub/reader/model/Recommendation;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 58
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/utils/RecommandationManager;->recos:Ljava/util/List;

    return-object p1
.end method


# virtual methods
.method public getRecommendations()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/reader/model/Recommendation;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 43
    invoke-virtual {p0, v0}, Lde/telekom/epub/utils/RecommandationManager;->getRecommendations(Ljava/lang/Integer;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getRecommendations(Ljava/lang/Integer;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Integer;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/reader/model/Recommendation;",
            ">;"
        }
    .end annotation

    .line 35
    iget-object v0, p0, Lde/telekom/epub/utils/RecommandationManager;->recos:Ljava/util/List;

    if-eqz v0, :cond_0

    return-object v0

    .line 38
    :cond_0
    invoke-direct {p0, p1}, Lde/telekom/epub/utils/RecommandationManager;->loadRecos(Ljava/lang/Integer;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
