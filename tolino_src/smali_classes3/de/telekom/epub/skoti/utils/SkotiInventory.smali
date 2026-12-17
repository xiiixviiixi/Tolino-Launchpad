.class public Lde/telekom/epub/skoti/utils/SkotiInventory;
.super Ljava/lang/Object;
.source "SkotiInventory.java"


# static fields
.field public static final OPEN_UNTIL_EMPTY:Ljava/lang/String; = ""

.field private static final SKOTI_BORROWING_INFO:Ljava/lang/String; = "borrowingInfo"

.field private static final SKOTI_CHAPTERS:Ljava/lang/String; = "chapters"

.field private static final SKOTI_CHAPTER_NR:Ljava/lang/String; = "chapterNo"

.field private static final SKOTI_CHAR_LENGTH:Ljava/lang/String; = "charLength"

.field private static final SKOTI_CHAR_POSITION:Ljava/lang/String; = "charPosition"

.field private static final SKOTI_OFFLINE_DURATION_IN_DAYS:Ljava/lang/String; = "offlineDurationInDays"

.field private static final SKOTI_OPEN_UNTIL:Ljava/lang/String; = "openUntil"

.field private static final SKOTI_REASON_OPEN_UNTIL:Ljava/lang/String; = "reasonOpenUntil"

.field private static final SKOTI_STABLE_BOOK_ID:Ljava/lang/String; = "stableBookId"

.field private static final SKOTI_WORD_COUNT:Ljava/lang/String; = "wordCount"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$parseAndAddSkotiChapter$0(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 77
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const-string p0, "room -> skoti %d chapter infos inserted successfully"

    invoke-static {p0, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private static parseAndAddSkotiChapter(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    if-eqz p1, :cond_2

    .line 56
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    const-string v0, "chapters"

    .line 60
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 61
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 64
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 65
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "chapterNo"

    .line 66
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v6

    const-string v3, "wordCount"

    .line 67
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v8

    const-string v3, "charLength"

    .line 68
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v10

    const-string v3, "charPosition"

    .line 69
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v12

    .line 70
    new-instance v2, Lde/telekom/epub/skoti/persistence/SkotiChapterData;

    move-object v4, v2

    move-object v5, p1

    invoke-direct/range {v4 .. v13}, Lde/telekom/epub/skoti/persistence/SkotiChapterData;-><init>(Ljava/lang/String;JJJJ)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 74
    :cond_1
    invoke-static {}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getInstance()Lde/telekom/epub/persistence/db/RoomDbHelper;

    move-result-object p0

    invoke-virtual {p0}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getSkotiChapterDataDao()Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao;

    move-result-object p0

    .line 75
    invoke-interface {p0, v0}, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao;->insertList(Ljava/util/List;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object p0

    .line 76
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/reactivex/rxjava3/core/Maybe;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object p0

    sget-object p1, Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiInventory$Lc13Rwzk5I89-chNy54fdUNoT2M;->INSTANCE:Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiInventory$Lc13Rwzk5I89-chNy54fdUNoT2M;

    sget-object v0, Lde/telekom/epub/skoti/utils/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;->INSTANCE:Lde/telekom/epub/skoti/utils/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;

    .line 77
    invoke-virtual {p0, p1, v0}, Lio/reactivex/rxjava3/core/Maybe;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    :cond_2
    :goto_1
    return-void
.end method

.method public static parseAndAddSkotiContent(Lorg/json/JSONObject;Landroid/content/ContentValues;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 37
    sget-object v0, Lde/telekom/epub/business/types/ContentSourceType;->SKOOBE_BORROWED:Lde/telekom/epub/business/types/ContentSourceType;

    invoke-static {p2, v0}, Lde/telekom/epub/business/types/ContentSourceType;->contains(ILde/telekom/epub/business/types/ContentSourceType;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    sget-object v0, Lde/telekom/epub/business/types/ContentSourceType;->HANDSHAKE:Lde/telekom/epub/business/types/ContentSourceType;

    .line 38
    invoke-static {p2, v0}, Lde/telekom/epub/business/types/ContentSourceType;->contains(ILde/telekom/epub/business/types/ContentSourceType;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    if-eqz p2, :cond_1

    const-string p2, "borrowingInfo"

    .line 43
    invoke-virtual {p0, p2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 44
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    const-string v0, "is_skoti_content"

    invoke-virtual {p1, v0, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    const-string p2, "stableBookId"

    .line 45
    invoke-virtual {p0, p2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "skoti_stable_book_id"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "openUntil"

    const-string v1, ""

    .line 46
    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "skoti_open_until"

    invoke-virtual {p1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "reasonOpenUntil"

    .line 47
    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "skoti_reason_open_until"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "offlineDurationInDays"

    .line 48
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "skoti_offline_duration_days"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 51
    invoke-virtual {p0, p2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lde/telekom/epub/skoti/utils/SkotiInventory;->parseAndAddSkotiChapter(Lorg/json/JSONObject;Ljava/lang/String;)V

    :cond_1
    return-void
.end method
