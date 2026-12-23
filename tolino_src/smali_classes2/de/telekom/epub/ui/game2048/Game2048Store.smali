.class final Lde/telekom/epub/ui/game2048/Game2048Store;
.super Ljava/lang/Object;
.source "Game2048Store.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/game2048/Game2048Store$State;
    }
.end annotation


# static fields
.field private static final KEY_BEAT:Ljava/lang/String; = "beatBest"

.field private static final KEY_BEST:Ljava/lang/String; = "bestScore"

.field private static final KEY_BOARD:Ljava/lang/String; = "board"

.field private static final KEY_HAS_PREV:Ljava/lang/String; = "hasPrevious"

.field private static final KEY_MOVES:Ljava/lang/String; = "moves"

.field private static final KEY_PREV_BOARD:Ljava/lang/String; = "previousBoard"

.field private static final KEY_PREV_SCORE:Ljava/lang/String; = "previousScore"

.field private static final KEY_SCORE:Ljava/lang/String; = "score"

.field private static final KEY_WON:Ljava/lang/String; = "hasWon"

.field static final PREFS:Ljava/lang/String; = "tolino_game2048"

.field private static final TAG:Ljava/lang/String; = "TOLINO_2048"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static join([I)Ljava/lang/String;
    .registers 4

    .line 84
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 85
    if-eqz p0, :cond_1a

    .line 86
    const/4 v1, 0x0

    :goto_8
    array-length v2, p0

    if-ge v1, v2, :cond_1a

    .line 87
    if-lez v1, :cond_12

    const/16 v2, 0x2c

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 88
    :cond_12
    aget v2, p0, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 86
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 91
    :cond_1a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static load(Landroid/content/Context;)Lde/telekom/epub/ui/game2048/Game2048Store$State;
    .registers 6

    .line 40
    new-instance v0, Lde/telekom/epub/ui/game2048/Game2048Store$State;

    invoke-direct {v0}, Lde/telekom/epub/ui/game2048/Game2048Store$State;-><init>()V

    .line 42
    const/4 v1, 0x0

    :try_start_6
    invoke-static {p0}, Lde/telekom/epub/ui/game2048/Game2048Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 43
    const-string v2, "bestScore"

    const/4 v3, 0x0

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v0, Lde/telekom/epub/ui/game2048/Game2048Store$State;->best:I

    .line 44
    const-string v2, "score"

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v0, Lde/telekom/epub/ui/game2048/Game2048Store$State;->score:I

    .line 45
    const-string v2, "previousScore"

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v0, Lde/telekom/epub/ui/game2048/Game2048Store$State;->prevScore:I

    .line 46
    const-string v2, "hasPrevious"

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, v0, Lde/telekom/epub/ui/game2048/Game2048Store$State;->hasPrev:Z

    .line 47
    const-string v2, "hasWon"

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, v0, Lde/telekom/epub/ui/game2048/Game2048Store$State;->hasWon:Z

    .line 48
    const-string v2, "beatBest"

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, v0, Lde/telekom/epub/ui/game2048/Game2048Store$State;->beatBest:Z

    .line 49
    const-string v2, "moves"

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v0, Lde/telekom/epub/ui/game2048/Game2048Store$State;->moves:I

    .line 50
    const-string v2, "board"

    invoke-interface {p0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lde/telekom/epub/ui/game2048/Game2048Store;->parseInts(Ljava/lang/String;)[I

    move-result-object v2

    .line 51
    invoke-static {v2}, Lde/telekom/epub/ui/game2048/Game2048Engine;->isValidBoard([I)Z

    move-result v4

    if-eqz v4, :cond_64

    goto :goto_65

    :cond_64
    move-object v2, v1

    :goto_65
    iput-object v2, v0, Lde/telekom/epub/ui/game2048/Game2048Store$State;->board:[I

    .line 52
    const-string v2, "previousBoard"

    invoke-interface {p0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/telekom/epub/ui/game2048/Game2048Store;->parseInts(Ljava/lang/String;)[I

    move-result-object p0

    .line 53
    invoke-static {p0}, Lde/telekom/epub/ui/game2048/Game2048Engine;->isValidBoard([I)Z

    move-result v2

    if-eqz v2, :cond_7a

    .line 54
    iput-object p0, v0, Lde/telekom/epub/ui/game2048/Game2048Store$State;->prevBoard:[I

    goto :goto_7c

    .line 56
    :cond_7a
    iput-boolean v3, v0, Lde/telekom/epub/ui/game2048/Game2048Store$State;->hasPrev:Z
    :try_end_7c
    .catchall {:try_start_6 .. :try_end_7c} :catchall_7d

    .line 61
    :goto_7c
    goto :goto_98

    .line 58
    :catchall_7d
    move-exception p0

    .line 59
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "load failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "TOLINO_2048"

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    iput-object v1, v0, Lde/telekom/epub/ui/game2048/Game2048Store$State;->board:[I

    .line 62
    :goto_98
    return-object v0
.end method

.method private static parseInts(Ljava/lang/String;)[I
    .registers 6

    .line 95
    const/4 v0, 0x0

    if-eqz p0, :cond_2e

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_a

    goto :goto_2e

    .line 96
    :cond_a
    const-string v1, ","

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 97
    array-length v1, p0

    const/16 v2, 0x10

    if-eq v1, v2, :cond_16

    return-object v0

    .line 98
    :cond_16
    new-array v1, v2, [I

    .line 100
    const/4 v3, 0x0

    :goto_19
    if-ge v3, v2, :cond_2c

    .line 101
    :try_start_1b
    aget-object v4, p0, v3

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    aput v4, v1, v3
    :try_end_27
    .catchall {:try_start_1b .. :try_end_27} :catchall_2a

    .line 100
    add-int/lit8 v3, v3, 0x1

    goto :goto_19

    .line 103
    :catchall_2a
    move-exception p0

    .line 104
    return-object v0

    .line 105
    :cond_2c
    nop

    .line 106
    return-object v1

    .line 95
    :cond_2e
    :goto_2e
    return-object v0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 36
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "tolino_game2048"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static save(Landroid/content/Context;Lde/telekom/epub/ui/game2048/Game2048Store$State;)V
    .registers 4

    .line 67
    :try_start_0
    invoke-static {p0}, Lde/telekom/epub/ui/game2048/Game2048Store;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 68
    const-string v0, "board"

    iget-object v1, p1, Lde/telekom/epub/ui/game2048/Game2048Store$State;->board:[I

    invoke-static {v1}, Lde/telekom/epub/ui/game2048/Game2048Store;->join([I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 69
    const-string v0, "score"

    iget v1, p1, Lde/telekom/epub/ui/game2048/Game2048Store$State;->score:I

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 70
    const-string v0, "previousBoard"

    iget-object v1, p1, Lde/telekom/epub/ui/game2048/Game2048Store$State;->prevBoard:[I

    invoke-static {v1}, Lde/telekom/epub/ui/game2048/Game2048Store;->join([I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 71
    const-string v0, "previousScore"

    iget v1, p1, Lde/telekom/epub/ui/game2048/Game2048Store$State;->prevScore:I

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 72
    const-string v0, "hasPrevious"

    iget-boolean v1, p1, Lde/telekom/epub/ui/game2048/Game2048Store$State;->hasPrev:Z

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 73
    const-string v0, "bestScore"

    iget v1, p1, Lde/telekom/epub/ui/game2048/Game2048Store$State;->best:I

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 74
    const-string v0, "hasWon"

    iget-boolean v1, p1, Lde/telekom/epub/ui/game2048/Game2048Store$State;->hasWon:Z

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 75
    const-string v0, "beatBest"

    iget-boolean v1, p1, Lde/telekom/epub/ui/game2048/Game2048Store$State;->beatBest:Z

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 76
    const-string v0, "moves"

    iget p1, p1, Lde/telekom/epub/ui/game2048/Game2048Store$State;->moves:I

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 77
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_52
    .catchall {:try_start_0 .. :try_end_52} :catchall_53

    .line 80
    goto :goto_6c

    .line 78
    :catchall_53
    move-exception p0

    .line 79
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "save failed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TOLINO_2048"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 81
    :goto_6c
    return-void
.end method
