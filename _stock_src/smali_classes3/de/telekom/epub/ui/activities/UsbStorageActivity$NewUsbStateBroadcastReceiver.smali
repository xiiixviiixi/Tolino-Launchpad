.class Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;
.super Landroid/content/BroadcastReceiver;
.source "UsbStorageActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/UsbStorageActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "NewUsbStateBroadcastReceiver"
.end annotation


# instance fields
.field private alreadyDisconnected:Z

.field private extEjected:Z

.field extOldState:Ljava/lang/String;

.field extState:Ljava/lang/String;

.field private intEjected:Z

.field intOldState:Ljava/lang/String;

.field intState:Ljava/lang/String;

.field final synthetic this$0:Lde/telekom/epub/ui/activities/UsbStorageActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/UsbStorageActivity;)V
    .locals 0

    .line 66
    iput-object p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->this$0:Lde/telekom/epub/ui/activities/UsbStorageActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    const/4 p1, 0x1

    .line 72
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->extEjected:Z

    .line 73
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->intEjected:Z

    const/4 p1, 0x0

    .line 74
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->alreadyDisconnected:Z

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/UsbStorageActivity;Lde/telekom/epub/ui/activities/UsbStorageActivity$1;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;-><init>(Lde/telekom/epub/ui/activities/UsbStorageActivity;)V

    return-void
.end method

.method private externalEjected()V
    .locals 3

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "external ejected"

    .line 78
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 79
    iget-object v1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->intState:Ljava/lang/String;

    const-string v2, "shared"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 80
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->this$0:Lde/telekom/epub/ui/activities/UsbStorageActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->access$000(Lde/telekom/epub/ui/activities/UsbStorageActivity;)V

    goto :goto_0

    .line 82
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->this$0:Lde/telekom/epub/ui/activities/UsbStorageActivity;

    invoke-static {v1, v0, v0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->access$100(Lde/telekom/epub/ui/activities/UsbStorageActivity;ZI)V

    :goto_0
    return-void
.end method

.method private internalEjected()V
    .locals 3

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "internal ejected"

    .line 88
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 89
    iget-object v1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->extState:Ljava/lang/String;

    const-string v2, "shared"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 90
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->this$0:Lde/telekom/epub/ui/activities/UsbStorageActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->access$000(Lde/telekom/epub/ui/activities/UsbStorageActivity;)V

    goto :goto_0

    .line 92
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->this$0:Lde/telekom/epub/ui/activities/UsbStorageActivity;

    invoke-static {v1, v0, v0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->access$100(Lde/telekom/epub/ui/activities/UsbStorageActivity;ZI)V

    .line 93
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_CTM_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->isSleeping()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    .line 94
    sput-boolean v0, Lde/telekom/epub/utils/CTMUtil;->fromUsbScreen:Z

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 7

    const-string p1, "internal"

    .line 102
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->intState:Ljava/lang/String;

    const-string p1, "external"

    .line 103
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->extState:Ljava/lang/String;

    const-string p1, "oldInternal"

    .line 104
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->intOldState:Ljava/lang/String;

    const-string p1, "oldExternal"

    .line 105
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->extOldState:Ljava/lang/String;

    .line 106
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 107
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "intent: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-array v1, v0, [Ljava/lang/Object;

    invoke-static {p1, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 108
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "USBStateBroadcastReceiver onReceive action: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-array v1, v0, [Ljava/lang/Object;

    invoke-static {p1, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 111
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v1, "de.telekom.epub.action.STORAGE_CHANGE_INTERN"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const-string v1, "removed"

    const-string v2, "bad_removal"

    const/4 v3, 0x1

    const-string v4, "shared"

    const-string v5, "mounted"

    if-eqz p1, :cond_4

    new-array p1, v0, [Ljava/lang/Object;

    const-string v6, "intern received"

    .line 113
    invoke-static {v6, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 114
    iget-object p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->intState:Ljava/lang/String;

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->intOldState:Ljava/lang/String;

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    new-array p1, v0, [Ljava/lang/Object;

    const-string v6, "USBStateBroadcastReceiver internalEject"

    .line 116
    invoke-static {v6, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 117
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->internalEjected()V

    goto :goto_0

    .line 118
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->intOldState:Ljava/lang/String;

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->intState:Ljava/lang/String;

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 120
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->intEjected:Z

    goto :goto_0

    .line 122
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->intState:Ljava/lang/String;

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->intOldState:Ljava/lang/String;

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 123
    iput-boolean v3, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->intEjected:Z

    .line 126
    invoke-static {}, Lde/telekom/epub/utils/CrashLogging;->moveStoredCrashesFromCacheToSdCard()V

    .line 128
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->extEjected:Z

    if-nez p1, :cond_3

    iget-object p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->extState:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    iget-object p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->extState:Ljava/lang/String;

    .line 129
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 131
    :cond_3
    iget-object p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->this$0:Lde/telekom/epub/ui/activities/UsbStorageActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->finish()V

    .line 136
    :cond_4
    :goto_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v6, "de.telekom.epub.action.STORAGE_CHANGE_EXTERN"

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    new-array p1, v0, [Ljava/lang/Object;

    const-string v6, "extern received"

    .line 138
    invoke-static {v6, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 139
    iget-object p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->extState:Ljava/lang/String;

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    iget-object p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->extOldState:Ljava/lang/String;

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    new-array p1, v0, [Ljava/lang/Object;

    const-string v1, "USBStateBroadcastReceiver externalEject"

    .line 140
    invoke-static {v1, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 141
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->externalEjected()V

    .line 142
    iget-object p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->this$0:Lde/telekom/epub/ui/activities/UsbStorageActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->finish()V

    goto :goto_1

    .line 143
    :cond_5
    iget-object p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->extOldState:Ljava/lang/String;

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    iget-object p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->extState:Ljava/lang/String;

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    .line 144
    invoke-static {}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->environment_getExternalExtSDStorageState()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    new-array p1, v0, [Ljava/lang/Object;

    const-string v1, "external storage was removed"

    .line 145
    invoke-static {v1, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 146
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->externalEjected()V

    .line 147
    iget-object p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->this$0:Lde/telekom/epub/ui/activities/UsbStorageActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->finish()V

    goto :goto_1

    :cond_6
    new-array p1, v0, [Ljava/lang/Object;

    const-string v1, "external storage will be mounted"

    .line 149
    invoke-static {v1, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 150
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->extEjected:Z

    goto :goto_1

    .line 152
    :cond_7
    iget-object p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->extState:Ljava/lang/String;

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    iget-object p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->extOldState:Ljava/lang/String;

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    .line 153
    iput-boolean v3, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->extEjected:Z

    .line 154
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->intEjected:Z

    if-eqz p1, :cond_8

    .line 157
    iget-object p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->this$0:Lde/telekom/epub/ui/activities/UsbStorageActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->finish()V

    .line 162
    :cond_8
    :goto_1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v1, "android.intent.action.UMS_DISCONNECTED"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    new-array p1, v0, [Ljava/lang/Object;

    const-string v1, " ums disconned!"

    .line 163
    invoke-static {v1, p1}, Ltimber/log/Timber;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 164
    invoke-static {}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->environment_getExternalExtSDStorageState()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 165
    iget-object p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->this$0:Lde/telekom/epub/ui/activities/UsbStorageActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->finish()V

    .line 167
    :cond_9
    invoke-static {}, Lde/telekom/epub/utils/storage/StorageStateManager;->isShared()Z

    move-result p1

    if-eqz p1, :cond_a

    .line 168
    iget-object p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->this$0:Lde/telekom/epub/ui/activities/UsbStorageActivity;

    invoke-static {p1, v0, v0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->access$100(Lde/telekom/epub/ui/activities/UsbStorageActivity;ZI)V

    goto :goto_2

    :cond_a
    new-array p1, v0, [Ljava/lang/Object;

    const-string v1, "mounted ist true, weil Ger\u00e4t is bevor Keyguard schon gemounted"

    .line 170
    invoke-static {v1, p1}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 171
    iput-boolean v3, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->alreadyDisconnected:Z

    .line 175
    :cond_b
    :goto_2
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "android.intent.action.epub_keyguard_unlock"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d

    new-array p1, v0, [Ljava/lang/Object;

    const-string p2, "keyguard unlocked, starting share"

    .line 176
    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 177
    invoke-static {}, Lde/telekom/epub/utils/storage/StorageStateManager;->isShared()Z

    move-result p1

    if-nez p1, :cond_c

    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->alreadyDisconnected:Z

    if-nez p1, :cond_c

    .line 178
    iget-object p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->this$0:Lde/telekom/epub/ui/activities/UsbStorageActivity;

    invoke-static {p1, v3, v0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->access$100(Lde/telekom/epub/ui/activities/UsbStorageActivity;ZI)V

    goto :goto_3

    :cond_c
    new-array p1, v0, [Ljava/lang/Object;

    const-string p2, "device connected and disconneted while keyguard active"

    .line 180
    invoke-static {p2, p1}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 181
    iget-object p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->this$0:Lde/telekom/epub/ui/activities/UsbStorageActivity;

    invoke-static {p1, v0, v0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->access$100(Lde/telekom/epub/ui/activities/UsbStorageActivity;ZI)V

    .line 182
    iget-object p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;->this$0:Lde/telekom/epub/ui/activities/UsbStorageActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->finish()V

    :cond_d
    :goto_3
    return-void
.end method
