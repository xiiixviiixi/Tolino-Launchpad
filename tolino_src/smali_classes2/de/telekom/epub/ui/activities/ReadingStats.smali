.class public final Lde/telekom/epub/ui/activities/ReadingStats;
.super Ljava/lang/Object;
.source "ReadingStats.java"


# static fields
.field private static final DAY_FORMAT:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/text/SimpleDateFormat;",
            ">;"
        }
    .end annotation
.end field

.field public static final GOAL_MIN:I = 0x1e

.field private static final MAX_SESSION_MS:J = 0xdbba00L

.field private static final PREFS:Ljava/lang/String; = "tolino_home_stats"

.field private static final SESSION:Ljava/lang/String; = "session_start"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 17
    new-instance v0, Lde/telekom/epub/ui/activities/ReadingStats$1;

    invoke-direct {v0}, Lde/telekom/epub/ui/activities/ReadingStats$1;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/activities/ReadingStats;->DAY_FORMAT:Ljava/lang/ThreadLocal;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static beginSession(Landroid/content/Context;)V
    .registers 4

    .line 33
    :try_start_0
    const-string v0, "tolino_home_stats"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 34
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "session_start"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-interface {p0, v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_19

    .line 37
    goto :goto_1a

    .line 35
    :catchall_19
    move-exception p0

    .line 38
    :goto_1a
    return-void
.end method

.method private static dayKey(J)Ljava/lang/String;
    .registers 5

    .line 28
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "d_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/ui/activities/ReadingStats;->DAY_FORMAT:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/text/SimpleDateFormat;

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static endSession(Landroid/content/Context;)V
    .registers 13

    .line 42
    const-string v0, "session_start"

    :try_start_2
    const-string v1, "tolino_home_stats"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 43
    const-wide/16 v3, 0x0

    invoke-interface {p0, v0, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v5

    .line 44
    cmp-long v1, v5, v3

    if-gtz v1, :cond_14

    return-void

    .line 45
    :cond_14
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 46
    sub-long v5, v7, v5

    .line 47
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 48
    cmp-long v9, v5, v3

    if-lez v9, :cond_3b

    const-wide/32 v9, 0xdbba00

    cmp-long v11, v5, v9

    if-gez v11, :cond_3b

    .line 49
    const-wide/16 v9, 0x3e8

    div-long/2addr v5, v9

    long-to-int v6, v5

    .line 50
    if-lez v6, :cond_3b

    .line 51
    invoke-static {v7, v8}, Lde/telekom/epub/ui/activities/ReadingStats;->dayKey(J)Ljava/lang/String;

    move-result-object v5

    .line 52
    invoke-interface {p0, v5, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    add-int/2addr p0, v6

    invoke-interface {v1, v5, p0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 55
    :cond_3b
    invoke-interface {v1, v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_42
    .catchall {:try_start_2 .. :try_end_42} :catchall_43

    .line 58
    goto :goto_44

    .line 56
    :catchall_43
    move-exception p0

    .line 59
    :goto_44
    return-void
.end method

.method public static streakDays(Landroid/content/Context;)I
    .registers 9

    .line 87
    const-string v0, "tolino_home_stats"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 88
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 89
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 90
    nop

    .line 91
    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_12
    const/16 v6, 0x190

    if-ge v4, v6, :cond_35

    .line 92
    invoke-virtual {v0, v2, v3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 93
    const/4 v6, 0x6

    neg-int v7, v4

    invoke-virtual {v0, v6, v7}, Ljava/util/Calendar;->add(II)V

    .line 94
    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v6

    invoke-static {v6, v7}, Lde/telekom/epub/ui/activities/ReadingStats;->dayKey(J)Ljava/lang/String;

    move-result-object v6

    invoke-interface {p0, v6, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    .line 95
    if-lez v6, :cond_2f

    .line 96
    add-int/lit8 v5, v5, 0x1

    goto :goto_32

    .line 97
    :cond_2f
    if-lez v4, :cond_32

    .line 98
    goto :goto_35

    .line 91
    :cond_32
    :goto_32
    add-int/lit8 v4, v4, 0x1

    goto :goto_12

    .line 101
    :cond_35
    :goto_35
    return v5
.end method

.method public static todaySeconds(Landroid/content/Context;)I
    .registers 5

    .line 62
    const-string v0, "tolino_home_stats"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 63
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Lde/telekom/epub/ui/activities/ReadingStats;->dayKey(J)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    .line 62
    return p0
.end method

.method public static weekSeconds(Landroid/content/Context;)[I
    .registers 10

    .line 67
    const/4 v0, 0x7

    new-array v0, v0, [I

    .line 68
    const-string v1, "tolino_home_stats"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 69
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 70
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 71
    const/4 v5, 0x6

    const/4 v6, 0x6

    :goto_14
    if-ltz v6, :cond_30

    .line 72
    invoke-virtual {v1, v3, v4}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 73
    rsub-int/lit8 v7, v6, 0x6

    neg-int v7, v7

    invoke-virtual {v1, v5, v7}, Ljava/util/Calendar;->add(II)V

    .line 74
    invoke-virtual {v1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v7

    invoke-static {v7, v8}, Lde/telekom/epub/ui/activities/ReadingStats;->dayKey(J)Ljava/lang/String;

    move-result-object v7

    invoke-interface {p0, v7, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    aput v7, v0, v6

    .line 71
    add-int/lit8 v6, v6, -0x1

    goto :goto_14

    .line 76
    :cond_30
    return-object v0
.end method

.method public static weekTotal(Landroid/content/Context;)J
    .registers 6

    .line 80
    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReadingStats;->weekSeconds(Landroid/content/Context;)[I

    move-result-object p0

    .line 81
    nop

    .line 82
    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    :goto_8
    const/4 v3, 0x7

    if-ge v2, v3, :cond_12

    aget v3, p0, v2

    int-to-long v3, v3

    add-long/2addr v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 83
    :cond_12
    return-wide v0
.end method
