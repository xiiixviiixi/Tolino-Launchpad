.class Lde/telekom/epub/ui/manga/MangaNextChapter$1;
.super Ljava/lang/Object;
.source "MangaNextChapter.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaNextChapter;->sortChapters(Lorg/json/JSONArray;)Lorg/json/JSONArray;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lorg/json/JSONObject;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 109
    check-cast p1, Lorg/json/JSONObject;

    check-cast p2, Lorg/json/JSONObject;

    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/ui/manga/MangaNextChapter$1;->compare(Lorg/json/JSONObject;Lorg/json/JSONObject;)I

    move-result p1

    return p1
.end method

.method public compare(Lorg/json/JSONObject;Lorg/json/JSONObject;)I
    .registers 12

    .line 112
    # invokes: Lde/telekom/epub/ui/manga/MangaNextChapter;->chapterNumber(Lorg/json/JSONObject;)D
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaNextChapter;->access$000(Lorg/json/JSONObject;)D

    move-result-wide v0

    .line 113
    # invokes: Lde/telekom/epub/ui/manga/MangaNextChapter;->chapterNumber(Lorg/json/JSONObject;)D
    invoke-static {p2}, Lde/telekom/epub/ui/manga/MangaNextChapter;->access$000(Lorg/json/JSONObject;)D

    move-result-wide v2

    .line 114
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v4

    .line 115
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v5

    .line 117
    const/4 v6, 0x1

    const/4 v7, -0x1

    const/4 v8, 0x0

    if-nez v4, :cond_25

    if-nez v5, :cond_25

    .line 118
    cmpg-double v4, v0, v2

    if-gez v4, :cond_1d

    const/4 v6, -0x1

    goto :goto_23

    :cond_1d
    cmpl-double v4, v0, v2

    if-lez v4, :cond_22

    goto :goto_23

    :cond_22
    const/4 v6, 0x0

    :goto_23
    move v8, v6

    goto :goto_2e

    .line 119
    :cond_25
    if-eq v4, v5, :cond_2d

    .line 120
    if-eqz v4, :cond_2a

    goto :goto_2b

    :cond_2a
    const/4 v6, -0x1

    :goto_2b
    move v8, v6

    goto :goto_2e

    .line 122
    :cond_2d
    nop

    .line 124
    :goto_2e
    if-nez v8, :cond_52

    .line 125
    nop

    .line 126
    const-string v0, "title"

    const-string v1, ""

    invoke-static {p1, v0, v1}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 127
    invoke-static {p2, v0, v1}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 125
    invoke-static {v2, v0}, Lde/telekom/epub/ui/manga/MangaStore;->naturalCompare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v8

    .line 128
    if-nez v8, :cond_52

    .line 129
    nop

    .line 130
    const-string v0, "id"

    invoke-static {p1, v0, v1}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 131
    invoke-static {p2, v0, v1}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 129
    invoke-static {p1, p2}, Lde/telekom/epub/ui/manga/MangaStore;->naturalCompare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v8

    .line 134
    :cond_52
    return v8
.end method
