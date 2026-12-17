.class public Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;
.super Landroid/content/BroadcastReceiver;
.source "UsbUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/utils/UsbUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "UsbReceiver"
.end annotation


# instance fields
.field private final activity:Lde/telekom/epub/ui/activities/BaseActivity;

.field private dialog:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity;)V
    .locals 0

    .line 105
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 106
    iput-object p1, p0, Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    return-void
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;)Lde/telekom/epub/ui/activities/BaseActivity;
    .locals 0

    .line 93
    iget-object p0, p0, Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    return-object p0
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 19

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v0, p2

    .line 115
    invoke-static {}, Lde/telekom/epub/ui/utils/UsbUtils;->access$000()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "UsbReceiver "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 116
    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    const-string v4, "android.intent.action.epub_usb_device_connection"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string/jumbo v4, "status: "

    const-string/jumbo v5, "state"

    if-eqz v3, :cond_1

    .line 117
    invoke-virtual {v0, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 118
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 119
    invoke-static {}, Lde/telekom/epub/ui/utils/UsbUtils;->access$000()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const v0, 0x7f0e03aa

    .line 122
    invoke-virtual {v2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-wide/16 v7, 0x1388

    const/4 v9, 0x0

    move-object/from16 v2, p1

    .line 123
    invoke-static/range {v2 .. v9}, Lde/telekom/epub/ui/dialog/DialogFactory;->createAutoCloseDialogIconOnlyMessage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLandroid/content/DialogInterface$OnCancelListener;)Landroid/app/Dialog;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    iput-object v0, v1, Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;->dialog:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    const v2, 0x7f07014d

    .line 125
    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setDialogImage(I)V

    .line 126
    iget-object v0, v1, Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;->dialog:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->show()V

    goto/16 :goto_7

    .line 128
    :cond_1
    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    const-string v6, "android.intent.action.epub_usb_device_disconnection"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v6, 0x0

    const/4 v7, 0x0

    if-eqz v3, :cond_4

    .line 129
    invoke-virtual {v0, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 130
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 131
    invoke-static {}, Lde/telekom/epub/ui/utils/UsbUtils;->access$000()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 133
    :cond_2
    iget-object v0, v1, Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;->dialog:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 134
    iget-object v0, v1, Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;->dialog:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->dismiss()V

    .line 135
    iput-object v6, v1, Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;->dialog:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    .line 138
    :cond_3
    invoke-static {}, Lde/telekom/epub/application/Globals;->isHandleUpdateActive()Z

    move-result v0

    if-nez v0, :cond_16

    invoke-static {}, Lde/telekom/epub/application/Globals;->isFileSystemEventsBlocked()Z

    move-result v0

    if-nez v0, :cond_16

    .line 139
    new-instance v0, Landroid/content/Intent;

    const-string v3, "de.telekom.epub.intent.BROADCAST_ACTION_KILL_READER"

    invoke-direct {v0, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 140
    invoke-virtual {v2, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    const-wide/16 v3, 0x3e8

    .line 143
    :try_start_0
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    move-object v3, v0

    .line 145
    invoke-virtual {v3}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 148
    :goto_0
    invoke-static {v2, v7}, Lde/telekom/epub/ui/utils/UsbUtils;->broadcastShowProgressDialog(Landroid/content/Context;Z)V

    .line 149
    new-instance v0, Lde/telekom/epub/ui/utils/UsbUtils$HiddenLocalDeliverablesWithRemovedContentListener;

    new-instance v2, Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver$1;

    invoke-direct {v2, v1}, Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver$1;-><init>(Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;)V

    invoke-direct {v0, v2, v7}, Lde/telekom/epub/ui/utils/UsbUtils$HiddenLocalDeliverablesWithRemovedContentListener;-><init>(Ljava/lang/Runnable;Z)V

    .line 150
    invoke-static {v0}, Lde/telekom/epub/business/ContentFacade;->handleDeliverablesWithRemovedContent(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;

    goto/16 :goto_7

    .line 164
    :cond_4
    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    const-string v3, "android.intent.action.epub_begin_send_object"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "path"

    const-string v4, "path: "

    if-eqz v2, :cond_5

    .line 165
    invoke-virtual {v0, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 166
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_16

    .line 167
    invoke-static {}, Lde/telekom/epub/ui/utils/UsbUtils;->access$000()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " begins to send"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_7

    .line 170
    :cond_5
    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    const-string v5, "android.intent.action.epub_end_send_object"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v5, 0x4

    const/4 v8, 0x1

    if-eqz v2, :cond_b

    .line 171
    invoke-virtual {v0, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 172
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 173
    invoke-static {}, Lde/telekom/epub/ui/utils/UsbUtils;->access$000()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " ends to send"

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 177
    :cond_6
    sget-boolean v2, Lde/telekom/epub/ui/activities/BasicViewerActivity;->IS_READING_MODE:Z

    if-eqz v2, :cond_8

    .line 178
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 179
    invoke-static {}, Lde/telekom/epub/ui/utils/UsbUtils;->access$000()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " is not imported because of reading_mode"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    :cond_7
    sput-boolean v8, Lde/telekom/epub/ui/utils/UsbUtils;->HASNEWBOOKTOIMPORT:Z

    goto/16 :goto_7

    .line 183
    :cond_8
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_9

    .line 184
    invoke-static {}, Lde/telekom/epub/ui/utils/UsbUtils;->access$000()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " is imported"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    const-string v2, "/mnt"

    .line 186
    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 187
    invoke-virtual {v0, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 191
    :cond_a
    invoke-static {v0, v7, v6, v6}, Lde/telekom/epub/business/ContentFacade;->addEdataLocallyAsyncByService(Ljava/lang/String;ZLde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/listener/BusinessBaseListener;)Lde/telekom/epub/business/BusinessCall;

    goto/16 :goto_7

    .line 194
    :cond_b
    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    const-string v3, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    const-string v2, "level"

    const/4 v3, -0x1

    .line 196
    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    const-string v4, "scale"

    .line 197
    invoke-virtual {v0, v4, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    if-ltz v2, :cond_c

    if-lez v4, :cond_c

    mul-int/lit8 v3, v2, 0x64

    .line 200
    div-int/2addr v3, v4

    .line 202
    :cond_c
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "-----BATTERY UPDATE-----\nraw Level: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\nscale: "

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\ncalculated level: "

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "BatteryLogs"

    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v2, "plugged"

    .line 204
    invoke-virtual {v0, v2, v7}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_d

    const/4 v4, 0x1

    goto :goto_1

    :cond_d
    const/4 v4, 0x0

    :goto_1
    if-ne v0, v8, :cond_e

    const/4 v0, 0x1

    goto :goto_2

    :cond_e
    const/4 v0, 0x0

    :goto_2
    if-nez v4, :cond_10

    if-eqz v0, :cond_f

    goto :goto_3

    :cond_f
    const/4 v9, 0x0

    goto :goto_4

    :cond_10
    :goto_3
    const/4 v9, 0x1

    .line 211
    :goto_4
    invoke-static {}, Lde/telekom/epub/ui/utils/UsbUtils;->access$000()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "usbCharge "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " acCharge "

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, "batteryPct: "

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 213
    iget-object v0, v1, Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->checkConditions(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_12

    if-eqz v9, :cond_11

    .line 215
    iget-object v0, v1, Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->disable2Stepssuspend(Landroid/content/Context;)V

    goto :goto_5

    .line 217
    :cond_11
    iget-object v0, v1, Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->enable2Stepssuspend(Landroid/content/Context;)V

    .line 222
    :cond_12
    :goto_5
    iget-object v0, v1, Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BaseActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_13

    invoke-static {}, Lde/telekom/epub/ui/utils/UsbUtils;->access$100()Landroid/app/Dialog;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 224
    :try_start_1
    invoke-static {}, Lde/telekom/epub/ui/utils/UsbUtils;->access$100()Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 225
    invoke-static {}, Lde/telekom/epub/ui/utils/UsbUtils;->access$100()Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 226
    invoke-static {v6}, Lde/telekom/epub/ui/utils/UsbUtils;->access$102(Landroid/app/Dialog;)Landroid/app/Dialog;
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_6

    :catch_1
    move-exception v0

    .line 229
    invoke-static {}, Lde/telekom/epub/ui/utils/UsbUtils;->access$000()Ljava/lang/String;

    move-result-object v4

    const-string v6, "Unable to dismiss dialog, activity already destroyed?"

    invoke-static {v4, v6, v0}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 233
    :cond_13
    :goto_6
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isBatteryLowWarningAndSelectionEnabled()Z

    move-result v0

    if-eqz v0, :cond_15

    const/16 v4, 0x1e

    if-gt v3, v4, :cond_15

    if-nez v9, :cond_15

    .line 235
    sget-boolean v6, Lde/telekom/epub/ui/activities/UsbStorageActivity;->IS_SHOWING:Z

    if-nez v6, :cond_15

    .line 236
    invoke-static {}, Lde/telekom/epub/ui/utils/UsbUtils;->access$200()Z

    move-result v0

    if-nez v0, :cond_16

    iget-object v0, v1, Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    if-eqz v0, :cond_16

    .line 238
    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->stopSuspendLeavePreloading(Landroid/app/Activity;)V

    .line 239
    invoke-static {v8}, Lde/telekom/epub/utils/ScreenHelper;->setEpubDialogOpened(Z)V

    .line 242
    iget-object v0, v1, Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    const v2, 0x7f0e00d5

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/activities/BaseActivity;->getString(I)Ljava/lang/String;

    move-result-object v10

    .line 243
    iget-object v0, v1, Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    const v2, 0x7f0e00d3

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/activities/BaseActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 245
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "${PRODUCT_NAME}"

    .line 243
    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v11

    .line 246
    iget-object v0, v1, Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    const v2, 0x7f0e01af

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/activities/BaseActivity;->getString(I)Ljava/lang/String;

    move-result-object v14

    .line 247
    new-instance v15, Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver$2;

    invoke-direct {v15, v1}, Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver$2;-><init>(Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;)V

    .line 258
    iget-object v9, v1, Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-static/range {v9 .. v18}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/utils/UsbUtils;->access$102(Landroid/app/Dialog;)Landroid/app/Dialog;

    .line 260
    iget-object v0, v1, Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BaseActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_14

    .line 261
    invoke-static {}, Lde/telekom/epub/ui/utils/UsbUtils;->access$100()Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :cond_14
    new-array v0, v8, [Ljava/lang/Object;

    .line 263
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v7

    const-string/jumbo v2, "show warning dialog for level < %s"

    invoke-static {v2, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_7

    :cond_15
    new-array v4, v7, [Ljava/lang/Object;

    const-string v6, "battery status is > 30 show warning dialog by next time"

    .line 266
    invoke-static {v6, v4}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    new-array v4, v5, [Ljava/lang/Object;

    .line 267
    invoke-static {}, Lde/telekom/epub/ui/utils/UsbUtils;->access$200()Z

    move-result v5

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    aput-object v5, v4, v7

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v4, v8

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    aput-object v3, v4, v2

    const/4 v2, 0x3

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    aput-object v0, v4, v2

    const-string v0, "isWarningDialogWasShowed = %s, level = %s, connected = %s warningEnabled = %s"

    invoke-static {v0, v4}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 268
    invoke-static {v7}, Lde/telekom/epub/ui/utils/UsbUtils;->access$202(Z)Z

    :cond_16
    :goto_7
    return-void
.end method
