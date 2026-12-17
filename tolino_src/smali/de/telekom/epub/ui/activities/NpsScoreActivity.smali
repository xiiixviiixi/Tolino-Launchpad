.class public final Lde/telekom/epub/ui/activities/NpsScoreActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "NpsScoreActivity.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;,
        Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsQuestion;,
        Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;,
        Lde/telekom/epub/ui/activities/NpsScoreActivity$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nNpsScoreActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 NpsScoreActivity.kt\nde/telekom/epub/ui/activities/NpsScoreActivity\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,384:1\n1849#2,2:385\n1849#2,2:387\n1849#2,2:389\n*S KotlinDebug\n*F\n+ 1 NpsScoreActivity.kt\nde/telekom/epub/ui/activities/NpsScoreActivity\n*L\n116#1:385,2\n171#1:387,2\n202#1:389,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000^\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\r\u0018\u0000 /2\u00020\u0001:\u0004/012B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u0013H\u0002J\u000e\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\u00160\u0015H\u0002J\u0008\u0010\u0017\u001a\u00020\u0011H\u0002J\u0008\u0010\u0018\u001a\u00020\u0011H\u0002J\u0008\u0010\u0019\u001a\u00020\u0011H\u0002J\u0008\u0010\u001a\u001a\u00020\u0011H\u0002J\u0008\u0010\u001b\u001a\u00020\u0011H\u0002J\u0008\u0010\u001c\u001a\u00020\u0011H\u0002J\u0008\u0010\u001d\u001a\u00020\u001eH\u0002J\u0008\u0010\u001f\u001a\u00020\u0011H\u0002J\u0008\u0010 \u001a\u00020\u0011H\u0016J\u0012\u0010!\u001a\u00020\u00112\u0008\u0010\"\u001a\u0004\u0018\u00010#H\u0014J\u0008\u0010$\u001a\u00020\u0011H\u0014J\u0010\u0010%\u001a\u00020&2\u0006\u0010\'\u001a\u00020\u0006H\u0002J\u0008\u0010(\u001a\u00020\u0011H\u0002J\u0008\u0010)\u001a\u00020\u0011H\u0002J\u0008\u0010*\u001a\u00020\u0011H\u0002J\u0010\u0010+\u001a\u00020\u00112\u0006\u0010,\u001a\u00020\u0006H\u0002J\u0008\u0010-\u001a\u00020\u0011H\u0002J\u0008\u0010.\u001a\u00020\u0011H\u0002R\u0010\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0007\u001a\u0004\u0018\u00010\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001e\u0010\t\u001a\u0012\u0012\u0004\u0012\u00020\u000b0\nj\u0008\u0012\u0004\u0012\u00020\u000b`\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u00063"
    }
    d2 = {
        "Lde/telekom/epub/ui/activities/NpsScoreActivity;",
        "Landroidx/appcompat/app/AppCompatActivity;",
        "()V",
        "compositeDisposable",
        "Lio/reactivex/rxjava3/disposables/CompositeDisposable;",
        "currPage",
        "",
        "npsDialog",
        "Landroid/app/Dialog;",
        "npsViews",
        "Ljava/util/ArrayList;",
        "Lde/telekom/epub/ui/activities/menu/NpsBaseView;",
        "Lkotlin/collections/ArrayList;",
        "numAnswers",
        "totPages",
        "totQuestions",
        "addDisposable",
        "",
        "disposable",
        "Lio/reactivex/rxjava3/disposables/Disposable;",
        "buildMetricsData",
        "",
        "Lde/telekom/epub/tracking/MetricData;",
        "dismissNpsDialog",
        "disposeAll",
        "fillNpsContent",
        "fillNpsTitles",
        "initPagination",
        "initViews",
        "isRatingValid",
        "",
        "neverAskAgainPref",
        "onBackPressed",
        "onCreate",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onDestroy",
        "questionCaption",
        "",
        "num",
        "showClosingDialog",
        "showInfoDialog",
        "showLaterPref",
        "showPage",
        "pageNum",
        "showWarningDialog",
        "storeNpsAction",
        "Companion",
        "NpsQuestion",
        "NpsScore",
        "NpsTouchPoint",
        "ePub_V200_eInk_api19Release"
    }
    k = 0x1
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# static fields
.field private static final CLOSE_BOOK_TP:Ljava/lang/String; = "nps.numerical_rating.book_closed"

.field public static final Companion:Lde/telekom/epub/ui/activities/NpsScoreActivity$Companion;

.field private static final FAMILY_4_WEEKS_CREATION_TP:Ljava/lang/String; = "nps.numerical_rating.4_weeks_family_sharing_creation"

.field public static final INVALID_TIMESTAMP:J = -0x1L

.field private static final NPS_QUESTION:Ljava/lang/String; = "%s %d"

.field private static final NPS_QUESTION_PAGINATION:Ljava/lang/String; = "%s %d / %d"

.field public static final STATE_DO_NOT_SHOW:I = 0x0

.field public static final STATE_FIRST_TIME_SHOW:I = 0x1

.field public static final STATE_LATER_SHOW:I = 0x2

.field private static final TRIGGER_NPS_MINUTES:J = 0x2760L

.field private static currNpsTpData:Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;


# instance fields
.field private compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

.field private currPage:I

.field private npsDialog:Landroid/app/Dialog;

.field private final npsViews:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/activities/menu/NpsBaseView;",
            ">;"
        }
    .end annotation
.end field

.field private numAnswers:I

.field private totPages:I

.field private totQuestions:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lde/telekom/epub/ui/activities/NpsScoreActivity$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lde/telekom/epub/ui/activities/NpsScoreActivity$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->Companion:Lde/telekom/epub/ui/activities/NpsScoreActivity$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 41
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const/4 v0, -0x1

    .line 44
    iput v0, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->currPage:I

    const/4 v0, 0x1

    .line 45
    iput v0, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->totPages:I

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->npsViews:Ljava/util/ArrayList;

    return-void
.end method

.method public static final synthetic access$getCurrNpsTpData$cp()Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;
    .locals 1

    .line 41
    sget-object v0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->currNpsTpData:Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;

    return-object v0
.end method

.method public static final synthetic access$getNumAnswers$p(Lde/telekom/epub/ui/activities/NpsScoreActivity;)I
    .locals 0

    .line 41
    iget p0, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->numAnswers:I

    return p0
.end method

.method public static final synthetic access$setCurrNpsTpData$cp(Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;)V
    .locals 0

    .line 41
    sput-object p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->currNpsTpData:Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;

    return-void
.end method

.method public static final synthetic access$setNumAnswers$p(Lde/telekom/epub/ui/activities/NpsScoreActivity;I)V
    .locals 0

    .line 41
    iput p1, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->numAnswers:I

    return-void
.end method

.method private final addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V
    .locals 1

    .line 372
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 373
    :cond_0
    new-instance v0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    .line 375
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v0, p1}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    :goto_0
    return-void
.end method

.method private final buildMetricsData()Ljava/util/List;
    .locals 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/tracking/MetricData;",
            ">;"
        }
    .end annotation

    .line 197
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    .line 198
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationVersionName()Ljava/lang/String;

    move-result-object v8

    .line 199
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const/16 v3, 0x3e8

    int-to-long v3, v3

    div-long v9, v1, v3

    .line 200
    invoke-static {}, Lde/telekom/epub/application/Globals;->getOsVersion()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AOSP "

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->stringPlus(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    .line 201
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v1, "randomUUID().toString()"

    invoke-static {v12, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 202
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->npsViews:Ljava/util/ArrayList;

    check-cast v1, Ljava/lang/Iterable;

    .line 389
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_0
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/activities/menu/NpsBaseView;

    .line 203
    new-instance v2, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/menu/NpsBaseView;->getQuestionKey()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/menu/NpsBaseView;->getNpsRatingVal()I

    move-result v1

    const-string v4, "0.0.1"

    invoke-direct {v2, v3, v1, v4, v12}, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 204
    new-instance v14, Lde/telekom/epub/tracking/MetricData;

    const-string v1, "appVersion"

    invoke-static {v8, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v1, Lde/telekom/epub/ui/activities/NpsScoreActivity;->currNpsTpData:Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;->getTouchPointName()Ljava/lang/String;

    move-result-object v6

    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v1, v2}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    const-string v1, "Gson().toJson(npsScore)"

    invoke-static {v7, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v1, v14

    move-object v2, v8

    move-object v3, v11

    move-wide v4, v9

    invoke-direct/range {v1 .. v7}, Lde/telekom/epub/tracking/MetricData;-><init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;)V

    .line 205
    sget-object v1, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {v14}, Lde/telekom/epub/tracking/MetricData;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    const-string/jumbo v3, "track -> Build track data: %s"

    invoke-virtual {v1, v3, v2}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 206
    invoke-interface {v0, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private final dismissNpsDialog()V
    .locals 1

    .line 222
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->npsDialog:Landroid/app/Dialog;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :goto_0
    const/4 v0, 0x0

    .line 223
    iput-object v0, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->npsDialog:Landroid/app/Dialog;

    return-void
.end method

.method private final disposeAll()V
    .locals 1

    .line 379
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->dismissNpsDialog()V

    .line 380
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->dispose()V

    :goto_0
    return-void
.end method

.method private final fillNpsContent()V
    .locals 7

    .line 109
    sget-object v0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->currNpsTpData:Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;->getSummary()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_1
    const/4 v2, 0x0

    if-eqz v0, :cond_3

    .line 110
    sget v0, Lde/telekom/epub/R$id;->npsSummary:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    goto :goto_3

    .line 112
    :cond_3
    sget v0, Lde/telekom/epub/R$id;->npsSummary:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    sget-object v3, Lde/telekom/epub/ui/activities/NpsScoreActivity;->currNpsTpData:Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;

    if-nez v3, :cond_4

    move-object v3, v2

    goto :goto_2

    :cond_4
    invoke-virtual {v3}, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;->getSummary()Ljava/lang/String;

    move-result-object v3

    :goto_2
    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 114
    :goto_3
    sget-object v0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->currNpsTpData:Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;

    if-nez v0, :cond_5

    move-object v0, v2

    goto :goto_4

    :cond_5
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;->getQuestions()Ljava/util/List;

    move-result-object v0

    :goto_4
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->totQuestions:I

    .line 116
    sget-object v0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->currNpsTpData:Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;

    if-nez v0, :cond_6

    goto/16 :goto_6

    :cond_6
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;->getQuestions()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_7

    goto/16 :goto_6

    :cond_7
    check-cast v0, Ljava/lang/Iterable;

    .line 385
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsQuestion;

    .line 117
    sget-object v4, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "npsItem = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v6, Lde/telekom/epub/ui/activities/NpsScoreActivity;->currNpsTpData:Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v6, 0x3f

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-array v6, v1, [Ljava/lang/Object;

    invoke-virtual {v4, v5, v6}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 119
    invoke-virtual {v3}, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsQuestion;->getType()Ljava/lang/String;

    move-result-object v4

    const-string v5, "6tolino"

    const/4 v6, 0x2

    invoke-static {v4, v5, v1, v6, v2}, Lkotlin/text/StringsKt;->equals$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 120
    new-instance v4, Lde/telekom/epub/ui/activities/menu/NpsTolinosView;

    move-object v5, p0

    check-cast v5, Landroid/content/Context;

    invoke-direct {v4, v5, v2}, Lde/telekom/epub/ui/activities/menu/NpsTolinosView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 121
    invoke-virtual {v3}, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsQuestion;->getKey()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lde/telekom/epub/ui/activities/menu/NpsTolinosView;->setQuestionKey(Ljava/lang/String;)V

    .line 122
    invoke-virtual {v3}, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsQuestion;->getQuestion()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Lde/telekom/epub/ui/activities/menu/NpsTolinosView;->setQuestionContent(Ljava/lang/String;)V

    .line 123
    new-instance v3, Lde/telekom/epub/ui/activities/NpsScoreActivity$fillNpsContent$1$1;

    invoke-direct {v3, p0}, Lde/telekom/epub/ui/activities/NpsScoreActivity$fillNpsContent$1$1;-><init>(Lde/telekom/epub/ui/activities/NpsScoreActivity;)V

    check-cast v3, Lde/telekom/epub/ui/activities/menu/NpsBaseView$OnChoiceListener;

    invoke-virtual {v4, v3}, Lde/telekom/epub/ui/activities/menu/NpsTolinosView;->setChoiceListener(Lde/telekom/epub/ui/activities/menu/NpsBaseView$OnChoiceListener;)V

    .line 134
    iget-object v3, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->npsViews:Ljava/util/ArrayList;

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 135
    sget v3, Lde/telekom/epub/R$id;->innerContent:I

    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    check-cast v4, Landroid/view/View;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_5

    .line 137
    :cond_8
    invoke-virtual {v3}, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsQuestion;->getType()Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v5, "yesno"

    invoke-static {v4, v5, v1, v6, v2}, Lkotlin/text/StringsKt;->equals$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9

    .line 138
    new-instance v4, Lde/telekom/epub/ui/activities/menu/NpsYesNoView;

    move-object v5, p0

    check-cast v5, Landroid/content/Context;

    invoke-direct {v4, v5, v2}, Lde/telekom/epub/ui/activities/menu/NpsYesNoView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 139
    invoke-virtual {v3}, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsQuestion;->getKey()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lde/telekom/epub/ui/activities/menu/NpsYesNoView;->setQuestionKey(Ljava/lang/String;)V

    .line 140
    invoke-virtual {v3}, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsQuestion;->getQuestion()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Lde/telekom/epub/ui/activities/menu/NpsYesNoView;->setQuestionContent(Ljava/lang/String;)V

    .line 141
    new-instance v3, Lde/telekom/epub/ui/activities/NpsScoreActivity$fillNpsContent$1$2;

    invoke-direct {v3, p0}, Lde/telekom/epub/ui/activities/NpsScoreActivity$fillNpsContent$1$2;-><init>(Lde/telekom/epub/ui/activities/NpsScoreActivity;)V

    check-cast v3, Lde/telekom/epub/ui/activities/menu/NpsBaseView$OnChoiceListener;

    invoke-virtual {v4, v3}, Lde/telekom/epub/ui/activities/menu/NpsYesNoView;->setChoiceListener(Lde/telekom/epub/ui/activities/menu/NpsBaseView$OnChoiceListener;)V

    .line 152
    iget-object v3, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->npsViews:Ljava/util/ArrayList;

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 153
    sget v3, Lde/telekom/epub/R$id;->innerContent:I

    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    check-cast v4, Landroid/view/View;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_5

    .line 156
    :cond_9
    sget-object v3, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    new-array v4, v1, [Ljava/lang/Object;

    const-string v5, "nps -> wrong nps type!"

    invoke-virtual {v3, v5, v4}, Ltimber/log/Timber$Forest;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_5

    .line 161
    :cond_a
    :goto_6
    sget v0, Lde/telekom/epub/R$id;->btnNpsBack:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomButton;

    new-instance v1, Lde/telekom/epub/ui/activities/-$$Lambda$NpsScoreActivity$Tuq1q_jXRzk37fCae1a9m_rnSJw;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$NpsScoreActivity$Tuq1q_jXRzk37fCae1a9m_rnSJw;-><init>(Lde/telekom/epub/ui/activities/NpsScoreActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 162
    sget v0, Lde/telekom/epub/R$id;->btnNpsNext:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomButton;

    new-instance v1, Lde/telekom/epub/ui/activities/-$$Lambda$NpsScoreActivity$FISRKAlLqKRy52xL0p6BxF6p-2A;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$NpsScoreActivity$FISRKAlLqKRy52xL0p6BxF6p-2A;-><init>(Lde/telekom/epub/ui/activities/NpsScoreActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 163
    sget v0, Lde/telekom/epub/R$id;->btnNpsSend:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomButton;

    new-instance v1, Lde/telekom/epub/ui/activities/-$$Lambda$NpsScoreActivity$WFa0ngdrxP6o4CuK3dia7hQ0MD8;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$NpsScoreActivity$WFa0ngdrxP6o4CuK3dia7hQ0MD8;-><init>(Lde/telekom/epub/ui/activities/NpsScoreActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 164
    sget v0, Lde/telekom/epub/R$id;->btnNpsAskLater:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomButton;

    new-instance v1, Lde/telekom/epub/ui/activities/-$$Lambda$NpsScoreActivity$UkcgIkCi2WBHzLiLNmtVsX_2qPk;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$NpsScoreActivity$UkcgIkCi2WBHzLiLNmtVsX_2qPk;-><init>(Lde/telekom/epub/ui/activities/NpsScoreActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static final fillNpsContent$lambda-3(Lde/telekom/epub/ui/activities/NpsScoreActivity;Landroid/view/View;)V
    .locals 0

    const-string/jumbo p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 161
    iget p1, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->currPage:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->currPage:I

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->showPage(I)V

    return-void
.end method

.method private static final fillNpsContent$lambda-4(Lde/telekom/epub/ui/activities/NpsScoreActivity;Landroid/view/View;)V
    .locals 0

    const-string/jumbo p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 162
    iget p1, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->currPage:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->currPage:I

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->showPage(I)V

    return-void
.end method

.method private static final fillNpsContent$lambda-5(Lde/telekom/epub/ui/activities/NpsScoreActivity;Landroid/view/View;)V
    .locals 0

    const-string/jumbo p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 163
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->storeNpsAction()V

    return-void
.end method

.method private static final fillNpsContent$lambda-6(Lde/telekom/epub/ui/activities/NpsScoreActivity;Landroid/view/View;)V
    .locals 0

    const-string/jumbo p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 165
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->showClosingDialog()V

    return-void
.end method

.method private final fillNpsTitles()V
    .locals 4

    .line 91
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->npsViews:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/activities/menu/NpsBaseView;

    .line 92
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->questionCaption(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/activities/menu/NpsBaseView;->setQuestionTitle(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private final initPagination()V
    .locals 2

    .line 68
    sget v0, Lde/telekom/epub/R$id;->innerContent:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v0

    sget v1, Lde/telekom/epub/R$id;->npsViewport:I

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v1

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    .line 69
    iput v0, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->currPage:I

    .line 70
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->npsViews:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->totPages:I

    .line 72
    :cond_0
    iget v0, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->currPage:I

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->showPage(I)V

    return-void
.end method

.method private final initViews()V
    .locals 4

    .line 58
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->fillNpsContent()V

    .line 60
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lde/telekom/epub/ui/activities/-$$Lambda$NpsScoreActivity$OcledLlj8lo254nw5pd5Gr7P6yk;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$NpsScoreActivity$OcledLlj8lo254nw5pd5Gr7P6yk;-><init>(Lde/telekom/epub/ui/activities/NpsScoreActivity;)V

    const-wide/16 v2, 0x28

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private static final initViews$lambda-1(Lde/telekom/epub/ui/activities/NpsScoreActivity;)V
    .locals 1

    const-string/jumbo v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 61
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->initPagination()V

    .line 62
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->fillNpsTitles()V

    return-void
.end method

.method private final isRatingValid()Z
    .locals 3

    .line 171
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->npsViews:Ljava/util/ArrayList;

    check-cast v0, Ljava/lang/Iterable;

    .line 387
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/activities/menu/NpsBaseView;

    if-nez v1, :cond_0

    .line 173
    invoke-virtual {v2}, Lde/telekom/epub/ui/activities/menu/NpsBaseView;->isRatingValid()Z

    move-result v1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public static synthetic lambda$2Nldtpg5kCTrmrciF6B0uJE6sw4(Lde/telekom/epub/ui/activities/NpsScoreActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->showClosingDialog$lambda-13(Lde/telekom/epub/ui/activities/NpsScoreActivity;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$9wI18eawXF7dRsv5lRWM48xLQag(Lde/telekom/epub/ui/activities/NpsScoreActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->showClosingDialog$lambda-12(Lde/telekom/epub/ui/activities/NpsScoreActivity;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$FISRKAlLqKRy52xL0p6BxF6p-2A(Lde/telekom/epub/ui/activities/NpsScoreActivity;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->fillNpsContent$lambda-4(Lde/telekom/epub/ui/activities/NpsScoreActivity;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$OcledLlj8lo254nw5pd5Gr7P6yk(Lde/telekom/epub/ui/activities/NpsScoreActivity;)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->initViews$lambda-1(Lde/telekom/epub/ui/activities/NpsScoreActivity;)V

    return-void
.end method

.method public static synthetic lambda$Tuq1q_jXRzk37fCae1a9m_rnSJw(Lde/telekom/epub/ui/activities/NpsScoreActivity;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->fillNpsContent$lambda-3(Lde/telekom/epub/ui/activities/NpsScoreActivity;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$UkcgIkCi2WBHzLiLNmtVsX_2qPk(Lde/telekom/epub/ui/activities/NpsScoreActivity;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->fillNpsContent$lambda-6(Lde/telekom/epub/ui/activities/NpsScoreActivity;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$WFa0ngdrxP6o4CuK3dia7hQ0MD8(Lde/telekom/epub/ui/activities/NpsScoreActivity;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->fillNpsContent$lambda-5(Lde/telekom/epub/ui/activities/NpsScoreActivity;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$Yn1DsaYNvUH0FEGNXrkMZ5tY_Hk(Lde/telekom/epub/ui/activities/NpsScoreActivity;Ljava/util/List;)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->storeNpsAction$lambda-8(Lde/telekom/epub/ui/activities/NpsScoreActivity;Ljava/util/List;)V

    return-void
.end method

.method public static synthetic lambda$_WDCSBYgwCyzBp7qVR6ty-e9-NA(Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->storeNpsAction$lambda-9(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$rNiE81poA6BdL8H7G1WcKFVRSnI(Lde/telekom/epub/ui/activities/NpsScoreActivity;Landroid/content/DialogInterface;)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->showInfoDialog$lambda-11(Lde/telekom/epub/ui/activities/NpsScoreActivity;Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic lambda$tf0neWVTIjUKFF6bHKmrfGbcys4(Lde/telekom/epub/ui/activities/NpsScoreActivity;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->onCreate$lambda-0(Lde/telekom/epub/ui/activities/NpsScoreActivity;Landroid/view/View;)V

    return-void
.end method

.method private final neverAskAgainPref()V
    .locals 2

    .line 218
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setNpsRatingShowState(I)V

    return-void
.end method

.method private static final onCreate$lambda-0(Lde/telekom/epub/ui/activities/NpsScoreActivity;Landroid/view/View;)V
    .locals 0

    const-string/jumbo p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 53
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->showClosingDialog()V

    return-void
.end method

.method private final questionCaption(I)Ljava/lang/String;
    .locals 8

    .line 97
    iget v0, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->totPages:I

    const-string v1, "java.lang.String.format(locale, format, *args)"

    const v2, 0x7f0e03c8

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-le v0, v5, :cond_0

    sget-object v0, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    .line 98
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    const/4 v6, 0x3

    new-array v7, v6, [Ljava/lang/Object;

    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v7, v3

    .line 100
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v7, v5

    iget p1, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->totPages:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v7, v4

    .line 97
    invoke-static {v7, v6}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    const-string v2, "%s %d / %d"

    invoke-static {v0, v2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    .line 101
    :cond_0
    sget-object v0, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    .line 102
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    new-array v6, v4, [Ljava/lang/Object;

    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v6, v3

    .line 104
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v6, v5

    .line 101
    invoke-static {v6, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    const-string v2, "%s %d"

    invoke-static {v0, v2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_0
    return-object p1
.end method

.method public static final resetNpsTrigger()V
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->Companion:Lde/telekom/epub/ui/activities/NpsScoreActivity$Companion;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/NpsScoreActivity$Companion;->resetNpsTrigger()V

    return-void
.end method

.method public static final showCloseBookMetrics(Landroid/content/Context;)V
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->Companion:Lde/telekom/epub/ui/activities/NpsScoreActivity$Companion;

    invoke-virtual {v0, p0}, Lde/telekom/epub/ui/activities/NpsScoreActivity$Companion;->showCloseBookMetrics(Landroid/content/Context;)V

    return-void
.end method

.method private final showClosingDialog()V
    .locals 13

    .line 256
    new-instance v7, Lde/telekom/epub/ui/activities/-$$Lambda$NpsScoreActivity$9wI18eawXF7dRsv5lRWM48xLQag;

    invoke-direct {v7, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$NpsScoreActivity$9wI18eawXF7dRsv5lRWM48xLQag;-><init>(Lde/telekom/epub/ui/activities/NpsScoreActivity;)V

    .line 262
    new-instance v8, Lde/telekom/epub/ui/activities/-$$Lambda$NpsScoreActivity$2Nldtpg5kCTrmrciF6B0uJE6sw4;

    invoke-direct {v8, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$NpsScoreActivity$2Nldtpg5kCTrmrciF6B0uJE6sw4;-><init>(Lde/telekom/epub/ui/activities/NpsScoreActivity;)V

    .line 269
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    const v1, 0x7f0e03c2

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f0e03c1

    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0x7f0e03bd

    .line 271
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "getString(R.string.nps_ask_later_short)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    const-string v3, "(this as java.lang.Strin\u2026.toUpperCase(Locale.ROOT)"

    invoke-static {v5, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const v4, 0x7f0e03c7

    .line 272
    invoke-virtual {p0, v4}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-string v6, "getString(R.string.nps_never_ask_again)"

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v9, 0x1

    const/4 v10, 0x1

    const/4 v11, 0x1

    const/4 v12, 0x0

    .line 268
    invoke-static/range {v0 .. v12}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->npsDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_1

    .line 276
    check-cast v0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setButtonOrientationToVertical()V

    .line 277
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->npsDialog:Landroid/app/Dialog;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :goto_0
    return-void

    .line 276
    :cond_1
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "null cannot be cast to non-null type de.telekom.epub.ui.dialog.TelekomAlertDialog"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static final showClosingDialog$lambda-12(Lde/telekom/epub/ui/activities/NpsScoreActivity;Landroid/content/DialogInterface;I)V
    .locals 1

    const-string/jumbo p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 258
    sget-object p1, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/Object;

    const-string v0, "nps -> ask again later!"

    invoke-virtual {p1, v0, p2}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 259
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->showLaterPref()V

    .line 260
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->finish()V

    return-void
.end method

.method private static final showClosingDialog$lambda-13(Lde/telekom/epub/ui/activities/NpsScoreActivity;Landroid/content/DialogInterface;I)V
    .locals 1

    const-string/jumbo p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 264
    sget-object p1, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/Object;

    const-string v0, "nps -> never ask again!"

    invoke-virtual {p1, v0, p2}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 265
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->neverAskAgainPref()V

    .line 266
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->finish()V

    return-void
.end method

.method public static final showFamilyCreationMetrics(Landroid/content/Context;)V
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->Companion:Lde/telekom/epub/ui/activities/NpsScoreActivity$Companion;

    invoke-virtual {v0, p0}, Lde/telekom/epub/ui/activities/NpsScoreActivity$Companion;->showFamilyCreationMetrics(Landroid/content/Context;)V

    return-void
.end method

.method private final showInfoDialog()V
    .locals 10

    .line 227
    new-instance v7, Lde/telekom/epub/ui/activities/-$$Lambda$NpsScoreActivity$rNiE81poA6BdL8H7G1WcKFVRSnI;

    invoke-direct {v7, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$NpsScoreActivity$rNiE81poA6BdL8H7G1WcKFVRSnI;-><init>(Lde/telekom/epub/ui/activities/NpsScoreActivity;)V

    .line 231
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    const v1, 0x7f0e03c6

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f0e03c5

    .line 232
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-wide/16 v5, 0xbb8

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 230
    invoke-static/range {v0 .. v9}, Lde/telekom/epub/ui/dialog/DialogFactory;->createAutoCloseDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLandroid/content/DialogInterface$OnCancelListener;ZI)Landroid/app/Dialog;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->npsDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_1

    .line 235
    check-cast v0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->showCornerCloseButton(Z)V

    .line 237
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->npsDialog:Landroid/app/Dialog;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :goto_0
    return-void

    .line 235
    :cond_1
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "null cannot be cast to non-null type de.telekom.epub.ui.dialog.TelekomAlertDialog"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static final showInfoDialog$lambda-11(Lde/telekom/epub/ui/activities/NpsScoreActivity;Landroid/content/DialogInterface;)V
    .locals 0

    const-string/jumbo p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 228
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->finish()V

    return-void
.end method

.method private final showLaterPref()V
    .locals 2

    .line 213
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setNpsRatingShowState(I)V

    .line 214
    sget-object v0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->Companion:Lde/telekom/epub/ui/activities/NpsScoreActivity$Companion;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/NpsScoreActivity$Companion;->access$setLastShownTimestamp(Lde/telekom/epub/ui/activities/NpsScoreActivity$Companion;)V

    return-void
.end method

.method private final showPage(I)V
    .locals 7

    .line 76
    sget v0, Lde/telekom/epub/R$id;->btnNpsAskLater:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomButton;

    const/4 v1, -0x1

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eq p1, v1, :cond_0

    if-eqz p1, :cond_0

    const/16 v4, 0x8

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    invoke-virtual {v0, v4}, Lde/telekom/epub/ui/views/TelekomButton;->setVisibility(I)V

    .line 78
    sget v0, Lde/telekom/epub/R$id;->btnNpsBack:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomButton;

    if-lez p1, :cond_1

    const/4 v4, 0x0

    goto :goto_1

    :cond_1
    const/16 v4, 0x8

    :goto_1
    invoke-virtual {v0, v4}, Lde/telekom/epub/ui/views/TelekomButton;->setVisibility(I)V

    .line 80
    sget v0, Lde/telekom/epub/R$id;->btnNpsNext:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomButton;

    if-ltz p1, :cond_2

    .line 81
    iget v4, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->totPages:I

    add-int/lit8 v4, v4, -0x1

    if-ge p1, v4, :cond_2

    const/4 v4, 0x0

    goto :goto_2

    :cond_2
    const/16 v4, 0x8

    .line 80
    :goto_2
    invoke-virtual {v0, v4}, Lde/telekom/epub/ui/views/TelekomButton;->setVisibility(I)V

    .line 82
    sget v0, Lde/telekom/epub/R$id;->btnNpsSend:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomButton;

    if-eq p1, v1, :cond_4

    .line 83
    iget v4, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->totPages:I

    add-int/lit8 v4, v4, -0x1

    if-ne p1, v4, :cond_3

    goto :goto_3

    :cond_3
    const/16 v4, 0x8

    goto :goto_4

    :cond_4
    :goto_3
    const/4 v4, 0x0

    .line 82
    :goto_4
    invoke-virtual {v0, v4}, Lde/telekom/epub/ui/views/TelekomButton;->setVisibility(I)V

    .line 85
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->npsViews:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v4, 0x0

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    add-int/lit8 v5, v4, 0x1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lde/telekom/epub/ui/activities/menu/NpsBaseView;

    if-eq p1, v1, :cond_5

    if-eq p1, v4, :cond_5

    const/16 v4, 0x8

    goto :goto_6

    :cond_5
    const/4 v4, 0x0

    .line 86
    :goto_6
    invoke-virtual {v6, v4}, Lde/telekom/epub/ui/activities/menu/NpsBaseView;->setVisibility(I)V

    move v4, v5

    goto :goto_5

    :cond_6
    return-void
.end method

.method private final showWarningDialog()V
    .locals 11

    .line 241
    iget v0, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->totQuestions:I

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    sget-object v0, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    .line 242
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    const v2, 0x7f0e03cb

    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "getString(R.string.nps_warning_dialog_content)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-array v3, v1, [Ljava/lang/Object;

    const/4 v4, 0x0

    iget v5, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->totQuestions:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    .line 241
    invoke-static {v3, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "java.lang.String.format(locale, format, *args)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const v0, 0x7f0e03cc

    .line 243
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_0
    move-object v3, v0

    .line 248
    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    const v0, 0x7f0e03cd

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const v0, 0x7f0e03ca

    .line 250
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v6, "getString(R.string.nps_warning_close)"

    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    const-string v0, "(this as java.lang.Strin\u2026.toUpperCase(Locale.ROOT)"

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x1

    const/4 v10, 0x0

    .line 247
    invoke-static/range {v1 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity;->npsDialog:Landroid/app/Dialog;

    if-nez v0, :cond_1

    goto :goto_1

    .line 252
    :cond_1
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :goto_1
    return-void
.end method

.method private final storeNpsAction()V
    .locals 3

    .line 179
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->isRatingValid()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 180
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->buildMetricsData()Ljava/util/List;

    move-result-object v0

    .line 181
    invoke-static {}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getInstance()Lde/telekom/epub/persistence/db/RoomDbHelper;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getMetricDataDao()Lde/telekom/epub/tracking/MetricDataDao;

    move-result-object v1

    .line 182
    invoke-interface {v1, v0}, Lde/telekom/epub/tracking/MetricDataDao;->insertAll(Ljava/util/List;)Lio/reactivex/rxjava3/core/Single;

    move-result-object v0

    .line 183
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Single;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Single;

    move-result-object v0

    .line 184
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Single;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Single;

    move-result-object v0

    .line 185
    new-instance v1, Lde/telekom/epub/ui/activities/-$$Lambda$NpsScoreActivity$Yn1DsaYNvUH0FEGNXrkMZ5tY_Hk;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$NpsScoreActivity$Yn1DsaYNvUH0FEGNXrkMZ5tY_Hk;-><init>(Lde/telekom/epub/ui/activities/NpsScoreActivity;)V

    sget-object v2, Lde/telekom/epub/ui/activities/-$$Lambda$NpsScoreActivity$_WDCSBYgwCyzBp7qVR6ty-e9-NA;->INSTANCE:Lde/telekom/epub/ui/activities/-$$Lambda$NpsScoreActivity$_WDCSBYgwCyzBp7qVR6ty-e9-NA;

    invoke-virtual {v0, v1, v2}, Lio/reactivex/rxjava3/core/Single;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v0

    const-string v1, "insertDisp"

    .line 190
    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    goto :goto_0

    .line 192
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->showWarningDialog()V

    :goto_0
    return-void
.end method

.method private static final storeNpsAction$lambda-8(Lde/telekom/epub/ui/activities/NpsScoreActivity;Ljava/util/List;)V
    .locals 3

    const-string/jumbo v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 186
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->neverAskAgainPref()V

    .line 187
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    :goto_0
    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string/jumbo p1, "track -> %d metrics successfully added in db"

    invoke-virtual {v0, p1, v1}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 188
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->showInfoDialog()V

    return-void
.end method

.method private static final storeNpsAction$lambda-9(Ljava/lang/Throwable;)V
    .locals 1

    .line 189
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    invoke-virtual {v0, p0}, Ltimber/log/Timber$Forest;->w(Ljava/lang/Throwable;)V

    return-void
.end method


# virtual methods
.method public _$_clearFindViewByIdCache()V
    .locals 0

    return-void
.end method

.method public onBackPressed()V
    .locals 0

    .line 286
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->showClosingDialog()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 51
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b0025

    .line 52
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->setContentView(I)V

    .line 53
    sget p1, Lde/telekom/epub/R$id;->slimtopNpsButtonX:I

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    new-instance v0, Lde/telekom/epub/ui/activities/-$$Lambda$NpsScoreActivity$tf0neWVTIjUKFF6bHKmrfGbcys4;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$NpsScoreActivity$tf0neWVTIjUKFF6bHKmrfGbcys4;-><init>(Lde/telekom/epub/ui/activities/NpsScoreActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 54
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->initViews()V

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 281
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->disposeAll()V

    .line 282
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    return-void
.end method
