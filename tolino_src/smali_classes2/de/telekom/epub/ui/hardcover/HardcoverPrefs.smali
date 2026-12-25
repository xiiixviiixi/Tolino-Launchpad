.class final Lde/telekom/epub/ui/hardcover/HardcoverPrefs;
.super Ljava/lang/Object;
.source "HardcoverPrefs.java"


# static fields
.field private static final KEY_AUTO_SYNC:Ljava/lang/String; = "auto_sync"

.field private static final KEY_LAST_RESULT:Ljava/lang/String; = "last_result"

.field private static final KEY_LAST_SYNC:Ljava/lang/String; = "last_sync"

.field private static final KEY_LINKS:Ljava/lang/String; = "links"

.field private static final KEY_PRIVACY:Ljava/lang/String; = "privacy"

.field private static final KEY_TOKEN:Ljava/lang/String; = "token"

.field private static final KEY_UNREAD:Ljava/lang/String; = "sync_unread"

.field private static final KEY_USERNAME:Ljava/lang/String; = "username"

.field private static final KEY_USER_ID:Ljava/lang/String; = "user_id"

.field private static final PREFS:Ljava/lang/String; = "tolino_hardcover"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    return-void
.end method

.method static autoSync(Landroid/content/Context;)Z
    .registers 3

    .line 66
    const/4 v0, 0x1

    if-eqz p0, :cond_11

    invoke-static {p0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "auto_sync"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_10

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :cond_11
    :goto_11
    return v0
.end method

.method static isLoggedIn(Landroid/content/Context;)Z
    .registers 2

    .line 40
    invoke-static {p0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->token(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_16

    invoke-static {p0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->userId(Landroid/content/Context;)Ljava/lang/String;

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

.method static lastResult(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 120
    const-string v0, ""

    if-nez p0, :cond_5

    goto :goto_13

    :cond_5
    invoke-static {p0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "last_result"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_13
    return-object v0
.end method

.method static lastSync(Landroid/content/Context;)J
    .registers 4

    .line 111
    const-wide/16 v0, 0x0

    if-nez p0, :cond_5

    goto :goto_f

    :cond_5
    invoke-static {p0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v2, "last_sync"

    invoke-interface {p0, v2, v0, v1}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    :goto_f
    return-wide v0
.end method

.method static links(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 102
    const-string v0, "{}"

    if-nez p0, :cond_5

    goto :goto_13

    :cond_5
    invoke-static {p0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "links"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_13
    return-object v0
.end method

.method static logout(Landroid/content/Context;)V
    .registers 2

    .line 54
    if-nez p0, :cond_3

    return-void

    .line 55
    :cond_3
    invoke-static {p0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 56
    const-string v0, "token"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 57
    const-string v0, "user_id"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 58
    const-string v0, "username"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 59
    const-string v0, "links"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 60
    const-string v0, "last_sync"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 61
    const-string v0, "last_result"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 62
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 63
    return-void
.end method

.method private static nz(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 129
    if-nez p0, :cond_4

    const-string p0, ""

    :cond_4
    return-object p0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 23
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 24
    const-string v0, "tolino_hardcover"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 23
    return-object p0
.end method

.method static privacy(Landroid/content/Context;)I
    .registers 3

    .line 84
    const/4 v0, 0x1

    if-nez p0, :cond_5

    const/4 p0, 0x1

    goto :goto_f

    :cond_5
    invoke-static {p0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "privacy"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    .line 85
    :goto_f
    if-lt p0, v0, :cond_16

    const/4 v1, 0x3

    if-le p0, v1, :cond_15

    goto :goto_16

    .line 86
    :cond_15
    return p0

    .line 85
    :cond_16
    :goto_16
    return v0
.end method

.method static privacyLabel(I)Ljava/lang/String;
    .registers 2

    .line 96
    const/4 v0, 0x2

    if-ne p0, v0, :cond_6

    const-string p0, "FOLLOWERS"

    return-object p0

    .line 97
    :cond_6
    const/4 v0, 0x3

    if-ne p0, v0, :cond_c

    const-string p0, "PRIVATE"

    return-object p0

    .line 98
    :cond_c
    const-string p0, "PUBLIC"

    return-object p0
.end method

.method static saveLogin(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 6

    .line 44
    if-nez p0, :cond_3

    return-void

    .line 45
    :cond_3
    invoke-static {p0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 46
    invoke-static {p1}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "token"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 47
    invoke-static {p2}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "user_id"

    invoke-interface {p0, p2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 48
    invoke-static {p3}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "username"

    invoke-interface {p0, p2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 49
    if-lez p4, :cond_2c

    goto :goto_2d

    :cond_2c
    const/4 p4, 0x1

    :goto_2d
    const-string p1, "privacy"

    invoke-interface {p0, p1, p4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 50
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 51
    return-void
.end method

.method static setAutoSync(Landroid/content/Context;Z)V
    .registers 3

    .line 70
    if-nez p0, :cond_3

    return-void

    .line 71
    :cond_3
    invoke-static {p0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "auto_sync"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 72
    return-void
.end method

.method static setLastResult(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 124
    if-nez p0, :cond_3

    return-void

    .line 125
    :cond_3
    invoke-static {p0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "last_result"

    invoke-static {p1}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 126
    return-void
.end method

.method static setLastSync(Landroid/content/Context;J)V
    .registers 4

    .line 115
    if-nez p0, :cond_3

    return-void

    .line 116
    :cond_3
    invoke-static {p0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "last_sync"

    invoke-interface {p0, v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 117
    return-void
.end method

.method static setLinks(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 106
    if-nez p0, :cond_3

    return-void

    .line 107
    :cond_3
    invoke-static {p0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    if-nez p1, :cond_f

    const-string p1, "{}"

    :cond_f
    const-string v0, "links"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 108
    return-void
.end method

.method static setPrivacy(Landroid/content/Context;I)V
    .registers 4

    .line 90
    if-nez p0, :cond_3

    return-void

    .line 91
    :cond_3
    const/4 v0, 0x1

    if-lt p1, v0, :cond_9

    const/4 v1, 0x3

    if-le p1, v1, :cond_a

    :cond_9
    const/4 p1, 0x1

    .line 92
    :cond_a
    invoke-static {p0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "privacy"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 93
    return-void
.end method

.method static setSyncUnread(Landroid/content/Context;Z)V
    .registers 3

    .line 79
    if-nez p0, :cond_3

    return-void

    .line 80
    :cond_3
    invoke-static {p0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "sync_unread"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 81
    return-void
.end method

.method static syncUnread(Landroid/content/Context;)Z
    .registers 3

    .line 75
    const/4 v0, 0x1

    if-eqz p0, :cond_11

    invoke-static {p0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "sync_unread"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_10

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :cond_11
    :goto_11
    return v0
.end method

.method static token(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 28
    const-string v0, ""

    if-nez p0, :cond_5

    goto :goto_13

    :cond_5
    invoke-static {p0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "token"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_13
    return-object v0
.end method

.method static userId(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 32
    const-string v0, ""

    if-nez p0, :cond_5

    goto :goto_13

    :cond_5
    invoke-static {p0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "user_id"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_13
    return-object v0
.end method

.method static username(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 36
    const-string v0, ""

    if-nez p0, :cond_5

    goto :goto_13

    :cond_5
    invoke-static {p0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "username"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_13
    return-object v0
.end method
