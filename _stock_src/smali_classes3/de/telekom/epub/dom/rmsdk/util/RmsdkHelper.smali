.class public Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;
.super Ljava/lang/Object;
.source "RmsdkHelper.java"


# static fields
.field public static final ACSM_WORKFLOW_DWS_DOWNLOAD:Ljava/lang/String; = "DWS_DOWNLOAD"

.field public static final ACSM_WORKFLOW_DW_DOWNLOAD:Ljava/lang/String; = "DW_DOWNLOAD"

.field public static final ACSM_WORKFLOW_WRITE_LICENSE:Ljava/lang/String; = "DWS_WRITE_WITH_LICENSE"

.field public static final ADE_FOLDER:Ljava/io/File;

.field public static final DEVICESALT_FILE:Ljava/io/File;

.field public static final DEVICE_FILE:Ljava/io/File;

.field private static final DEVICE_FILE_TMP:Ljava/io/File;

.field private static final TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 27
    const-class v0, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->TAG:Ljava/lang/String;

    .line 30
    new-instance v0, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    const-string v2, ".adobe-digital-editions"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->ADE_FOLDER:Ljava/io/File;

    .line 33
    new-instance v0, Ljava/io/File;

    sget-object v1, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->ADE_FOLDER:Ljava/io/File;

    const-string v2, "device.xml"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->DEVICE_FILE:Ljava/io/File;

    .line 36
    new-instance v0, Ljava/io/File;

    sget-object v1, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->ADE_FOLDER:Ljava/io/File;

    const-string v2, "device.xml.tmp"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->DEVICE_FILE_TMP:Ljava/io/File;

    .line 39
    new-instance v0, Ljava/io/File;

    sget-object v1, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->ADE_FOLDER:Ljava/io/File;

    const-string v2, "devicesalt"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->DEVICESALT_FILE:Ljava/io/File;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 25
    sget-object v0, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method public static createDeviceXmlFile(Landroid/content/Context;)Z
    .locals 7

    const-string p0, "removing backup file"

    const/4 v0, 0x0

    .line 68
    :try_start_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 69
    sget-object v1, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "creating: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->ADE_FOLDER:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    :cond_0
    sget-object v1, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->ADE_FOLDER:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 74
    sget-object v1, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->DEVICE_FILE:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_2

    sget-object v1, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->DEVICE_FILE:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-lez v5, :cond_2

    .line 75
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 76
    sget-object v1, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->TAG:Ljava/lang/String;

    const-string v2, "creating backup file"

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    :cond_1
    sget-object v1, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->DEVICE_FILE:Ljava/io/File;

    sget-object v2, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->DEVICE_FILE_TMP:Ljava/io/File;

    invoke-static {v1, v2}, Lde/telekom/epub/utils/Utils;->copy(Ljava/io/File;Ljava/io/File;)Z

    .line 80
    sget-object v1, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->DEVICE_FILE:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 82
    :cond_2
    new-instance v1, Ljava/lang/StringBuffer;

    const/16 v2, 0x190

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(I)V

    const-string v2, "tolino"

    .line 84
    invoke-static {}, Lde/telekom/epub/application/Globals;->getSerialNumber()Ljava/lang/String;

    move-result-object v3

    .line 85
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationVersionName()Ljava/lang/String;

    move-result-object v4

    .line 86
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->getFingerPrint()Ljava/lang/String;

    move-result-object v5

    const-string v6, "<deviceInfo xmlns=\"http://ns.adobe.com/adept\"> \n"

    .line 87
    invoke-virtual {v1, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v6, "  <deviceClass>"

    .line 88
    invoke-virtual {v1, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v6, "</deviceClass> \n"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v6, "  <deviceSerial>"

    .line 89
    invoke-virtual {v1, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v3, "</deviceSerial> \n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v3, "  <deviceName>"

    .line 90
    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v3, "</deviceName> \n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v3, "  <deviceType>mobile</deviceType> \n"

    .line 91
    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v3, "  <version name=\""

    .line 92
    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "\" value=\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "\"/> \n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "  <fingerprint>"

    .line 93
    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "</fingerprint> \n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "</deviceInfo>"

    .line 94
    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 95
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 96
    sget-object v2, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->TAG:Ljava/lang/String;

    const-string v3, "writing device.xml content:"

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    sget-object v2, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->TAG:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    :cond_3
    new-instance v2, Ljava/io/BufferedWriter;

    new-instance v3, Ljava/io/FileWriter;

    sget-object v4, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->DEVICE_FILE:Ljava/io/File;

    invoke-direct {v3, v4}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 100
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 101
    invoke-virtual {v2}, Ljava/io/BufferedWriter;->flush()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v0, 0x1

    .line 124
    :try_start_2
    invoke-virtual {v2}, Ljava/io/BufferedWriter;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catch_0
    nop

    .line 128
    :goto_0
    sget-object v1, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->DEVICE_FILE_TMP:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 129
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 130
    sget-object v1, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->TAG:Ljava/lang/String;

    invoke-static {v1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    :cond_4
    sget-object p0, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->DEVICE_FILE_TMP:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    :cond_5
    return v0

    :catchall_0
    move-exception v1

    move-object v0, v2

    goto :goto_4

    :catch_1
    move-exception v1

    move-object v0, v2

    goto :goto_1

    :catchall_1
    move-exception v1

    goto :goto_4

    :catch_2
    move-exception v1

    .line 105
    :goto_1
    :try_start_3
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 106
    sget-object v2, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->TAG:Ljava/lang/String;

    const-string v3, "failed creating device.xml file"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 110
    :cond_6
    :try_start_4
    sget-object v1, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->DEVICE_FILE_TMP:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_8

    .line 111
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 112
    sget-object v1, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->TAG:Ljava/lang/String;

    const-string v2, "reverting backup file"

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    :cond_7
    sget-object v1, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->DEVICE_FILE_TMP:Ljava/io/File;

    sget-object v2, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->DEVICE_FILE:Ljava/io/File;

    invoke-static {v1, v2}, Lde/telekom/epub/utils/Utils;->copy(Ljava/io/File;Ljava/io/File;)Z

    .line 115
    sget-object v1, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->DEVICE_FILE_TMP:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_2

    :catchall_2
    nop

    :cond_8
    :goto_2
    const/4 v1, 0x0

    if-eqz v0, :cond_9

    .line 124
    :try_start_5
    invoke-virtual {v0}, Ljava/io/BufferedWriter;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3

    goto :goto_3

    :catch_3
    nop

    .line 128
    :cond_9
    :goto_3
    sget-object v0, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->DEVICE_FILE_TMP:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 129
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 130
    sget-object v0, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    :cond_a
    sget-object p0, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->DEVICE_FILE_TMP:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    :cond_b
    return v1

    :goto_4
    if-eqz v0, :cond_c

    .line 124
    :try_start_6
    invoke-virtual {v0}, Ljava/io/BufferedWriter;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_4

    goto :goto_5

    :catch_4
    nop

    .line 128
    :cond_c
    :goto_5
    sget-object v0, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->DEVICE_FILE_TMP:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 129
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 130
    sget-object v0, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    :cond_d
    sget-object p0, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->DEVICE_FILE_TMP:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 134
    :cond_e
    throw v1
.end method

.method public static createDeviceXmlFileAsync(Landroid/content/Context;)V
    .locals 2

    .line 142
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper$1;-><init>(Landroid/content/Context;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 153
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static getAdobeId()Ljava/lang/String;
    .locals 5

    .line 166
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getActivationUsernames()[Ljava/lang/String;

    move-result-object v0

    .line 167
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 168
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v0, v3

    .line 169
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "line.separator"

    invoke-static {v4}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 171
    :cond_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getFingerPrint()Ljava/lang/String;
    .locals 1

    .line 158
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getDeviceFingerPrint()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static isAdobeIdSet()Z
    .locals 6

    .line 179
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getActivationUsernames()[Ljava/lang/String;

    move-result-object v0

    .line 180
    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, v0, v3

    .line 181
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1

    const-string v5, "["

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    const-string v5, "]"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    :cond_0
    const/4 v0, 0x1

    return v0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return v2
.end method

.method public static isAnyAdobeIdSet()Z
    .locals 5

    .line 202
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getActivationUsernames()[Ljava/lang/String;

    move-result-object v0

    .line 203
    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 204
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method
