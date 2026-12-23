.class final Lde/telekom/epub/ui/chess/ChessStore;
.super Ljava/lang/Object;
.source "ChessStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/chess/ChessStore$Entry;
    }
.end annotation


# static fields
.field private static final KEY_HISTORY:Ljava/lang/String; = "history"

.field static final MAX_ENTRIES:I = 0xc8

.field static final PREFS:Ljava/lang/String; = "tolino_chess"

.field private static final TAG:Ljava/lang/String; = "TOLINO_CHESS"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static addEntry(Landroid/content/Context;Lde/telekom/epub/ui/chess/ChessStore$Entry;)V
    .registers 4

    .line 105
    invoke-static {p0}, Lde/telekom/epub/ui/chess/ChessStore;->loadHistory(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v0

    .line 106
    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 107
    :goto_8
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/16 v1, 0xc8

    if-le p1, v1, :cond_1a

    .line 108
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_8

    .line 110
    :cond_1a
    invoke-static {p0, v0}, Lde/telekom/epub/ui/chess/ChessStore;->saveHistory(Landroid/content/Context;Ljava/util/ArrayList;)V

    .line 111
    return-void
.end method

.method static clearHistory(Landroid/content/Context;)V
    .registers 2

    .line 114
    invoke-static {p0}, Lde/telekom/epub/ui/chess/ChessStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "history"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 115
    return-void
.end method

.method static loadHistory(Landroid/content/Context;)Ljava/util/ArrayList;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/chess/ChessStore$Entry;",
            ">;"
        }
    .end annotation

    .line 60
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 62
    :try_start_5
    invoke-static {p0}, Lde/telekom/epub/ui/chess/ChessStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "history"

    const/4 v2, 0x0

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 63
    if-eqz p0, :cond_73

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_19

    goto :goto_73

    .line 64
    :cond_19
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 65
    const/4 p0, 0x0

    const/4 v2, 0x0

    :goto_20
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_72

    .line 66
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 67
    if-nez v3, :cond_2d

    goto :goto_6f

    .line 68
    :cond_2d
    new-instance v4, Lde/telekom/epub/ui/chess/ChessStore$Entry;

    invoke-direct {v4}, Lde/telekom/epub/ui/chess/ChessStore$Entry;-><init>()V

    .line 69
    const-string v5, "mode"

    const-string v6, "cpu"

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lde/telekom/epub/ui/chess/ChessStore$Entry;->mode:Ljava/lang/String;

    .line 70
    const-string v5, "difficulty"

    const-string v6, "med"

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lde/telekom/epub/ui/chess/ChessStore$Entry;->difficulty:Ljava/lang/String;

    .line 71
    const-string v5, "playerColor"

    const-string v6, "white"

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lde/telekom/epub/ui/chess/ChessStore$Entry;->playerColor:Ljava/lang/String;

    .line 72
    const-string v5, "result"

    const-string v6, "DRAW"

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lde/telekom/epub/ui/chess/ChessStore$Entry;->result:Ljava/lang/String;

    .line 73
    const-string v5, "moves"

    invoke-virtual {v3, v5, p0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    iput v5, v4, Lde/telekom/epub/ui/chess/ChessStore$Entry;->moves:I

    .line 74
    const-string v5, "time"

    const-wide/16 v6, 0x0

    invoke-virtual {v3, v5, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    iput-wide v5, v4, Lde/telekom/epub/ui/chess/ChessStore$Entry;->time:J

    .line 75
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_6f
    .catchall {:try_start_5 .. :try_end_6f} :catchall_74

    .line 65
    :goto_6f
    add-int/lit8 v2, v2, 0x1

    goto :goto_20

    .line 79
    :cond_72
    goto :goto_8d

    .line 63
    :cond_73
    :goto_73
    return-object v0

    .line 77
    :catchall_74
    move-exception p0

    .line 78
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "history read failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "TOLINO_CHESS"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    :goto_8d
    return-object v0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 56
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "tolino_chess"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static saveHistory(Landroid/content/Context;Ljava/util/ArrayList;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/chess/ChessStore$Entry;",
            ">;)V"
        }
    .end annotation

    .line 85
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 86
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/16 v2, 0xc8

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 87
    const/4 v2, 0x0

    :goto_10
    if-ge v2, v1, :cond_69

    .line 88
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/chess/ChessStore$Entry;

    .line 89
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 90
    const-string v5, "mode"

    iget-object v6, v3, Lde/telekom/epub/ui/chess/ChessStore$Entry;->mode:Ljava/lang/String;

    if-nez v6, :cond_26

    const-string v6, "cpu"

    goto :goto_28

    :cond_26
    iget-object v6, v3, Lde/telekom/epub/ui/chess/ChessStore$Entry;->mode:Ljava/lang/String;

    :goto_28
    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 91
    const-string v5, "difficulty"

    iget-object v6, v3, Lde/telekom/epub/ui/chess/ChessStore$Entry;->difficulty:Ljava/lang/String;

    if-nez v6, :cond_34

    const-string v6, "med"

    goto :goto_36

    :cond_34
    iget-object v6, v3, Lde/telekom/epub/ui/chess/ChessStore$Entry;->difficulty:Ljava/lang/String;

    :goto_36
    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 92
    const-string v5, "playerColor"

    iget-object v6, v3, Lde/telekom/epub/ui/chess/ChessStore$Entry;->playerColor:Ljava/lang/String;

    if-nez v6, :cond_42

    const-string v6, ""

    goto :goto_44

    :cond_42
    iget-object v6, v3, Lde/telekom/epub/ui/chess/ChessStore$Entry;->playerColor:Ljava/lang/String;

    :goto_44
    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 93
    const-string v5, "result"

    iget-object v6, v3, Lde/telekom/epub/ui/chess/ChessStore$Entry;->result:Ljava/lang/String;

    if-nez v6, :cond_50

    const-string v6, "DRAW"

    goto :goto_52

    :cond_50
    iget-object v6, v3, Lde/telekom/epub/ui/chess/ChessStore$Entry;->result:Ljava/lang/String;

    :goto_52
    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 94
    const-string v5, "moves"

    iget v6, v3, Lde/telekom/epub/ui/chess/ChessStore$Entry;->moves:I

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 95
    const-string v5, "time"

    iget-wide v6, v3, Lde/telekom/epub/ui/chess/ChessStore$Entry;->time:J

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 96
    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 87
    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    .line 98
    :cond_69
    invoke-static {p0}, Lde/telekom/epub/ui/chess/ChessStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "history"

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_7e
    .catchall {:try_start_0 .. :try_end_7e} :catchall_7f

    .line 101
    goto :goto_98

    .line 99
    :catchall_7f
    move-exception p0

    .line 100
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "history save failed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TOLINO_CHESS"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 102
    :goto_98
    return-void
.end method

.method static stamp(J)Ljava/lang/String;
    .registers 6

    .line 118
    const-wide/16 v0, 0x0

    const-string v2, ""

    cmp-long v3, p0, v0

    if-gtz v3, :cond_9

    return-object v2

    .line 120
    :cond_9
    :try_start_9
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd HH:mm"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0
    :try_end_1b
    .catchall {:try_start_9 .. :try_end_1b} :catchall_1c

    return-object p0

    .line 121
    :catchall_1c
    move-exception p0

    .line 122
    return-object v2
.end method
