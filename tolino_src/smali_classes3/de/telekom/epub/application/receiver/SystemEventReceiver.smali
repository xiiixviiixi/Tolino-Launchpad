.class public Lde/telekom/epub/application/receiver/SystemEventReceiver;
.super Landroid/content/BroadcastReceiver;
.source "SystemEventReceiver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/application/receiver/SystemEventReceiver$HiddenLocalDeliverablesWithRemovedContentListener;
    }
.end annotation


# static fields
.field private static LOCK_SYSTEM_EVENT_RECEIVER:Z = false

.field private static final LOG_TAG:Ljava/lang/String; = "SystemEventReceiver"


# instance fields
.field private final classNameEpubViewerActivity:Ljava/lang/String;

.field private final classNamePdfViewerActivity:Ljava/lang/String;

.field private final classNameReadiumViewerActivity:Ljava/lang/String;

.field private final classNameTxtViewerActivity:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 43
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 109
    const-class v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/application/receiver/SystemEventReceiver;->classNameEpubViewerActivity:Ljava/lang/String;

    .line 110
    const-class v0, Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/application/receiver/SystemEventReceiver;->classNameTxtViewerActivity:Ljava/lang/String;

    .line 111
    const-class v0, Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/application/receiver/SystemEventReceiver;->classNamePdfViewerActivity:Ljava/lang/String;

    .line 112
    const-class v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/application/receiver/SystemEventReceiver;->classNameReadiumViewerActivity:Ljava/lang/String;

    return-void
.end method

.method private broadcastShowProgressDialog(Landroid/content/Context;Z)V
    .locals 2

    .line 130
    new-instance v0, Landroid/content/Intent;

    const-string v1, "de.telekom.epub.intent.BROADCAST_ACTION_PROGRESS_DIALOG"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "de.telekom.epub.intent.EXTRA_BOOLEAN_SHOW_PROGRESS_DIALOG"

    .line 131
    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 132
    invoke-virtual {p1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method private handleMediaRemovalEvents(Landroid/content/Context;)V
    .locals 4

    const/4 v0, 0x0

    .line 143
    invoke-direct {p0, p1, v0}, Lde/telekom/epub/application/receiver/SystemEventReceiver;->broadcastShowProgressDialog(Landroid/content/Context;Z)V

    .line 144
    invoke-static {}, Lde/telekom/epub/utils/Utils;->getTopActivity()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v1, v2, v0

    const-string v3, "currently running activity: %s"

    .line 145
    invoke-static {v3, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 146
    iget-object v2, p0, Lde/telekom/epub/application/receiver/SystemEventReceiver;->classNameEpubViewerActivity:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, p0, Lde/telekom/epub/application/receiver/SystemEventReceiver;->classNamePdfViewerActivity:Ljava/lang/String;

    .line 147
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, p0, Lde/telekom/epub/application/receiver/SystemEventReceiver;->classNameTxtViewerActivity:Ljava/lang/String;

    .line 148
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, p0, Lde/telekom/epub/application/receiver/SystemEventReceiver;->classNameReadiumViewerActivity:Ljava/lang/String;

    .line 149
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-array p1, v0, [Ljava/lang/Object;

    const-string v0, "No reader is currently active, metadata of library content can be updated immediately."

    .line 163
    invoke-static {v0, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 164
    new-instance p1, Lde/telekom/epub/application/receiver/SystemEventReceiver$HiddenLocalDeliverablesWithRemovedContentListener;

    invoke-direct {p1, p0}, Lde/telekom/epub/application/receiver/SystemEventReceiver$HiddenLocalDeliverablesWithRemovedContentListener;-><init>(Lde/telekom/epub/application/receiver/SystemEventReceiver;)V

    invoke-static {p1}, Lde/telekom/epub/business/ContentFacade;->handleDeliverablesWithRemovedContent(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;

    goto :goto_1

    :cond_1
    :goto_0
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "A reader is currently active, send broadcase intent to close it before starting metadata updates."

    .line 150
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 151
    new-instance v0, Landroid/content/Intent;

    const-string v1, "de.telekom.epub.intent.BROADCAST_ACTION_KILL_READER_WHEN_FILE_AWAY_ONLY"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 152
    invoke-virtual {p1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 153
    new-instance p1, Ljava/util/Timer;

    invoke-direct {p1}, Ljava/util/Timer;-><init>()V

    .line 154
    new-instance v0, Lde/telekom/epub/application/receiver/SystemEventReceiver$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/application/receiver/SystemEventReceiver$1;-><init>(Lde/telekom/epub/application/receiver/SystemEventReceiver;)V

    const-wide/16 v1, 0xc80

    invoke-virtual {p1, v0, v1, v2}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    :goto_1
    return-void
.end method

.method public static isLocked()Z
    .locals 1

    .line 90
    sget-boolean v0, Lde/telekom/epub/application/receiver/SystemEventReceiver;->LOCK_SYSTEM_EVENT_RECEIVER:Z

    return v0
.end method

.method public static lock()V
    .locals 2

    .line 95
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    const-string v0, "SystemEventReceiver"

    const-string v1, "SystemEventReceiver is locked now"

    .line 96
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v0, 0x1

    .line 98
    sput-boolean v0, Lde/telekom/epub/application/receiver/SystemEventReceiver;->LOCK_SYSTEM_EVENT_RECEIVER:Z

    return-void
.end method

.method public static unlock()V
    .locals 2

    .line 103
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    const-string v0, "SystemEventReceiver"

    const-string v1, "SystemEventReceiver is unlocked now"

    .line 104
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v0, 0x0

    .line 106
    sput-boolean v0, Lde/telekom/epub/application/receiver/SystemEventReceiver;->LOCK_SYSTEM_EVENT_RECEIVER:Z

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 8

    .line 174
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v4, 0x1

    aput-object p2, v2, v4

    const-string v5, "onReceive with action = %s -> %s"

    .line 175
    invoke-static {v5, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 177
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v2

    const/4 v5, 0x4

    if-ne v2, v5, :cond_1

    const-string v2, "android.intent.action.MEDIA_REMOVED"

    .line 178
    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "android.intent.action.MEDIA_BAD_REMOVAL"

    .line 179
    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "android.intent.action.MEDIA_UNMOUNTABLE"

    .line 180
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_0
    new-array p2, v4, [Ljava/lang/Object;

    aput-object v0, p2, v3

    const-string v0, "onreceive - removal!!!!! action= %s"

    .line 182
    invoke-static {v0, p2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 183
    invoke-direct {p0, p1}, Lde/telekom/epub/application/receiver/SystemEventReceiver;->handleMediaRemovalEvents(Landroid/content/Context;)V

    return-void

    .line 189
    :cond_1
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefFirstTimeUsage()Z

    move-result v2

    const-string v5, "android.intent.action.UMS_DISCONNECTED"

    const-string v6, "android.intent.action.UMS_CONNECTED"

    if-nez v2, :cond_e

    sget-boolean v2, Lde/telekom/epub/application/receiver/SystemEventReceiver;->LOCK_SYSTEM_EVENT_RECEIVER:Z

    if-nez v2, :cond_e

    sget-boolean v2, Lde/telekom/epub/application/EPubApplication;->isAppCompletelyInitialized:Z

    if-eqz v2, :cond_e

    .line 192
    invoke-static {}, Lde/telekom/epub/application/Globals;->isFileSystemEventsBlocked()Z

    move-result v2

    if-nez v2, :cond_e

    .line 193
    invoke-static {}, Lde/telekom/epub/application/Globals;->isHandleUpdateActive()Z

    move-result v2

    if-nez v2, :cond_e

    .line 208
    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/high16 v6, 0x10000000

    if-eqz v2, :cond_2

    new-array p2, v3, [Ljava/lang/Object;

    const-string v0, "send reader kill intent "

    .line 212
    invoke-static {v0, p2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 213
    new-instance p2, Landroid/content/Intent;

    const-string v0, "de.telekom.epub.intent.BROADCAST_ACTION_KILL_READER"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 214
    invoke-virtual {p1, p2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    new-array p2, v3, [Ljava/lang/Object;

    const-string v0, "start UsbStorageActivity"

    .line 215
    invoke-static {v0, p2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 216
    new-instance p2, Landroid/content/Intent;

    const-class v0, Lde/telekom/epub/ui/activities/UsbStorageActivity;

    invoke-direct {p2, p1, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 217
    invoke-virtual {p2, v6}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const/16 v0, 0x7d0

    const-string v1, "mountDelay"

    .line 218
    invoke-virtual {p2, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 219
    invoke-virtual {p1, p2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 220
    sput-boolean v4, Lde/telekom/epub/application/ApplicationEnviromentProperties;->connectedToPC:Z

    return-void

    .line 224
    :cond_2
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 225
    sput-boolean v3, Lde/telekom/epub/application/ApplicationEnviromentProperties;->connectedToPC:Z

    return-void

    :cond_3
    const-string v2, "android.intent.action.MEDIA_SHARED"

    .line 229
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    return-void

    :cond_4
    const-string v2, "de.telekom.epub.action.STORAGE_CHANGE_EXTERN"

    .line 240
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v7, "de.telekom.epub.action.STORAGE_CHANGE_INTERN"

    if-nez v5, :cond_7

    .line 241
    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    goto :goto_0

    :cond_5
    const-string p2, "de.telekom.epub.intent.BROADCAST_ACTION_UPDATE_AVAILABLE"

    .line 291
    invoke-virtual {v0, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_6

    .line 292
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefUpdateReminderTimestamp(J)V

    .line 293
    new-instance p2, Landroid/content/Intent;

    const-class v0, Lde/telekom/epub/ui/activities/UpdateActivity;

    invoke-direct {p2, p1, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 294
    invoke-virtual {p2, v6}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 295
    invoke-virtual {p1, p2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    :cond_6
    const-string p1, "android.intent.action.MEDIA_CHECKING"

    .line 296
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_d

    sget-boolean p1, Lde/telekom/epub/ui/activities/UsbStorageActivity;->IS_SHOWING:Z

    goto :goto_1

    .line 242
    :cond_7
    :goto_0
    sget-boolean p1, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p1, :cond_8

    new-array p1, v4, [Ljava/lang/Object;

    aput-object v0, p1, v3

    const-string v5, "onreceive - storage changed!!!!! action= %s"

    .line 243
    invoke-static {v5, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_8
    const-string p1, "internal"

    .line 248
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v5, "external"

    .line 249
    invoke-virtual {p2, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 254
    sget-boolean v5, Lde/telekom/epub/ui/activities/UsbStorageActivity;->firstCreate:Z

    const-string v6, "mounted"

    if-nez v5, :cond_9

    .line 255
    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9

    .line 256
    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_a

    .line 257
    :cond_9
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 258
    invoke-virtual {v6, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 264
    :cond_a
    sget-boolean v2, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v2, :cond_b

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v3

    aput-object p1, v2, v4

    aput-object p2, v2, v1

    const-string p1, "onreceive - storage changed!!!!! action= %s, intstate: %s, extstate: %s"

    .line 265
    invoke-static {p1, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 269
    :cond_b
    invoke-static {}, Lde/telekom/epub/application/Globals;->isHandleUpdateActive()Z

    move-result p1

    if-eqz p1, :cond_c

    new-array p1, v3, [Ljava/lang/Object;

    const-string p2, "isHandleUpdateActivity is true"

    .line 270
    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_1

    .line 272
    :cond_c
    new-instance p1, Lde/telekom/epub/application/receiver/SystemEventReceiver$HiddenLocalDeliverablesWithRemovedContentListener;

    new-instance p2, Lde/telekom/epub/application/receiver/SystemEventReceiver$2;

    invoke-direct {p2, p0}, Lde/telekom/epub/application/receiver/SystemEventReceiver$2;-><init>(Lde/telekom/epub/application/receiver/SystemEventReceiver;)V

    invoke-direct {p1, p0, p2, v3}, Lde/telekom/epub/application/receiver/SystemEventReceiver$HiddenLocalDeliverablesWithRemovedContentListener;-><init>(Lde/telekom/epub/application/receiver/SystemEventReceiver;Ljava/lang/Runnable;Z)V

    .line 273
    invoke-static {p1}, Lde/telekom/epub/business/ContentFacade;->handleDeliverablesWithRemovedContent(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;

    :cond_d
    :goto_1
    return-void

    .line 195
    :cond_e
    sget-boolean p1, Lde/telekom/epub/application/EPubApplication;->isAppCompletelyInitialized:Z

    if-nez p1, :cond_10

    .line 196
    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f

    .line 197
    sput-boolean v4, Lde/telekom/epub/application/EPubApplication;->activateUmsConnectedEventWhenInitReady:Z

    goto :goto_2

    .line 198
    :cond_f
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_10

    .line 199
    sput-boolean v3, Lde/telekom/epub/application/EPubApplication;->activateUmsConnectedEventWhenInitReady:Z

    .line 202
    :cond_10
    :goto_2
    sget-boolean p1, Lde/telekom/epub/application/receiver/SystemEventReceiver;->LOCK_SYSTEM_EVENT_RECEIVER:Z

    if-nez p1, :cond_11

    invoke-static {}, Lde/telekom/epub/application/Globals;->isFileSystemEventsBlocked()Z

    move-result p1

    if-nez p1, :cond_11

    invoke-static {}, Lde/telekom/epub/application/Globals;->isHandleUpdateActive()Z

    move-result p1

    if-eqz p1, :cond_12

    :cond_11
    new-array p1, v3, [Ljava/lang/Object;

    const-string p2, "SystemEventReceiver is currently locked!!!   -->   event will be ignored"

    .line 203
    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_12
    return-void
.end method
