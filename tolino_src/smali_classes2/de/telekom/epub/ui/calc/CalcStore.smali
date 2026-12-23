.class final Lde/telekom/epub/ui/calc/CalcStore;
.super Ljava/lang/Object;
.source "CalcStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/calc/CalcStore$Entry;
    }
.end annotation


# static fields
.field private static final KEY_HISTORY:Ljava/lang/String; = "history"

.field private static final KEY_INDEX:Ljava/lang/String; = "next_index"

.field private static final KEY_MEMORY:Ljava/lang/String; = "memory"

.field static final MAX_ENTRIES:I = 0xc8

.field static final PREFS:Ljava/lang/String; = "tolino_calc"

.field private static final TAG:Ljava/lang/String; = "TOLINO_CALC"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static clearHistory(Landroid/content/Context;)V
    .registers 3

    .line 83
    invoke-static {p0}, Lde/telekom/epub/ui/calc/CalcStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "history"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "next_index"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 84
    return-void
.end method

.method static loadHistory(Landroid/content/Context;)Ljava/util/ArrayList;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/calc/CalcStore$Entry;",
            ">;"
        }
    .end annotation

    .line 34
    const-string v0, ""

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 36
    :try_start_7
    invoke-static {p0}, Lde/telekom/epub/ui/calc/CalcStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v2, "history"

    const/4 v3, 0x0

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 37
    if-eqz p0, :cond_6e

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_1b

    goto :goto_6e

    .line 38
    :cond_1b
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 39
    const/4 p0, 0x0

    const/4 v3, 0x0

    :goto_22
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_6d

    .line 40
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 41
    if-nez v4, :cond_2f

    goto :goto_6a

    .line 42
    :cond_2f
    new-instance v5, Lde/telekom/epub/ui/calc/CalcStore$Entry;

    invoke-direct {v5}, Lde/telekom/epub/ui/calc/CalcStore$Entry;-><init>()V

    .line 43
    const-string v6, "expr"

    invoke-virtual {v4, v6, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lde/telekom/epub/ui/calc/CalcStore$Entry;->expr:Ljava/lang/String;

    .line 44
    const-string v6, "result"

    invoke-virtual {v4, v6, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lde/telekom/epub/ui/calc/CalcStore$Entry;->result:Ljava/lang/String;

    .line 45
    const-string v6, "time"

    const-wide/16 v7, 0x0

    invoke-virtual {v4, v6, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v6

    iput-wide v6, v5, Lde/telekom/epub/ui/calc/CalcStore$Entry;->time:J

    .line 46
    const-string v6, "index"

    invoke-virtual {v4, v6, p0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    iput v4, v5, Lde/telekom/epub/ui/calc/CalcStore$Entry;->index:I

    .line 47
    iget-object v4, v5, Lde/telekom/epub/ui/calc/CalcStore$Entry;->expr:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-eqz v4, :cond_6a

    iget-object v4, v5, Lde/telekom/epub/ui/calc/CalcStore$Entry;->result:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_67

    goto :goto_6a

    .line 48
    :cond_67
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_6a
    .catchall {:try_start_7 .. :try_end_6a} :catchall_6f

    .line 39
    :cond_6a
    :goto_6a
    add-int/lit8 v3, v3, 0x1

    goto :goto_22

    .line 52
    :cond_6d
    goto :goto_88

    .line 37
    :cond_6e
    :goto_6e
    return-object v1

    .line 50
    :catchall_6f
    move-exception p0

    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "history read failed: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "TOLINO_CALC"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 53
    :goto_88
    return-object v1
.end method

.method static loadMemory(Landroid/content/Context;)Ljava/math/BigDecimal;
    .registers 3

    .line 87
    invoke-static {p0}, Lde/telekom/epub/ui/calc/CalcStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "memory"

    const-string v1, "0"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 89
    if-eqz p0, :cond_23

    :try_start_e
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_23

    const-string v0, "Error"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    goto :goto_23

    .line 90
    :cond_1d
    new-instance v0, Ljava/math/BigDecimal;

    invoke-direct {v0, p0}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 89
    :cond_23
    :goto_23
    sget-object p0, Ljava/math/BigDecimal;->ZERO:Ljava/math/BigDecimal;
    :try_end_25
    .catchall {:try_start_e .. :try_end_25} :catchall_26

    return-object p0

    .line 91
    :catchall_26
    move-exception p0

    .line 92
    sget-object p0, Ljava/math/BigDecimal;->ZERO:Ljava/math/BigDecimal;

    return-object p0
.end method

.method static nextIndex(Landroid/content/Context;)I
    .registers 4

    .line 76
    invoke-static {p0}, Lde/telekom/epub/ui/calc/CalcStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "next_index"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 77
    if-ge v0, v2, :cond_e

    goto :goto_f

    :cond_e
    move v2, v0

    .line 78
    :goto_f
    invoke-static {p0}, Lde/telekom/epub/ui/calc/CalcStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    add-int/lit8 v0, v2, 0x1

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 79
    return v2
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 30
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "tolino_calc"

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
            "Lde/telekom/epub/ui/calc/CalcStore$Entry;",
            ">;)V"
        }
    .end annotation

    .line 58
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 59
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/16 v2, 0xc8

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 60
    const/4 v2, 0x0

    :goto_10
    if-ge v2, v1, :cond_3f

    .line 61
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/calc/CalcStore$Entry;

    .line 62
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 63
    const-string v5, "expr"

    iget-object v6, v3, Lde/telekom/epub/ui/calc/CalcStore$Entry;->expr:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 64
    const-string v5, "result"

    iget-object v6, v3, Lde/telekom/epub/ui/calc/CalcStore$Entry;->result:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 65
    const-string v5, "time"

    iget-wide v6, v3, Lde/telekom/epub/ui/calc/CalcStore$Entry;->time:J

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 66
    const-string v5, "index"

    iget v3, v3, Lde/telekom/epub/ui/calc/CalcStore$Entry;->index:I

    invoke-virtual {v4, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 67
    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 60
    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    .line 69
    :cond_3f
    invoke-static {p0}, Lde/telekom/epub/ui/calc/CalcStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "history"

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_54
    .catchall {:try_start_0 .. :try_end_54} :catchall_55

    .line 72
    goto :goto_6e

    .line 70
    :catchall_55
    move-exception p0

    .line 71
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "history save failed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TOLINO_CALC"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    :goto_6e
    return-void
.end method

.method static saveMemory(Landroid/content/Context;Ljava/math/BigDecimal;)V
    .registers 3

    .line 98
    if-nez p1, :cond_7

    :try_start_2
    sget-object p1, Ljava/math/BigDecimal;->ZERO:Ljava/math/BigDecimal;

    goto :goto_7

    .line 100
    :catchall_5
    move-exception p0

    goto :goto_1d

    .line 98
    :cond_7
    :goto_7
    invoke-static {p1}, Lde/telekom/epub/ui/calc/CalcEngine;->format(Ljava/math/BigDecimal;)Ljava/lang/String;

    move-result-object p1

    .line 99
    invoke-static {p0}, Lde/telekom/epub/ui/calc/CalcStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "memory"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1c
    .catchall {:try_start_2 .. :try_end_1c} :catchall_5

    .line 102
    goto :goto_35

    .line 101
    :goto_1d
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "memory save failed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TOLINO_CALC"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    :goto_35
    return-void
.end method
