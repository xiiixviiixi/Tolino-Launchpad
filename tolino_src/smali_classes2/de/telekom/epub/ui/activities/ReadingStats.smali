.class public final Lde/telekom/epub/ui/activities/ReadingStats;
.super Ljava/lang/Object;
.source "ReadingStats.java"


# static fields
.field public static final GOAL_MIN:I = 0x1e

.field private static final MAX_SESSION_MS:J = 0xdbba00L

.field private static final PREFS:Ljava/lang/String; = "tolino_home_stats"

.field private static final SESSION:Ljava/lang/String; = "session_start"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static beginSession(Landroid/content/Context;)V
    .registers 4

    .line 25
    :try_start_0
    const-string v0, "tolino_home_stats"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 26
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

    .line 29
    goto :goto_1a

    .line 27
    :catchall_19
    move-exception p0

    .line 30
    :goto_1a
    return-void
.end method

.method private static dayKey(J)Ljava/lang/String;
    .registers 6

    .line 20
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "d_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyyMMdd"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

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

    .line 34
    const-string v0, "session_start"

    :try_start_2
    const-string v1, "tolino_home_stats"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 35
    const-wide/16 v3, 0x0

    invoke-interface {p0, v0, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v5

    .line 36
    cmp-long v1, v5, v3

    if-gtz v1, :cond_14

    return-void

    .line 37
    :cond_14
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 38
    sub-long v5, v7, v5

    .line 39
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 40
    cmp-long v9, v5, v3

    if-lez v9, :cond_3b

    const-wide/32 v9, 0xdbba00

    cmp-long v11, v5, v9

    if-gez v11, :cond_3b

    .line 41
    const-wide/16 v9, 0x3e8

    div-long/2addr v5, v9

    long-to-int v6, v5

    .line 42
    if-lez v6, :cond_3b

    .line 43
    invoke-static {v7, v8}, Lde/telekom/epub/ui/activities/ReadingStats;->dayKey(J)Ljava/lang/String;

    move-result-object v5

    .line 44
    invoke-interface {p0, v5, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    add-int/2addr p0, v6

    invoke-interface {v1, v5, p0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 47
    :cond_3b
    invoke-interface {v1, v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_42
    .catchall {:try_start_2 .. :try_end_42} :catchall_43

    .line 50
    goto :goto_44

    .line 48
    :catchall_43
    move-exception p0

    .line 51
    :goto_44
    return-void
.end method

.method public static streakDays(Landroid/content/Context;)I
    .registers 9

    .line 79
    const-string v0, "tolino_home_stats"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 80
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 81
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 82
    nop

    .line 83
    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_12
    const/16 v6, 0x190

    if-ge v4, v6, :cond_35

    .line 84
    invoke-virtual {v0, v2, v3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 85
    const/4 v6, 0x6

    neg-int v7, v4

    invoke-virtual {v0, v6, v7}, Ljava/util/Calendar;->add(II)V

    .line 86
    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v6

    invoke-static {v6, v7}, Lde/telekom/epub/ui/activities/ReadingStats;->dayKey(J)Ljava/lang/String;

    move-result-object v6

    invoke-interface {p0, v6, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    .line 87
    if-lez v6, :cond_2f

    .line 88
    add-int/lit8 v5, v5, 0x1

    goto :goto_32

    .line 89
    :cond_2f
    if-lez v4, :cond_32

    .line 90
    goto :goto_35

    .line 83
    :cond_32
    :goto_32
    add-int/lit8 v4, v4, 0x1

    goto :goto_12

    .line 93
    :cond_35
    :goto_35
    return v5
.end method

.method public static todaySeconds(Landroid/content/Context;)I
    .registers 5

    .line 54
    const-string v0, "tolino_home_stats"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 55
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Lde/telekom/epub/ui/activities/ReadingStats;->dayKey(J)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    .line 54
    return p0
.end method

.method public static weekSeconds(Landroid/content/Context;)[I
    .registers 10

    .line 59
    const/4 v0, 0x7

    new-array v0, v0, [I

    .line 60
    const-string v1, "tolino_home_stats"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 61
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 62
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 63
    const/4 v5, 0x6

    const/4 v6, 0x6

    :goto_14
    if-ltz v6, :cond_30

    .line 64
    invoke-virtual {v1, v3, v4}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 65
    rsub-int/lit8 v7, v6, 0x6

    neg-int v7, v7

    invoke-virtual {v1, v5, v7}, Ljava/util/Calendar;->add(II)V

    .line 66
    invoke-virtual {v1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v7

    invoke-static {v7, v8}, Lde/telekom/epub/ui/activities/ReadingStats;->dayKey(J)Ljava/lang/String;

    move-result-object v7

    invoke-interface {p0, v7, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    aput v7, v0, v6

    .line 63
    add-int/lit8 v6, v6, -0x1

    goto :goto_14

    .line 68
    :cond_30
    return-object v0
.end method

.method public static weekTotal(Landroid/content/Context;)J
    .registers 6

    .line 72
    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReadingStats;->weekSeconds(Landroid/content/Context;)[I

    move-result-object p0

    .line 73
    nop

    .line 74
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

    .line 75
    :cond_12
    return-wide v0
.end method
