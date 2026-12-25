.class final Lde/telekom/epub/ui/manga/MangaNextChapter;
.super Ljava/lang/Object;
.source "MangaNextChapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/manga/MangaNextChapter$Lookup;,
        Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "TOLINO_MANGA"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    return-void
.end method

.method static synthetic access$000(Lorg/json/JSONObject;)D
    .registers 3

    .line 15
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaNextChapter;->chapterNumber(Lorg/json/JSONObject;)D

    move-result-wide v0

    return-wide v0
.end method

.method private static baseName(Ljava/io/File;)Ljava/lang/String;
    .registers 3

    .line 202
    if-nez p0, :cond_5

    const-string p0, ""

    goto :goto_9

    :cond_5
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    .line 203
    :goto_9
    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 204
    if-lez v0, :cond_16

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_16
    return-object p0
.end method

.method private static chapterNumber(Lorg/json/JSONObject;)D
    .registers 5

    .line 208
    if-nez p0, :cond_5

    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    return-wide v0

    .line 209
    :cond_5
    const-string v0, "chapter_num"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    const-string v2, ""

    if-eqz v1, :cond_11

    move-object v0, v2

    goto :goto_19

    :cond_11
    invoke-static {p0, v0, v2}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 210
    :goto_19
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListSync;->parseFirstNumber(Ljava/lang/String;)D

    move-result-wide v0

    .line 211
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v3

    if-nez v3, :cond_24

    return-wide v0

    .line 212
    :cond_24
    const-string v0, "title"

    invoke-static {p0, v0, v2}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListSync;->parseFirstNumber(Ljava/lang/String;)D

    move-result-wide v0

    return-wide v0
.end method

.method private static chapterTitle(Lorg/json/JSONObject;II)Ljava/lang/String;
    .registers 6

    .line 216
    const-string v0, "title"

    const-string v1, ""

    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 217
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_1a

    const-string v2, "Unknown title"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_67

    .line 218
    :cond_1a
    const-string v0, "chapter_num"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_23

    goto :goto_2b

    :cond_23
    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 219
    :goto_2b
    const-string p0, ".0"

    invoke-virtual {v1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3e

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x2

    const/4 v0, 0x0

    invoke-virtual {v1, v0, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 220
    :cond_3e
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p0

    const-string v0, "Chapter "

    if-lez p0, :cond_54

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    goto :goto_62

    :cond_54
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sub-int/2addr p2, p1

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    :goto_62
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    move-object v0, p0

    .line 222
    :cond_67
    return-object v0
.end method

.method private static findLocalIndex(Lorg/json/JSONArray;Ljava/io/File;)I
    .registers 12

    .line 143
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    .line 144
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaNextChapter;->baseName(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 146
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_a
    if-ge v3, v0, :cond_2c

    .line 147
    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 148
    if-nez v4, :cond_13

    goto :goto_28

    .line 149
    :cond_13
    invoke-static {v4, v3, v0}, Lde/telekom/epub/ui/manga/MangaNextChapter;->chapterTitle(Lorg/json/JSONObject;II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lde/telekom/epub/ui/manga/MangaStore;->safeChapterName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 150
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2b

    invoke-virtual {v1, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_28

    goto :goto_2b

    .line 146
    :cond_28
    :goto_28
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    .line 150
    :cond_2b
    :goto_2b
    return v3

    .line 153
    :cond_2c
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaNextChapter;->rememberedChapterNumber(Ljava/io/File;)I

    move-result p1

    .line 154
    const-wide v3, 0x3f1a36e2eb1c432dL    # 1.0E-4

    if-lez p1, :cond_7b

    .line 155
    const/4 v5, 0x0

    :goto_38
    if-ge v5, v0, :cond_5c

    .line 156
    invoke-virtual {p0, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 157
    if-nez v6, :cond_41

    goto :goto_59

    .line 158
    :cond_41
    invoke-static {v6}, Lde/telekom/epub/ui/manga/MangaNextChapter;->chapterNumber(Lorg/json/JSONObject;)D

    move-result-wide v6

    .line 159
    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    move-result v8

    if-nez v8, :cond_59

    int-to-double v8, p1

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    cmpg-double v8, v6, v3

    if-gez v8, :cond_59

    return v5

    .line 155
    :cond_59
    :goto_59
    add-int/lit8 v5, v5, 0x1

    goto :goto_38

    .line 161
    :cond_5c
    const/4 v5, 0x0

    :goto_5d
    if-ge v5, v0, :cond_7b

    .line 162
    invoke-virtual {p0, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 163
    if-nez v6, :cond_66

    goto :goto_78

    .line 164
    :cond_66
    invoke-static {v6}, Lde/telekom/epub/ui/manga/MangaNextChapter;->chapterNumber(Lorg/json/JSONObject;)D

    move-result-wide v6

    .line 165
    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    move-result v8

    if-nez v8, :cond_78

    invoke-static {v6, v7}, Ljava/lang/Math;->floor(D)D

    move-result-wide v6

    double-to-int v6, v6

    if-ne v6, p1, :cond_78

    return v5

    .line 161
    :cond_78
    :goto_78
    add-int/lit8 v5, v5, 0x1

    goto :goto_5d

    .line 169
    :cond_7b
    invoke-static {v1}, Lde/telekom/epub/ui/manga/AniListSync;->parseFirstNumber(Ljava/lang/String;)D

    move-result-wide v5

    .line 170
    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    move-result p1

    if-nez p1, :cond_d0

    const-wide/16 v7, 0x0

    cmpl-double p1, v5, v7

    if-ltz p1, :cond_d0

    .line 171
    const/4 p1, 0x0

    :goto_8c
    if-ge p1, v0, :cond_ac

    .line 172
    invoke-virtual {p0, p1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 173
    if-nez v1, :cond_95

    goto :goto_a9

    .line 174
    :cond_95
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaNextChapter;->chapterNumber(Lorg/json/JSONObject;)D

    move-result-wide v7

    .line 175
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    move-result v1

    if-nez v1, :cond_a9

    sub-double/2addr v7, v5

    invoke-static {v7, v8}, Ljava/lang/Math;->abs(D)D

    move-result-wide v7

    cmpg-double v1, v7, v3

    if-gez v1, :cond_a9

    return p1

    .line 171
    :cond_a9
    :goto_a9
    add-int/lit8 p1, p1, 0x1

    goto :goto_8c

    .line 177
    :cond_ac
    nop

    :goto_ad
    if-ge v2, v0, :cond_d0

    .line 178
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    .line 179
    if-nez p1, :cond_b6

    goto :goto_cd

    .line 180
    :cond_b6
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaNextChapter;->chapterNumber(Lorg/json/JSONObject;)D

    move-result-wide v3

    .line 181
    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    move-result p1

    if-nez p1, :cond_cd

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-int p1, v3

    invoke-static {v5, v6}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-int v1, v3

    if-ne p1, v1, :cond_cd

    return v2

    .line 177
    :cond_cd
    :goto_cd
    add-int/lit8 v2, v2, 0x1

    goto :goto_ad

    .line 184
    :cond_d0
    const/4 p0, -0x1

    return p0
.end method

.method static lookupOnlineNext(Landroid/content/Context;Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaNextChapter$Lookup;
    .registers 16

    .line 56
    const/4 p0, 0x1

    const/4 v0, 0x0

    if-nez p1, :cond_a

    new-instance p1, Lde/telekom/epub/ui/manga/MangaNextChapter$Lookup;

    invoke-direct {p1, v0, p0}, Lde/telekom/epub/ui/manga/MangaNextChapter$Lookup;-><init>(Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;Z)V

    return-object p1

    .line 57
    :cond_a
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    .line 58
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaStore;->readLibraryInfo(Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;

    move-result-object v2

    .line 59
    if-nez v2, :cond_1a

    new-instance p1, Lde/telekom/epub/ui/manga/MangaNextChapter$Lookup;

    invoke-direct {p1, v0, p0}, Lde/telekom/epub/ui/manga/MangaNextChapter$Lookup;-><init>(Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;Z)V

    return-object p1

    .line 60
    :cond_1a
    iget-object v3, v2, Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;->sourceId:Ljava/lang/String;

    iget-object v4, v2, Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;->mangaId:Ljava/lang/String;

    invoke-static {v3, v4}, Lde/telekom/epub/ui/manga/RakuClient;->chapters(Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object v3

    .line 61
    invoke-virtual {v3}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->ok()Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_4b

    .line 62
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "next chapter list failed: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v3}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->message()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TOLINO_MANGA"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    new-instance p0, Lde/telekom/epub/ui/manga/MangaNextChapter$Lookup;

    invoke-direct {p0, v0, v5}, Lde/telekom/epub/ui/manga/MangaNextChapter$Lookup;-><init>(Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;Z)V

    return-object p0

    .line 65
    :cond_4b
    invoke-virtual {v3}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->arr()Lorg/json/JSONArray;

    move-result-object v3

    .line 66
    if-nez v3, :cond_57

    new-instance p0, Lde/telekom/epub/ui/manga/MangaNextChapter$Lookup;

    invoke-direct {p0, v0, v5}, Lde/telekom/epub/ui/manga/MangaNextChapter$Lookup;-><init>(Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;Z)V

    return-object p0

    .line 67
    :cond_57
    invoke-static {v3}, Lde/telekom/epub/ui/manga/MangaNextChapter;->sortChapters(Lorg/json/JSONArray;)Lorg/json/JSONArray;

    move-result-object v3

    .line 68
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v13

    .line 69
    invoke-static {v3, p1}, Lde/telekom/epub/ui/manga/MangaNextChapter;->findLocalIndex(Lorg/json/JSONArray;Ljava/io/File;)I

    move-result p1

    .line 70
    if-ltz p1, :cond_c7

    add-int/lit8 v12, p1, 0x1

    if-lt v12, v13, :cond_6a

    goto :goto_c7

    .line 71
    :cond_6a
    invoke-virtual {v3, v12}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    .line 72
    if-nez p1, :cond_76

    new-instance p1, Lde/telekom/epub/ui/manga/MangaNextChapter$Lookup;

    invoke-direct {p1, v0, p0}, Lde/telekom/epub/ui/manga/MangaNextChapter$Lookup;-><init>(Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;Z)V

    return-object p1

    .line 73
    :cond_76
    const-string v3, "id"

    const-string v4, ""

    invoke-static {p1, v3, v4}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 74
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_8e

    new-instance p1, Lde/telekom/epub/ui/manga/MangaNextChapter$Lookup;

    invoke-direct {p1, v0, p0}, Lde/telekom/epub/ui/manga/MangaNextChapter$Lookup;-><init>(Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;Z)V

    return-object p1

    .line 75
    :cond_8e
    invoke-static {p1, v12, v13}, Lde/telekom/epub/ui/manga/MangaNextChapter;->chapterTitle(Lorg/json/JSONObject;II)Ljava/lang/String;

    move-result-object v9

    .line 76
    iget-object v0, v2, Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;->title:Ljava/lang/String;

    if-eqz v0, :cond_9c

    iget-object v0, v2, Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 77
    :cond_9c
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_a8

    if-eqz v1, :cond_a8

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    .line 78
    :cond_a8
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_b2

    const-string v0, "Manga"

    move-object v7, v0

    goto :goto_b3

    :cond_b2
    move-object v7, v4

    .line 79
    :goto_b3
    new-instance v0, Lde/telekom/epub/ui/manga/MangaNextChapter$Lookup;

    new-instance v1, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;

    iget-object v5, v2, Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;->sourceId:Ljava/lang/String;

    iget-object v6, v2, Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;->mangaId:Ljava/lang/String;

    .line 80
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaNextChapter;->chapterNumber(Lorg/json/JSONObject;)D

    move-result-wide v10

    move-object v4, v1

    invoke-direct/range {v4 .. v13}, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DII)V

    invoke-direct {v0, v1, p0}, Lde/telekom/epub/ui/manga/MangaNextChapter$Lookup;-><init>(Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;Z)V

    .line 79
    return-object v0

    .line 70
    :cond_c7
    :goto_c7
    new-instance p1, Lde/telekom/epub/ui/manga/MangaNextChapter$Lookup;

    invoke-direct {p1, v0, p0}, Lde/telekom/epub/ui/manga/MangaNextChapter$Lookup;-><init>(Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;Z)V

    return-object p1
.end method

.method static matchesOnlineChapter(Ljava/io/File;Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;)Z
    .registers 12

    .line 85
    const/4 v0, 0x0

    if-eqz p0, :cond_73

    if-nez p1, :cond_6

    goto :goto_73

    .line 86
    :cond_6
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaNextChapter;->baseName(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 87
    iget-object v2, p1, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->chapterTitle:Ljava/lang/String;

    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaStore;->safeChapterName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_72

    iget-object v2, p1, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->chapterTitle:Ljava/lang/String;

    .line 88
    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaStore;->safeChapterName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_24

    goto :goto_72

    .line 91
    :cond_24
    iget-wide v4, p1, Lde/telekom/epub/ui/manga/MangaNextChapter$OnlineNext;->chapterNumber:D

    .line 92
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    move-result p1

    if-eqz p1, :cond_2d

    return v0

    .line 93
    :cond_2d
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaNextChapter;->rememberedChapterNumber(Ljava/io/File;)I

    move-result p0

    .line 94
    const-wide v6, 0x3f1a36e2eb1c432dL    # 1.0E-4

    if-lez p0, :cond_4e

    int-to-double v8, p0

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    sub-double v8, v4, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->abs(D)D

    move-result-wide v8

    cmpg-double p1, v8, v6

    if-ltz p1, :cond_4d

    .line 95
    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v8

    double-to-int p1, v8

    if-ne p1, p0, :cond_4e

    .line 96
    :cond_4d
    return v3

    .line 98
    :cond_4e
    invoke-static {v1}, Lde/telekom/epub/ui/manga/AniListSync;->parseFirstNumber(Ljava/lang/String;)D

    move-result-wide p0

    .line 99
    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v1

    if-nez v1, :cond_70

    sub-double v1, p0, v4

    invoke-static {v1, v2}, Ljava/lang/Math;->abs(D)D

    move-result-wide v1

    cmpg-double v8, v1, v6

    if-ltz v8, :cond_6e

    .line 100
    invoke-static {p0, p1}, Ljava/lang/Math;->floor(D)D

    move-result-wide p0

    double-to-int p0, p0

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-int p1, v1

    if-ne p0, p1, :cond_70

    :cond_6e
    const/4 v0, 0x1

    goto :goto_71

    :cond_70
    nop

    .line 99
    :goto_71
    return v0

    .line 89
    :cond_72
    :goto_72
    return v3

    .line 85
    :cond_73
    :goto_73
    return v0
.end method

.method private static rememberedChapterNumber(Ljava/io/File;)I
    .registers 8

    .line 189
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    .line 190
    invoke-static {v1}, Lde/telekom/epub/ui/manga/AniListStore;->chapterNumsFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    .line 191
    if-eqz v1, :cond_31

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_31

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-gtz v6, :cond_1c

    goto :goto_31

    .line 192
    :cond_1c
    invoke-static {v1}, Lde/telekom/epub/ui/manga/AniListStore;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 193
    if-nez v1, :cond_23

    return v0

    .line 194
    :cond_23
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 195
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_30
    .catchall {:try_start_1 .. :try_end_30} :catchall_32

    return p0

    .line 191
    :cond_31
    :goto_31
    return v0

    .line 196
    :catchall_32
    move-exception p0

    .line 197
    return v0
.end method

.method private static sortChapters(Lorg/json/JSONArray;)Lorg/json/JSONArray;
    .registers 5

    .line 104
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 105
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_7
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_19

    .line 106
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 107
    if-eqz v3, :cond_16

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 105
    :cond_16
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 109
    :cond_19
    new-instance p0, Lde/telekom/epub/ui/manga/MangaNextChapter$1;

    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaNextChapter$1;-><init>()V

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 137
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    .line 138
    nop

    :goto_27
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_37

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v1, v1, 0x1

    goto :goto_27

    .line 139
    :cond_37
    return-object p0
.end method
