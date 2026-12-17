.class public Lde/telekom/epub/ui/PosMode/PosModeJsonConfigParser;
.super Ljava/lang/Object;
.source "PosModeJsonConfigParser.java"


# static fields
.field private static final BRIGHTNESS_END:Ljava/lang/String; = "brightness_end"

.field private static final BRIGHTNESS_START:Ljava/lang/String; = "brightness_start"

.field private static final DEVICES:Ljava/lang/String; = "devices"

.field private static final LANGUAGE:Ljava/lang/String; = "language"

.field private static final LIGHT_COLOR_END:Ljava/lang/String; = "color_light_end"

.field private static final LIGHT_COLOR_START:Ljava/lang/String; = "color_light_start"

.field private static final PICTURE:Ljava/lang/String; = "picture"

.field private static final PICTURES:Ljava/lang/String; = "pictures"

.field private static final PICTURE_PATH:Ljava/lang/String; = "pictureName"

.field private static final REFRESH_BEFORE:Ljava/lang/String; = "refresh_before"

.field private static final SCREEN_TIME:Ljava/lang/String; = "show_time"

.field private static final START_TIME:Ljava/lang/String; = "start_time"

.field private static final TEXT:Ljava/lang/String; = "text"

.field private static final TEXT_ARRIVE_TIME:Ljava/lang/String; = "text_time_arrive"

.field private static final TEXT_COLOR:Ljava/lang/String; = "color"

.field private static final TEXT_LEAVE_TIME:Ljava/lang/String; = "text_time_leave"

.field private static final TEXT_POS:Ljava/lang/String; = "text_pos"

.field private static final TEXT_POS_X:Ljava/lang/String; = "x"

.field private static final TEXT_POS_Y:Ljava/lang/String; = "y"

.field private static final TEXT_SIZE:Ljava/lang/String; = "size"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static jsonArrayToStringList(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 129
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 130
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 131
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static parseBrightnessEnd(Lorg/json/JSONObject;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const-string v0, "brightness_end"

    .line 117
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static parseBrightnessStart(Lorg/json/JSONObject;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const-string v0, "brightness_start"

    .line 113
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static parseDeviceList(Lorg/json/JSONObject;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const-string v0, "devices"

    .line 63
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    invoke-static {p0}, Lde/telekom/epub/ui/PosMode/PosModeJsonConfigParser;->jsonArrayToStringList(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static parseImagePath(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const-string v0, "pictureName"

    .line 59
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static parseLightColorEnd(Lorg/json/JSONObject;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const-string v0, "color_light_end"

    .line 109
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static parseLightColorStart(Lorg/json/JSONObject;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const-string v0, "color_light_start"

    .line 105
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static parsePictureConfig(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const-string v0, "picture"

    .line 55
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public static parsePictureConfigs(Lorg/json/JSONObject;)Lorg/json/JSONArray;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const-string v0, "pictures"

    .line 51
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public static parseRefresh(Lorg/json/JSONObject;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const-string v0, "refresh_before"

    .line 125
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static parseScreenTime(Lorg/json/JSONObject;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const-string v0, "show_time"

    .line 121
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static parseStartTime(Lorg/json/JSONObject;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const-string v0, "start_time"

    .line 47
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static parseText(Lorg/json/JSONObject;Landroid/content/Context;)Lde/telekom/epub/ui/PosMode/ConfigText;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 78
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/4 v1, 0x0

    .line 80
    :goto_0
    invoke-static {p1}, Lde/telekom/epub/utils/LocaleUtils;->getSupportedLocales(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v2

    array-length v2, v2

    if-ge v1, v2, :cond_0

    .line 81
    invoke-static {p1}, Lde/telekom/epub/utils/LocaleUtils;->getSupportedLocales(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, v1

    const-string v3, "language"

    .line 82
    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 85
    :cond_0
    new-instance p1, Lde/telekom/epub/ui/PosMode/ConfigText;

    invoke-direct {p1}, Lde/telekom/epub/ui/PosMode/ConfigText;-><init>()V

    .line 86
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/PosMode/ConfigText;->setText(Ljava/util/Map;)V

    const-string v0, "color"

    .line 87
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/PosMode/ConfigText;->setColor(I)V

    const-string v0, "size"

    .line 88
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/PosMode/ConfigText;->setSize(I)V

    const-string v0, "text_time_arrive"

    .line 89
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/PosMode/ConfigText;->setTextAriveTime(I)V

    const-string v0, "text_time_leave"

    .line 90
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/PosMode/ConfigText;->setTextLeaveTime(I)V

    .line 91
    invoke-static {p0}, Lde/telekom/epub/ui/PosMode/PosModeJsonConfigParser;->parseTextPosX(Lorg/json/JSONObject;)I

    move-result v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/PosMode/ConfigText;->setTextPosX(I)V

    .line 92
    invoke-static {p0}, Lde/telekom/epub/ui/PosMode/PosModeJsonConfigParser;->parseTextPosY(Lorg/json/JSONObject;)I

    move-result p0

    invoke-virtual {p1, p0}, Lde/telekom/epub/ui/PosMode/ConfigText;->setTextPosY(I)V

    return-object p1
.end method

.method private static parseTextPosX(Lorg/json/JSONObject;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const-string v0, "text_pos"

    .line 97
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "x"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static parseTextPosY(Lorg/json/JSONObject;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const-string v0, "text_pos"

    .line 101
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "y"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static parseTexts(Lorg/json/JSONObject;Landroid/content/Context;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/PosMode/ConfigText;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 67
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "text"

    .line 68
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    const/4 v1, 0x0

    .line 70
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 71
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v2, p1}, Lde/telekom/epub/ui/PosMode/PosModeJsonConfigParser;->parseText(Lorg/json/JSONObject;Landroid/content/Context;)Lde/telekom/epub/ui/PosMode/ConfigText;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method
