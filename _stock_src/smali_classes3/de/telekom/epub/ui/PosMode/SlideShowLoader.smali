.class public Lde/telekom/epub/ui/PosMode/SlideShowLoader;
.super Ljava/lang/Object;
.source "SlideShowLoader.java"


# static fields
.field private static loaderInstance:Lde/telekom/epub/ui/PosMode/SlideShowLoader;


# instance fields
.field private final context:Landroid/content/Context;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, Lde/telekom/epub/ui/PosMode/SlideShowLoader;->context:Landroid/content/Context;

    return-void
.end method

.method private createDefaultPosDemo()V
    .locals 7

    .line 196
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lde/telekom/epub/application/SDCardHelper;->getPathSdcardRoot()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "posdemo"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 197
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 198
    iget-object v0, p0, Lde/telekom/epub/ui/PosMode/SlideShowLoader;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07018e

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 199
    iget-object v1, p0, Lde/telekom/epub/ui/PosMode/SlideShowLoader;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f0701af

    invoke-static {v1, v3}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 201
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lde/telekom/epub/application/SDCardHelper;->getPathSdcardRoot()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "1HD.png"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 202
    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lde/telekom/epub/application/SDCardHelper;->getPathSdcardRoot()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v5, "2HomeGeste.png"

    invoke-direct {v4, v2, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 207
    :try_start_0
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 208
    sget-object v3, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v5, 0x64

    invoke-virtual {v0, v3, v5, v2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 209
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 211
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 212
    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {v1, v2, v5, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 213
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 216
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private createDefaultPosDemoConfig(Ljava/lang/String;)Ljava/io/File;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 221
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lde/telekom/epub/application/SDCardHelper;->getPathSdcardRoot()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "posdemo"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "POS_CONFIG.txt"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 222
    new-instance v1, Ljava/io/FileWriter;

    invoke-direct {v1, v0}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    .line 223
    invoke-virtual {v1, p1}, Ljava/io/FileWriter;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;

    .line 224
    invoke-virtual {v1}, Ljava/io/FileWriter;->flush()V

    .line 225
    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V

    return-object v0
.end method

.method private getDefaultJsonConfigText()Ljava/lang/String;
    .locals 1

    const-string v0, "{\n  \"start_time\": \"60000\",\n  \"pictures\": [\n    {\n      \"picture\": {\n        \"pictureName\": \"1HD.png\",\n        \"text\": [\n          {\n            \"language\": {\n              \"de\": \"Hallo ich bin HD\",\n              \"en\": \"Hello i am hd\",\n              \"it\": \"Tschau watashi wa HD\",\n              \"es\": \"Ariba Ariba HD\",\n              \"fr\": \"jemapelle HD\",\n              \"nl\": \"Blja Ja HD\"\n            },\n            \"size\": \"64\",\n            \"color\": \"#FF000000\",\n            \"text_time_arrive\": \"2000\",\n            \"text_time_leave\": \"3500\",\n            \"text_pos\": {\n              \"x\": \"60\",\n              \"y\": \"60\"\n            }\n          }\n        ],\n        \"show_time\": \"4000\",\n        \"refresh_before\": \"false\",\n        \"devices\": [\n          \"tolino vision 3 HD\",\n          \"tolino vision 4 HD\",\n          \"tolino epos\",\n          \"tolino shine 3\"\n        ],\n        \"color_light_start\": \"100\",\n        \"color_light_end\": \"80\",\n        \"brightness_start\": \"100\",\n        \"brightness_end\": \"10\"\n      }\n    },\n    {\n      \"picture\": {\n        \"pictureName\": \"2HomeGeste.png\",\n        \"text\": [\n          {\n            \"language\": {\n              \"de\": \"Streich von unten hoch bruh\",\n              \"en\": \"Spipe up bruh\",\n              \"it\": \"pizza pizza pasta\",\n              \"es\": \"Ariba Ariba\",\n              \"fr\": \"jemapelle Froschschenkel\",\n              \"nl\": \"Blja Ja K\u00e4se BAnan\"\n            },\n            \"size\": \"64\",\n            \"color\": \"#FF000000\",\n            \"text_time_arrive\": \"100\",\n            \"text_time_leave\": \"6100\",\n            \"text_pos\": {\n              \"x\": \"60\",\n              \"y\": \"60\"\n            }\n          },\n\t  {\n            \"language\": {\n              \"de\": \"\u00dcBERASCHUNG\",\n              \"en\": \"SUPRISE MOTHAFU***\",\n              \"it\": \"IATLIA\",\n              \"es\": \"ARIBA\",\n              \"fr\": \"POMME DE TERRE\",\n              \"nl\": \"ANKER\"\n            },\n            \"size\": \"128\",\n            \"color\": \"#FF000000\",\n            \"text_time_arrive\": \"2100\",\n            \"text_time_leave\": \"3100\",\n            \"text_pos\": {\n              \"x\": \"60\",\n              \"y\": \"240\"\n            }\n          }\n        ],\n        \"show_time\": \"7000\",\n        \"refresh_before\": \"true\",\n        \"devices\": [\n          \"tolino shine 3\"\n        ],\n        \"color_light_start\": \"100\",\n        \"color_light_end\": \"80\",\n        \"brightness_start\": \"10\",\n        \"brightness_end\": \"100\"\n      }\n    }\n  ]\n}"

    return-object v0
.end method

.method public static getInstance(Landroid/content/Context;)Lde/telekom/epub/ui/PosMode/SlideShowLoader;
    .locals 1

    .line 37
    sget-object v0, Lde/telekom/epub/ui/PosMode/SlideShowLoader;->loaderInstance:Lde/telekom/epub/ui/PosMode/SlideShowLoader;

    if-nez v0, :cond_0

    .line 38
    new-instance v0, Lde/telekom/epub/ui/PosMode/SlideShowLoader;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/PosMode/SlideShowLoader;-><init>(Landroid/content/Context;)V

    sput-object v0, Lde/telekom/epub/ui/PosMode/SlideShowLoader;->loaderInstance:Lde/telekom/epub/ui/PosMode/SlideShowLoader;

    .line 40
    :cond_0
    sget-object p0, Lde/telekom/epub/ui/PosMode/SlideShowLoader;->loaderInstance:Lde/telekom/epub/ui/PosMode/SlideShowLoader;

    return-object p0
.end method

.method private handleConfig(Lde/telekom/epub/ui/PosMode/Config;)Lde/telekom/epub/ui/PosMode/ISlide;
    .locals 1

    .line 181
    new-instance v0, Lde/telekom/epub/ui/PosMode/Slide;

    invoke-direct {v0, p1}, Lde/telekom/epub/ui/PosMode/Slide;-><init>(Lde/telekom/epub/ui/PosMode/Config;)V

    return-object v0
.end method

.method private handleConfigs(Ljava/util/List;)Lde/telekom/epub/ui/PosMode/SlideShow;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/PosMode/Config;",
            ">;)",
            "Lde/telekom/epub/ui/PosMode/SlideShow;"
        }
    .end annotation

    .line 173
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 174
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/PosMode/Config;

    .line 175
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/PosMode/SlideShowLoader;->handleConfig(Lde/telekom/epub/ui/PosMode/Config;)Lde/telekom/epub/ui/PosMode/ISlide;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 177
    :cond_0
    new-instance p1, Lde/telekom/epub/ui/PosMode/SlideShow;

    iget-object v1, p0, Lde/telekom/epub/ui/PosMode/SlideShowLoader;->context:Landroid/content/Context;

    invoke-direct {p1, v0, v1}, Lde/telekom/epub/ui/PosMode/SlideShow;-><init>(Ljava/util/List;Landroid/content/Context;)V

    return-object p1
.end method

.method private handleNoPosDemoOnDevice()Ljava/io/File;
    .locals 1

    .line 185
    invoke-direct {p0}, Lde/telekom/epub/ui/PosMode/SlideShowLoader;->createDefaultPosDemo()V

    .line 186
    invoke-direct {p0}, Lde/telekom/epub/ui/PosMode/SlideShowLoader;->getDefaultJsonConfigText()Ljava/lang/String;

    move-result-object v0

    .line 188
    :try_start_0
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/PosMode/SlideShowLoader;->createDefaultPosDemoConfig(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 190
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method

.method private loadConfigFile()Ljava/io/File;
    .locals 6

    .line 59
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lde/telekom/epub/application/SDCardHelper;->getPathSdcardRoot()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "posdemo"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "POS_CONFIG.txt"

    invoke-direct {v0, v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    .line 61
    new-instance v0, Ljava/io/File;

    const-string v1, "/system/media/preinstalled/posdemo"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 62
    new-instance v1, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lde/telekom/epub/application/SDCardHelper;->getPathSdcardRoot()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 64
    :try_start_0
    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/PosMode/SlideShowLoader;->copyDirectory(Ljava/io/File;Ljava/io/File;)V

    .line 65
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lde/telekom/epub/application/SDCardHelper;->getPathSdcardRoot()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const-string v0, "SlideShowLoader"

    const-string v1, "Could not copy posdemo demo files"

    .line 67
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return-object v0

    .line 71
    :cond_0
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lde/telekom/epub/application/SDCardHelper;->getPathSdcardRoot()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private parseConfigFile(Ljava/io/File;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/PosMode/Config;",
            ">;"
        }
    .end annotation

    .line 118
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 121
    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, p1}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 124
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 125
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0xa

    .line 126
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 128
    :cond_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 130
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/PosMode/SlideShowLoader;->parseConfigsJson(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 132
    :goto_1
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, 0x0

    return-object p1
.end method

.method private parseConfigJson(Lorg/json/JSONObject;)Lde/telekom/epub/ui/PosMode/Config;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 156
    invoke-static {p1}, Lde/telekom/epub/ui/PosMode/PosModeJsonConfigParser;->parsePictureConfig(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1

    .line 158
    new-instance v0, Lde/telekom/epub/ui/PosMode/Config;

    invoke-static {p1}, Lde/telekom/epub/ui/PosMode/PosModeJsonConfigParser;->parseImagePath(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lde/telekom/epub/ui/PosMode/Config;-><init>(Ljava/lang/String;)V

    .line 159
    invoke-static {p1}, Lde/telekom/epub/ui/PosMode/PosModeJsonConfigParser;->parseImagePath(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/PosMode/Config;->setPicturePath(Ljava/lang/String;)V

    .line 160
    iget-object v1, p0, Lde/telekom/epub/ui/PosMode/SlideShowLoader;->context:Landroid/content/Context;

    invoke-static {p1, v1}, Lde/telekom/epub/ui/PosMode/PosModeJsonConfigParser;->parseTexts(Lorg/json/JSONObject;Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/PosMode/Config;->setText(Ljava/util/List;)V

    .line 161
    invoke-static {p1}, Lde/telekom/epub/ui/PosMode/PosModeJsonConfigParser;->parseScreenTime(Lorg/json/JSONObject;)I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/PosMode/Config;->setScreenTime(I)V

    .line 162
    invoke-static {p1}, Lde/telekom/epub/ui/PosMode/PosModeJsonConfigParser;->parseDeviceList(Lorg/json/JSONObject;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/PosMode/Config;->setDevices(Ljava/util/List;)V

    .line 163
    invoke-static {p1}, Lde/telekom/epub/ui/PosMode/PosModeJsonConfigParser;->parseLightColorStart(Lorg/json/JSONObject;)I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/PosMode/Config;->setLightColorStart(I)V

    .line 164
    invoke-static {p1}, Lde/telekom/epub/ui/PosMode/PosModeJsonConfigParser;->parseLightColorEnd(Lorg/json/JSONObject;)I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/PosMode/Config;->setLightColorEnd(I)V

    .line 165
    invoke-static {p1}, Lde/telekom/epub/ui/PosMode/PosModeJsonConfigParser;->parseBrightnessStart(Lorg/json/JSONObject;)I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/PosMode/Config;->setBrightnessStart(I)V

    .line 166
    invoke-static {p1}, Lde/telekom/epub/ui/PosMode/PosModeJsonConfigParser;->parseBrightnessEnd(Lorg/json/JSONObject;)I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/PosMode/Config;->setBrightnessEnd(I)V

    .line 167
    invoke-static {p1}, Lde/telekom/epub/ui/PosMode/PosModeJsonConfigParser;->parseRefresh(Lorg/json/JSONObject;)Z

    move-result p1

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/PosMode/Config;->setRefresh(Z)V

    return-object v0
.end method

.method private parseConfigsJson(Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/PosMode/Config;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 141
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 142
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 143
    invoke-static {v1}, Lde/telekom/epub/ui/PosMode/PosModeJsonConfigParser;->parseStartTime(Lorg/json/JSONObject;)I

    move-result p1

    .line 144
    invoke-static {v1}, Lde/telekom/epub/ui/PosMode/PosModeJsonConfigParser;->parsePictureConfigs(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v1

    const/4 v2, 0x0

    .line 146
    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 147
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    invoke-direct {p0, v3}, Lde/telekom/epub/ui/PosMode/SlideShowLoader;->parseConfigJson(Lorg/json/JSONObject;)Lde/telekom/epub/ui/PosMode/Config;

    move-result-object v3

    .line 148
    invoke-virtual {v3, p1}, Lde/telekom/epub/ui/PosMode/Config;->setStart_time(I)V

    .line 149
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method


# virtual methods
.method public copyDirectory(Ljava/io/File;Ljava/io/File;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 79
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    const-string v1, "Cannot create dir "

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 80
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 81
    :cond_0
    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 84
    :cond_1
    :goto_0
    invoke-virtual {p1}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    .line 85
    :goto_1
    array-length v1, v0

    if-ge v2, v1, :cond_6

    .line 86
    new-instance v1, Ljava/io/File;

    aget-object v3, v0, v2

    invoke-direct {v1, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v3, Ljava/io/File;

    aget-object v4, v0, v2

    invoke-direct {v3, p2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p0, v1, v3}, Lde/telekom/epub/ui/PosMode/SlideShowLoader;->copyDirectory(Ljava/io/File;Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 92
    :cond_2
    invoke-virtual {p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 93
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_4

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_2

    .line 94
    :cond_3
    new-instance p1, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 97
    :cond_4
    :goto_2
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 98
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/16 p2, 0x400

    new-array p2, p2, [B

    .line 103
    :goto_3
    invoke-virtual {v0, p2}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_5

    .line 104
    invoke-virtual {p1, p2, v2, v1}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_3

    .line 106
    :cond_5
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 107
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    :cond_6
    return-void
.end method

.method public getSlideShow()Lde/telekom/epub/ui/PosMode/ISlideShow;
    .locals 2

    .line 48
    invoke-direct {p0}, Lde/telekom/epub/ui/PosMode/SlideShowLoader;->loadConfigFile()Ljava/io/File;

    move-result-object v0

    .line 49
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/PosMode/SlideShowLoader;->parseConfigFile(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 50
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 53
    :cond_0
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/PosMode/SlideShowLoader;->handleConfigs(Ljava/util/List;)Lde/telekom/epub/ui/PosMode/SlideShow;

    move-result-object v0

    return-object v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method
