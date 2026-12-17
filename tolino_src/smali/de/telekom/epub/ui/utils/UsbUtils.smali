.class public Lde/telekom/epub/ui/utils/UsbUtils;
.super Ljava/lang/Object;
.source "UsbUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;,
        Lde/telekom/epub/ui/utils/UsbUtils$HiddenLocalDeliverablesWithRemovedContentListener;
    }
.end annotation


# static fields
.field public static HASNEWBOOKTOIMPORT:Z = false

.field private static final LOG_TAG:Ljava/lang/String;

.field public static final UPDATE_BATTERY:I = 0x32

.field private static final WARNING:I = 0x1e

.field private static isWarningDialogWasShowed:Z = false

.field private static warningDialog:Landroid/app/Dialog;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 277
    const-class v0, Lde/telekom/epub/ui/utils/UsbUtils;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/utils/UsbUtils;->LOG_TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 280
    sput-object v0, Lde/telekom/epub/ui/utils/UsbUtils;->warningDialog:Landroid/app/Dialog;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 41
    sget-object v0, Lde/telekom/epub/ui/utils/UsbUtils;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100()Landroid/app/Dialog;
    .locals 1

    .line 41
    sget-object v0, Lde/telekom/epub/ui/utils/UsbUtils;->warningDialog:Landroid/app/Dialog;

    return-object v0
.end method

.method static synthetic access$102(Landroid/app/Dialog;)Landroid/app/Dialog;
    .locals 0

    .line 41
    sput-object p0, Lde/telekom/epub/ui/utils/UsbUtils;->warningDialog:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$200()Z
    .locals 1

    .line 41
    sget-boolean v0, Lde/telekom/epub/ui/utils/UsbUtils;->isWarningDialogWasShowed:Z

    return v0
.end method

.method static synthetic access$202(Z)Z
    .locals 0

    .line 41
    sput-boolean p0, Lde/telekom/epub/ui/utils/UsbUtils;->isWarningDialogWasShowed:Z

    return p0
.end method

.method public static broadcastShowProgressDialog(Landroid/content/Context;Z)V
    .locals 2

    .line 284
    new-instance v0, Landroid/content/Intent;

    const-string v1, "de.telekom.epub.intent.BROADCAST_ACTION_PROGRESS_DIALOG"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "de.telekom.epub.intent.EXTRA_BOOLEAN_SHOW_PROGRESS_DIALOG"

    .line 285
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 286
    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method public static checkBatteryBeforeUpdate(Lde/telekom/epub/ui/activities/UpdateActivity;)Z
    .locals 11

    .line 300
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 301
    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/activities/UpdateActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "level"

    const/4 v2, -0x1

    .line 303
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    const-string v3, "scale"

    .line 304
    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    if-ltz v1, :cond_0

    if-lez v0, :cond_0

    mul-int/lit8 v1, v1, 0x64

    .line 307
    div-int v2, v1, v0

    .line 309
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 310
    sget-object v0, Lde/telekom/epub/ui/utils/UsbUtils;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "batteryPct: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    const/16 v0, 0x32

    if-ge v2, v0, :cond_3

    const v0, 0x7f0e00d6

    .line 313
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v0, 0x7f0e00d4

    .line 314
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const v0, 0x7f0e01af

    .line 315
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 317
    new-instance v7, Lde/telekom/epub/ui/utils/UsbUtils$1;

    invoke-direct {v7}, Lde/telekom/epub/ui/utils/UsbUtils$1;-><init>()V

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v1, p0

    .line 324
    invoke-static/range {v1 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    .line 326
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/UpdateActivity;->isFinishing()Z

    move-result p0

    if-nez p0, :cond_2

    .line 327
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :cond_2
    const/4 p0, 0x0

    return p0

    :cond_3
    const/4 p0, 0x1

    return p0
.end method

.method public static getBatteryFillPercentage(Landroid/app/Activity;)I
    .locals 3

    .line 343
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 344
    invoke-virtual {p0, v1, v0}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object p0

    const-string v0, "level"

    const/4 v1, -0x1

    .line 346
    invoke-virtual {p0, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    const-string v2, "scale"

    .line 347
    invoke-virtual {p0, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p0

    if-ltz v0, :cond_0

    if-lez p0, :cond_0

    mul-int/lit8 v0, v0, 0x64

    .line 350
    div-int/2addr v0, p0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 352
    :goto_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result p0

    if-eqz p0, :cond_1

    .line 353
    sget-object p0, Lde/telekom/epub/ui/utils/UsbUtils;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "batteryPercentage: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return v0
.end method

.method public static getBatteryStatus(Landroid/content/Context;)I
    .locals 2

    .line 359
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 360
    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object p0

    const-string/jumbo v0, "status"

    const/4 v1, -0x1

    .line 361
    invoke-virtual {p0, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static isCharging(Landroid/content/Context;)Z
    .locals 3

    .line 365
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 366
    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object p0

    const-string v0, "plugged"

    const/4 v1, -0x1

    .line 368
    invoke-virtual {p0, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-ne p0, v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-ne p0, v1, :cond_1

    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    if-nez p0, :cond_2

    if-eqz v2, :cond_3

    :cond_2
    const/4 v0, 0x1

    :cond_3
    return v0
.end method

.method public static isConnected(Landroid/content/Context;)Z
    .locals 2

    .line 379
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.hardware.usb.action.USB_STATE"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object p0

    .line 380
    invoke-virtual {p0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p0

    const-string v0, "connected"

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method
