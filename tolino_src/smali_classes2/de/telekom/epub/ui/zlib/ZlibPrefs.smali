.class final Lde/telekom/epub/ui/zlib/ZlibPrefs;
.super Ljava/lang/Object;
.source "ZlibPrefs.java"


# static fields
.field private static final KEY_BASE:Ljava/lang/String; = "base_url"

.field private static final KEY_EMAIL:Ljava/lang/String; = "email"

.field private static final KEY_USER_ID:Ljava/lang/String; = "user_id"

.field private static final KEY_USER_KEY:Ljava/lang/String; = "user_key"

.field private static final PREFS:Ljava/lang/String; = "tolino_zlib"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    return-void
.end method

.method static base(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 22
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 23
    :cond_5
    invoke-static {p0}, Lde/telekom/epub/ui/zlib/ZlibPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "base_url"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 24
    if-nez p0, :cond_12

    goto :goto_13

    :cond_12
    move-object v0, p0

    :goto_13
    return-object v0
.end method

.method static email(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 45
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 46
    :cond_5
    invoke-static {p0}, Lde/telekom/epub/ui/zlib/ZlibPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "email"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 47
    if-nez p0, :cond_12

    goto :goto_13

    :cond_12
    move-object v0, p0

    :goto_13
    return-object v0
.end method

.method static isSignedIn(Landroid/content/Context;)Z
    .registers 2

    .line 51
    invoke-static {p0}, Lde/telekom/epub/ui/zlib/ZlibPrefs;->userId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_16

    invoke-static {p0}, Lde/telekom/epub/ui/zlib/ZlibPrefs;->userKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_16

    const/4 p0, 0x1

    goto :goto_17

    :cond_16
    const/4 p0, 0x0

    :goto_17
    return p0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 18
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "tolino_zlib"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static saveSession(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 55
    if-nez p0, :cond_3

    return-void

    .line 56
    :cond_3
    invoke-static {p0}, Lde/telekom/epub/ui/zlib/ZlibPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 57
    const-string v0, ""

    if-nez p1, :cond_10

    move-object p1, v0

    :cond_10
    const-string v1, "user_id"

    invoke-interface {p0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 58
    if-nez p2, :cond_19

    move-object p2, v0

    :cond_19
    const-string p1, "user_key"

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 59
    if-nez p3, :cond_22

    move-object p3, v0

    :cond_22
    const-string p1, "email"

    invoke-interface {p0, p1, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 60
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 61
    return-void
.end method

.method static setBase(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 28
    if-nez p0, :cond_3

    return-void

    .line 29
    :cond_3
    invoke-static {p0}, Lde/telekom/epub/ui/zlib/ZlibPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    if-nez p1, :cond_f

    const-string p1, ""

    :cond_f
    const-string v0, "base_url"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 30
    return-void
.end method

.method static signOut(Landroid/content/Context;)V
    .registers 2

    .line 64
    if-nez p0, :cond_3

    return-void

    .line 65
    :cond_3
    invoke-static {p0}, Lde/telekom/epub/ui/zlib/ZlibPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 66
    const-string v0, "user_id"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 67
    const-string v0, "user_key"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 68
    const-string v0, "email"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 69
    const-string v0, "base_url"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 70
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 71
    return-void
.end method

.method static userId(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 33
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 34
    :cond_5
    invoke-static {p0}, Lde/telekom/epub/ui/zlib/ZlibPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "user_id"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 35
    if-nez p0, :cond_12

    goto :goto_13

    :cond_12
    move-object v0, p0

    :goto_13
    return-object v0
.end method

.method static userKey(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 39
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 40
    :cond_5
    invoke-static {p0}, Lde/telekom/epub/ui/zlib/ZlibPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "user_key"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 41
    if-nez p0, :cond_12

    goto :goto_13

    :cond_12
    move-object v0, p0

    :goto_13
    return-object v0
.end method
