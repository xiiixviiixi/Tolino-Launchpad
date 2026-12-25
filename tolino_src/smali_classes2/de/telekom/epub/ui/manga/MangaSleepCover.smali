.class public final Lde/telekom/epub/ui/manga/MangaSleepCover;
.super Ljava/lang/Object;
.source "MangaSleepCover.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/manga/MangaSleepCover$LastManga;
    }
.end annotation


# static fields
.field private static final MAX_H:I = 0x400

.field private static final MAX_W:I = 0x300

.field private static final PREFIX:Ljava/lang/String; = "manga:"

.field private static final PREFS:Ljava/lang/String; = "tolino_manga"

.field private static final TAG:Ljava/lang/String; = "TOLINO_MANGA_SLEEP"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static bookLastReadDate()J
    .registers 10

    .line 158
    const-wide/16 v0, 0x0

    :try_start_2
    const-string v2, "de.telekom.epub.persistence.db.DbHelper"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 159
    const-string v3, "getInstance"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v5, v4, [Ljava/lang/Object;

    const/4 v6, 0x0

    invoke-virtual {v3, v6, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 160
    const-string v5, "getDeliverableOfLastReading"

    const/4 v6, 0x2

    new-array v7, v6, [Ljava/lang/Class;

    sget-object v8, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v8, v7, v4

    sget-object v8, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v9, 0x1

    aput-object v8, v7, v9

    invoke-virtual {v2, v5, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v5, v6, [Ljava/lang/Object;

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v6, v5, v4

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v6, v5, v9

    .line 161
    invoke-virtual {v2, v3, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 162
    if-nez v2, :cond_3b

    return-wide v0

    .line 163
    :cond_3b
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v5, "getLastReadDate"

    new-array v6, v4, [Ljava/lang/Class;

    invoke-virtual {v3, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 164
    instance-of v3, v2, Ljava/lang/Long;

    if-eqz v3, :cond_57

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v0
    :try_end_57
    .catchall {:try_start_2 .. :try_end_57} :catchall_58

    :cond_57
    return-wide v0

    .line 165
    :catchall_58
    move-exception v2

    .line 166
    return-wide v0
.end method

.method private static coverMarker(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 11

    .line 134
    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 135
    :cond_4
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 136
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    const-string v3, "manga:"

    if-eqz v2, :cond_b0

    .line 137
    new-instance v2, Lde/telekom/epub/ui/manga/MangaStore$Series;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x1

    invoke-direct {v2, p1, v1, v4}, Lde/telekom/epub/ui/manga/MangaStore$Series;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 138
    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaStore;->seriesCoverFile(Lde/telekom/epub/ui/manga/MangaStore$Series;)Ljava/io/File;

    move-result-object v1

    .line 139
    const-string v4, "|"

    if-eqz v1, :cond_4f

    .line 140
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "|l|"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 142
    :cond_4f
    invoke-static {p0, v2}, Lde/telekom/epub/ui/manga/MangaStore;->coverFile(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)Ljava/io/File;

    move-result-object v1

    .line 143
    if-eqz v1, :cond_91

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_91

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v2, v5, v7

    if-lez v2, :cond_91

    .line 144
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "|c|"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 146
    :cond_91
    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaStore;->loadSeries(Landroid/content/Context;Ljava/lang/String;)Lde/telekom/epub/ui/manga/MangaStore$Series;

    move-result-object p0

    if-nez p0, :cond_98

    return-object v0

    .line 147
    :cond_98
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "|x"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 149
    :cond_b0
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_d5

    .line 150
    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaStore;->loadSeries(Landroid/content/Context;Ljava/lang/String;)Lde/telekom/epub/ui/manga/MangaStore$Series;

    move-result-object p0

    if-nez p0, :cond_bd

    return-object v0

    .line 151
    :cond_bd
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "|f"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 153
    :cond_d5
    return-object v0
.end method

.method private static lastManga(Landroid/content/Context;)Lde/telekom/epub/ui/manga/MangaSleepCover$LastManga;
    .registers 14

    .line 110
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 111
    const-string v1, "tolino_manga"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 112
    nop

    .line 113
    nop

    .line 114
    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    move-object v5, v2

    move-wide v6, v3

    :cond_1e
    :goto_1e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 115
    if-eqz v8, :cond_1e

    const-string v9, "opened:"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_35

    goto :goto_1e

    .line 118
    :cond_35
    :try_start_35
    invoke-interface {v0, v8, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v10
    :try_end_39
    .catchall {:try_start_35 .. :try_end_39} :catchall_49

    .line 121
    nop

    .line 122
    cmp-long v12, v10, v6

    if-lez v12, :cond_48

    .line 123
    nop

    .line 124
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v8, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    move-wide v6, v10

    .line 126
    :cond_48
    goto :goto_1e

    .line 119
    :catchall_49
    move-exception v8

    .line 120
    goto :goto_1e

    .line 127
    :cond_4b
    if-eqz v5, :cond_5f

    cmp-long v0, v6, v3

    if-gtz v0, :cond_52

    goto :goto_5f

    .line 128
    :cond_52
    invoke-static {p0, v5}, Lde/telekom/epub/ui/manga/MangaSleepCover;->coverMarker(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 129
    if-nez p0, :cond_59

    return-object v2

    .line 130
    :cond_59
    new-instance v0, Lde/telekom/epub/ui/manga/MangaSleepCover$LastManga;

    invoke-direct {v0, v5, v6, v7, p0}, Lde/telekom/epub/ui/manga/MangaSleepCover$LastManga;-><init>(Ljava/lang/String;JLjava/lang/String;)V

    return-object v0

    .line 127
    :cond_5f
    :goto_5f
    return-object v2
.end method

.method private static lastReadMode()Z
    .registers 5

    .line 181
    invoke-static {}, Lde/telekom/epub/ui/manga/MangaSleepCover;->prefsManager()Ljava/lang/Object;

    move-result-object v0

    .line 182
    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 184
    :cond_8
    :try_start_8
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getPrefSleepScreenSetting"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 185
    instance-of v2, v0, Ljava/lang/Integer;

    if-eqz v2, :cond_28

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_24
    .catchall {:try_start_8 .. :try_end_24} :catchall_29

    const/4 v2, 0x1

    if-ne v0, v2, :cond_28

    const/4 v1, 0x1

    :cond_28
    return v1

    .line 186
    :catchall_29
    move-exception v0

    .line 187
    return v1
.end method

.method public static loadSleepCover(Landroid/content/Context;I)Landroid/graphics/Bitmap;
    .registers 14

    .line 37
    const/4 v0, 0x0

    if-eqz p0, :cond_73

    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaSettings;->sleepCover(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_a

    goto :goto_73

    .line 39
    :cond_a
    :try_start_a
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaSleepCover;->lastManga(Landroid/content/Context;)Lde/telekom/epub/ui/manga/MangaSleepCover$LastManga;

    move-result-object v1

    .line 40
    if-eqz v1, :cond_58

    iget-wide v2, v1, Lde/telekom/epub/ui/manga/MangaSleepCover$LastManga;->time:J

    invoke-static {}, Lde/telekom/epub/ui/manga/MangaSleepCover;->bookLastReadDate()J

    move-result-wide v4

    cmp-long v6, v2, v4

    if-gtz v6, :cond_1b

    goto :goto_58

    .line 41
    :cond_1b
    iget-object v2, v1, Lde/telekom/epub/ui/manga/MangaSleepCover$LastManga;->seriesId:Ljava/lang/String;

    const/16 v3, 0x300

    const/16 v4, 0x400

    invoke-static {p0, v2, v3, v4}, Lde/telekom/epub/ui/manga/MangaStore;->sleepCoverBitmap(Landroid/content/Context;Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_25
    .catchall {:try_start_a .. :try_end_25} :catchall_59

    .line 42
    if-nez p0, :cond_28

    return-object v0

    .line 43
    :cond_28
    const/16 v2, 0x9

    if-ne p1, v2, :cond_52

    .line 44
    nop

    .line 46
    :try_start_2d
    new-instance v10, Landroid/graphics/Matrix;

    invoke-direct {v10}, Landroid/graphics/Matrix;-><init>()V

    .line 47
    const/high16 p1, 0x43340000    # 180.0f

    invoke-virtual {v10, p1}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 48
    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    const/4 v11, 0x1

    move-object v5, p0

    invoke-static/range {v5 .. v11}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_47
    .catchall {:try_start_2d .. :try_end_47} :catchall_48

    .line 49
    goto :goto_4a

    :catchall_48
    move-exception p1

    move-object p1, v0

    .line 50
    :goto_4a
    if-eqz p1, :cond_52

    if-eq p1, p0, :cond_52

    .line 51
    :try_start_4e
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    .line 52
    move-object p0, p1

    .line 55
    :cond_52
    iget-object p1, v1, Lde/telekom/epub/ui/manga/MangaSleepCover$LastManga;->marker:Ljava/lang/String;

    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaSleepCover;->setStoredKey(Ljava/lang/String;)V
    :try_end_57
    .catchall {:try_start_4e .. :try_end_57} :catchall_59

    .line 56
    return-object p0

    .line 40
    :cond_58
    :goto_58
    return-object v0

    .line 57
    :catchall_59
    move-exception p0

    .line 58
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "manga sleep cover failed: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TOLINO_MANGA_SLEEP"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    return-object v0

    .line 37
    :cond_73
    :goto_73
    return-object v0
.end method

.method public static needRegenerate(Landroid/content/Context;)I
    .registers 10

    .line 68
    const/4 v0, -0x1

    if-nez p0, :cond_4

    return v0

    .line 70
    :cond_4
    :try_start_4
    invoke-static {}, Lde/telekom/epub/ui/manga/MangaSleepCover;->storedKey()Ljava/lang/String;

    move-result-object v1

    .line 71
    const/4 v2, 0x1

    if-eqz v1, :cond_15

    const-string v3, "manga:"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_15

    const/4 v3, 0x1

    goto :goto_16

    :cond_15
    const/4 v3, 0x0

    .line 72
    :goto_16
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaSettings;->sleepCover(Landroid/content/Context;)Z

    move-result v4

    if-nez v4, :cond_20

    if-eqz v3, :cond_1f

    const/4 v0, 0x1

    :cond_1f
    return v0

    .line 73
    :cond_20
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaSleepCover;->lastManga(Landroid/content/Context;)Lde/telekom/epub/ui/manga/MangaSleepCover$LastManga;

    move-result-object p0

    .line 74
    if-eqz p0, :cond_38

    iget-wide v4, p0, Lde/telekom/epub/ui/manga/MangaSleepCover$LastManga;->time:J

    invoke-static {}, Lde/telekom/epub/ui/manga/MangaSleepCover;->bookLastReadDate()J

    move-result-wide v6

    cmp-long v8, v4, v6

    if-lez v8, :cond_38

    .line 75
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaSleepCover$LastManga;->marker:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_36
    .catchall {:try_start_4 .. :try_end_36} :catchall_3c

    xor-int/2addr p0, v2

    return p0

    .line 77
    :cond_38
    if-eqz v3, :cond_3b

    return v2

    .line 78
    :cond_3b
    return v0

    .line 79
    :catchall_3c
    move-exception p0

    .line 80
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "manga sleep check failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "TOLINO_MANGA_SLEEP"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 81
    return v0
.end method

.method public static onMangaRead(Landroid/content/Context;)V
    .registers 2

    .line 87
    if-nez p0, :cond_3

    return-void

    .line 88
    :cond_3
    invoke-static {}, Lde/telekom/epub/ui/manga/MangaSleepCover;->lastReadMode()Z

    move-result v0

    if-nez v0, :cond_a

    return-void

    .line 89
    :cond_a
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaSettings;->sleepCover(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_11

    return-void

    .line 90
    :cond_11
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaSleepCover;->triggerRegenerate(Landroid/content/Context;)V

    .line 91
    return-void
.end method

.method public static onSettingChanged(Landroid/content/Context;)V
    .registers 2

    .line 95
    if-eqz p0, :cond_d

    invoke-static {}, Lde/telekom/epub/ui/manga/MangaSleepCover;->lastReadMode()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_d

    .line 96
    :cond_9
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaSleepCover;->triggerRegenerate(Landroid/content/Context;)V

    .line 97
    return-void

    .line 95
    :cond_d
    :goto_d
    return-void
.end method

.method private static prefsManager()Ljava/lang/Object;
    .registers 5

    .line 172
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "de.telekom.epub.application.ApplicationPreferencesManager"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 174
    const-string v2, "getInstance"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_16
    .catchall {:try_start_1 .. :try_end_16} :catchall_17

    return-object v0

    .line 175
    :catchall_17
    move-exception v1

    .line 176
    return-object v0
.end method

.method private static setStoredKey(Ljava/lang/String;)V
    .registers 8

    .line 204
    invoke-static {}, Lde/telekom/epub/ui/manga/MangaSleepCover;->prefsManager()Ljava/lang/Object;

    move-result-object v0

    .line 205
    if-nez v0, :cond_7

    return-void

    .line 207
    :cond_7
    :try_start_7
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "setPrefSleepScreenSettingLastLastReadBook"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    .line 208
    if-nez p0, :cond_1f

    const-string p0, ""

    :cond_1f
    aput-object p0, v2, v6

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_24
    .catchall {:try_start_7 .. :try_end_24} :catchall_25

    .line 211
    goto :goto_3e

    .line 209
    :catchall_25
    move-exception p0

    .line 210
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "store sleep key failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "TOLINO_MANGA_SLEEP"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    :goto_3e
    return-void
.end method

.method private static storedKey()Ljava/lang/String;
    .registers 6

    .line 192
    invoke-static {}, Lde/telekom/epub/ui/manga/MangaSleepCover;->prefsManager()Ljava/lang/Object;

    move-result-object v0

    .line 193
    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    .line 195
    :cond_8
    :try_start_8
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getPrefSleepScreenSettingLastLastReadBook"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    .line 196
    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v4, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 197
    instance-of v2, v0, Ljava/lang/String;

    if-eqz v2, :cond_22

    check-cast v0, Ljava/lang/String;
    :try_end_21
    .catchall {:try_start_8 .. :try_end_21} :catchall_23

    move-object v1, v0

    :cond_22
    return-object v1

    .line 198
    :catchall_23
    move-exception v0

    .line 199
    return-object v1
.end method

.method private static triggerRegenerate(Landroid/content/Context;)V
    .registers 7

    .line 101
    :try_start_0
    const-string v0, "de.telekom.epub.ui.utils.SleepscreenUtil"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 102
    const-string v1, "onSleepScreenChanged"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/content/Context;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    .line 103
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    aput-object p0, v1, v5

    const/4 p0, 0x0

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_20
    .catchall {:try_start_0 .. :try_end_20} :catchall_21

    .line 106
    goto :goto_3a

    .line 104
    :catchall_21
    move-exception p0

    .line 105
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sleep screen refresh failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "TOLINO_MANGA_SLEEP"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 107
    :goto_3a
    return-void
.end method
