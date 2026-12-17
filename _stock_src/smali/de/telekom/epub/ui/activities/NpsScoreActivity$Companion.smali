.class public final Lde/telekom/epub/ui/activities/NpsScoreActivity$Companion;
.super Ljava/lang/Object;
.source "NpsScoreActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/NpsScoreActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nNpsScoreActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 NpsScoreActivity.kt\nde/telekom/epub/ui/activities/NpsScoreActivity$Companion\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,384:1\n1#2:385\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000D\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0003\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u0017\u001a\u00020\u0018H\u0007J\u0008\u0010\u0019\u001a\u00020\u0018H\u0002J\u0010\u0010\u001a\u001a\u00020\u00182\u0006\u0010\u001b\u001a\u00020\u001cH\u0007J\u0010\u0010\u001d\u001a\u00020\u00182\u0006\u0010\u001b\u001a\u00020\u001cH\u0007J\u0010\u0010\u001e\u001a\u00020\u001f2\u0006\u0010\u0011\u001a\u00020\u000bH\u0002J\u0018\u0010 \u001a\u00020\u00182\u0006\u0010\u001b\u001a\u00020\u001c2\u0006\u0010!\u001a\u00020\u0004H\u0003R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u000bX\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000bX\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000f\u001a\u0004\u0018\u00010\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0011\u001a\u00020\u000b8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0012\u0010\u0013R\u0014\u0010\u0014\u001a\u00020\u00078BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0015\u0010\u0016\u00a8\u0006\""
    }
    d2 = {
        "Lde/telekom/epub/ui/activities/NpsScoreActivity$Companion;",
        "",
        "()V",
        "CLOSE_BOOK_TP",
        "",
        "FAMILY_4_WEEKS_CREATION_TP",
        "INVALID_TIMESTAMP",
        "",
        "NPS_QUESTION",
        "NPS_QUESTION_PAGINATION",
        "STATE_DO_NOT_SHOW",
        "",
        "STATE_FIRST_TIME_SHOW",
        "STATE_LATER_SHOW",
        "TRIGGER_NPS_MINUTES",
        "currNpsTpData",
        "Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;",
        "currShowState",
        "getCurrShowState",
        "()I",
        "lastShownTimestamp",
        "getLastShownTimestamp",
        "()J",
        "resetNpsTrigger",
        "",
        "setLastShownTimestamp",
        "showCloseBookMetrics",
        "context",
        "Landroid/content/Context;",
        "showFamilyCreationMetrics",
        "showLaterTimedOut",
        "",
        "showMetrics",
        "touchPointName",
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


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 304
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NpsScoreActivity$Companion;-><init>()V

    return-void
.end method

.method public static final synthetic access$setLastShownTimestamp(Lde/telekom/epub/ui/activities/NpsScoreActivity$Companion;)V
    .locals 0

    .line 304
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NpsScoreActivity$Companion;->setLastShownTimestamp()V

    return-void
.end method

.method private final getCurrShowState()I
    .locals 1

    .line 319
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getNpsRatingShowState()I

    move-result v0

    return v0
.end method

.method private final getLastShownTimestamp()J
    .locals 2

    .line 321
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getNpsLastTimestampShown()J

    move-result-wide v0

    return-wide v0
.end method

.method private final setLastShownTimestamp()V
    .locals 1

    .line 324
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setNpsLastTimestampShown()V

    return-void
.end method

.method private final showLaterTimedOut(I)Z
    .locals 7

    .line 328
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NpsScoreActivity$Companion;->getLastShownTimestamp()J

    move-result-wide v0

    const/4 v2, 0x0

    const-wide/16 v3, -0x1

    cmp-long v5, v0, v3

    if-eqz v5, :cond_1

    .line 330
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v0

    const/16 v0, 0x3e8

    int-to-long v0, v0

    div-long/2addr v3, v0

    const/16 v0, 0x3c

    int-to-long v0, v0

    div-long/2addr v3, v0

    const-wide/16 v0, 0x2760

    const/4 v5, 0x1

    cmp-long v6, v3, v0

    if-ltz v6, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x2

    if-ne p1, v1, :cond_1

    if-eqz v0, :cond_1

    const/4 v2, 0x1

    :cond_1
    return v2
.end method

.method private final showMetrics(Landroid/content/Context;Ljava/lang/String;)V
    .locals 7
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 339
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getNpsList()[Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-nez v0, :cond_1

    :cond_0
    move-object v5, v1

    goto :goto_1

    .line 340
    :cond_1
    array-length v3, v0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_0

    aget-object v5, v0, v4

    invoke-virtual {v5}, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;->getTouchPointName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :goto_1
    invoke-static {v5}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->access$setCurrNpsTpData$cp(Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;)V

    .line 342
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p2

    invoke-virtual {p2}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isMetricsActive()Ljava/lang/Boolean;

    move-result-object p2

    const-string v0, "getInstance().isMetricsActive"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_9

    .line 343
    invoke-static {}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->access$getCurrNpsTpData$cp()Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;

    move-result-object p2

    const/4 v0, 0x1

    if-nez p2, :cond_4

    :cond_3
    const/4 p2, 0x0

    goto :goto_2

    :cond_4
    invoke-virtual {p2}, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;->getActive()Z

    move-result p2

    if-ne p2, v0, :cond_3

    const/4 p2, 0x1

    :goto_2
    if-eqz p2, :cond_9

    invoke-static {}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->access$getCurrNpsTpData$cp()Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;

    move-result-object p2

    if-nez p2, :cond_5

    goto :goto_3

    :cond_5
    invoke-virtual {p2}, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsTouchPoint;->getQuestions()Ljava/util/List;

    move-result-object v1

    :goto_3
    check-cast v1, Ljava/util/Collection;

    if-eqz v1, :cond_7

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_6

    goto :goto_4

    :cond_6
    const/4 p2, 0x0

    goto :goto_5

    :cond_7
    :goto_4
    const/4 p2, 0x1

    :goto_5
    if-nez p2, :cond_9

    .line 344
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NpsScoreActivity$Companion;->getCurrShowState()I

    move-result p2

    if-eq p2, v0, :cond_8

    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NpsScoreActivity$Companion;->getCurrShowState()I

    move-result p2

    invoke-direct {p0, p2}, Lde/telekom/epub/ui/activities/NpsScoreActivity$Companion;->showLaterTimedOut(I)Z

    move-result p2

    if-eqz p2, :cond_9

    .line 345
    :cond_8
    sget-object p2, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    new-array v0, v2, [Ljava/lang/Object;

    const-string v1, "nps -> open nps activity with close-book touch point"

    invoke-virtual {p2, v1, v0}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 346
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NpsScoreActivity$Companion;->setLastShownTimestamp()V

    .line 347
    new-instance p2, Landroid/content/Intent;

    const-class v0, Lde/telekom/epub/ui/activities/NpsScoreActivity;

    invoke-direct {p2, p1, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 348
    invoke-virtual {p1, p2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :cond_9
    return-void
.end method


# virtual methods
.method public final resetNpsTrigger()V
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 355
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setNpsRatingShowState(I)V

    .line 356
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->resetNpsLastTimestampShown()V

    return-void
.end method

.method public final showCloseBookMetrics(Landroid/content/Context;)V
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "nps.numerical_rating.book_closed"

    .line 361
    invoke-direct {p0, p1, v0}, Lde/telekom/epub/ui/activities/NpsScoreActivity$Companion;->showMetrics(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public final showFamilyCreationMetrics(Landroid/content/Context;)V
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "nps.numerical_rating.4_weeks_family_sharing_creation"

    .line 366
    invoke-direct {p0, p1, v0}, Lde/telekom/epub/ui/activities/NpsScoreActivity$Companion;->showMetrics(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
