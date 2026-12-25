.class final Lde/telekom/epub/ui/manga/MangaSettings;
.super Ljava/lang/Object;
.source "MangaSettings.java"


# static fields
.field static final AUTO_DELETE_CHAPTER:I = 0x2

.field static final AUTO_DELETE_COUNT:I = 0x4

.field static final AUTO_DELETE_EP:I = 0x1

.field static final AUTO_DELETE_OFF:I = 0x0

.field static final AUTO_DELETE_WHOLE_MANGA:I = 0x3

.field private static final KEY_AUTO_DELETE:Ljava/lang/String; = "auto_delete"

.field private static final KEY_HIDE_READ:Ljava/lang/String; = "hide_read"

.field private static final KEY_SAVE_COVER:Ljava/lang/String; = "save_online_cover"

.field private static final KEY_SLEEP_COVER:Ljava/lang/String; = "sleep_cover"

.field private static final PREFS:Ljava/lang/String; = "tolino_manga_settings"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static autoDelete(Landroid/content/Context;)I
    .registers 3

    .line 28
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 29
    :cond_4
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "auto_delete"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    .line 30
    if-ltz p0, :cond_15

    const/4 v1, 0x4

    if-lt p0, v1, :cond_14

    goto :goto_15

    .line 31
    :cond_14
    return p0

    .line 30
    :cond_15
    :goto_15
    return v0
.end method

.method static autoDeleteDescription(I)Ljava/lang/String;
    .registers 1

    .line 78
    packed-switch p0, :pswitch_data_10

    .line 86
    const-string p0, "Off. Read files stay on the device."

    return-object p0

    .line 84
    :pswitch_6
    const-string p0, "Delete the whole manga folder when all files are read."

    return-object p0

    .line 82
    :pswitch_9
    const-string p0, "Delete all read files in this manga after reading."

    return-object p0

    .line 80
    :pswitch_c
    const-string p0, "Delete each finished episode file after reading."

    return-object p0

    nop

    :pswitch_data_10
    .packed-switch 0x1
        :pswitch_c
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

.method static autoDeleteLabel(I)Ljava/lang/String;
    .registers 1

    .line 65
    packed-switch p0, :pswitch_data_10

    .line 73
    const-string p0, "OFF"

    return-object p0

    .line 71
    :pswitch_6
    const-string p0, "WHOLE MANGA"

    return-object p0

    .line 69
    :pswitch_9
    const-string p0, "CHAPTER"

    return-object p0

    .line 67
    :pswitch_c
    const-string p0, "EP"

    return-object p0

    nop

    :pswitch_data_10
    .packed-switch 0x1
        :pswitch_c
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

.method static defaultSortDescending(Landroid/content/Context;)Z
    .registers 1

    .line 52
    const/4 p0, 0x0

    return p0
.end method

.method static hideRead(Landroid/content/Context;)Z
    .registers 3

    .line 56
    const/4 v0, 0x0

    if-eqz p0, :cond_10

    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "hide_read"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 v0, 0x1

    :cond_10
    return v0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 24
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "tolino_manga_settings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static setAutoDelete(Landroid/content/Context;I)V
    .registers 3

    .line 35
    if-nez p0, :cond_3

    return-void

    .line 36
    :cond_3
    if-ltz p1, :cond_8

    const/4 v0, 0x4

    if-lt p1, v0, :cond_9

    :cond_8
    const/4 p1, 0x0

    .line 37
    :cond_9
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "auto_delete"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 38
    return-void
.end method

.method static setHideRead(Landroid/content/Context;Z)V
    .registers 3

    .line 60
    if-nez p0, :cond_3

    return-void

    .line 61
    :cond_3
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "hide_read"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 62
    return-void
.end method

.method static setSleepCover(Landroid/content/Context;Z)V
    .registers 3

    .line 46
    if-nez p0, :cond_3

    return-void

    .line 47
    :cond_3
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "sleep_cover"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 48
    return-void
.end method

.method static sleepCover(Landroid/content/Context;)Z
    .registers 3

    .line 42
    if-eqz p0, :cond_10

    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "sleep_cover"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_10

    goto :goto_11

    :cond_10
    const/4 v1, 0x0

    :goto_11
    return v1
.end method
