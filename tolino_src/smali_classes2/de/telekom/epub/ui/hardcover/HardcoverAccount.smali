.class public final Lde/telekom/epub/ui/hardcover/HardcoverAccount;
.super Ljava/lang/Object;
.source "HardcoverAccount.java"


# static fields
.field private static final AUTO_THROTTLE_MS:J = 0xea60L

.field private static final TAG:Ljava/lang/String; = "TOLINO_HARDCOVER"

.field private static lastAutoAttempt:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 19
    const-wide/16 v0, 0x0

    sput-wide v0, Lde/telekom/epub/ui/hardcover/HardcoverAccount;->lastAutoAttempt:J

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;)V
    .registers 1

    .line 16
    invoke-static {p0}, Lde/telekom/epub/ui/hardcover/HardcoverAccount;->confirmSignOut(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$100(Landroid/content/Context;Z)V
    .registers 2

    .line 16
    invoke-static {p0, p1}, Lde/telekom/epub/ui/hardcover/HardcoverAccount;->maybeSync(Landroid/content/Context;Z)V

    return-void
.end method

.method private static confirmSignOut(Landroid/app/Activity;)V
    .registers 4

    .line 83
    :try_start_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Sign out of Hardcover?"

    .line 84
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Reading status and progress will stop syncing to Hardcover until you sign in again."

    .line 85
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Sign out"

    new-instance v2, Lde/telekom/epub/ui/hardcover/HardcoverAccount$3;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/hardcover/HardcoverAccount$3;-><init>(Landroid/app/Activity;)V

    .line 86
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string v0, "Cancel"

    .line 94
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 95
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_26
    .catchall {:try_start_0 .. :try_end_26} :catchall_27

    .line 98
    goto :goto_40

    .line 96
    :catchall_27
    move-exception p0

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sign out dialog failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "TOLINO_HARDCOVER"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    :goto_40
    return-void
.end method

.method private static isWifiConnected(Landroid/content/Context;)Z
    .registers 3

    .line 116
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "wifi"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/WifiManager;

    .line 117
    if-eqz p0, :cond_21

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v1

    if-nez v1, :cond_12

    goto :goto_21

    .line 118
    :cond_12
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object p0

    .line 119
    if-eqz p0, :cond_20

    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result p0
    :try_end_1c
    .catchall {:try_start_1 .. :try_end_1c} :catchall_22

    const/4 v1, -0x1

    if-eq p0, v1, :cond_20

    const/4 v0, 0x1

    :cond_20
    return v0

    .line 117
    :cond_21
    :goto_21
    return v0

    .line 120
    :catchall_22
    move-exception p0

    .line 121
    return v0
.end method

.method private static maybeSync(Landroid/content/Context;Z)V
    .registers 8

    .line 102
    if-nez p0, :cond_3

    return-void

    .line 103
    :cond_3
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 104
    invoke-static {p0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->isLoggedIn(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_e

    return-void

    .line 105
    :cond_e
    if-nez p1, :cond_17

    invoke-static {p0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->autoSync(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_17

    return-void

    .line 106
    :cond_17
    invoke-static {}, Lde/telekom/epub/ui/hardcover/HardcoverSync;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_1e

    return-void

    .line 107
    :cond_1e
    invoke-static {p0}, Lde/telekom/epub/ui/hardcover/HardcoverAccount;->isWifiConnected(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_25

    return-void

    .line 108
    :cond_25
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 109
    if-nez p1, :cond_37

    sget-wide v2, Lde/telekom/epub/ui/hardcover/HardcoverAccount;->lastAutoAttempt:J

    sub-long v2, v0, v2

    const-wide/32 v4, 0xea60

    cmp-long p1, v2, v4

    if-gez p1, :cond_37

    return-void

    .line 110
    :cond_37
    sput-wide v0, Lde/telekom/epub/ui/hardcover/HardcoverAccount;->lastAutoAttempt:J

    .line 111
    const/4 p1, 0x0

    invoke-static {p0, p1}, Lde/telekom/epub/ui/hardcover/HardcoverSync;->runAsync(Landroid/content/Context;Lde/telekom/epub/ui/hardcover/HardcoverSync$Listener;)V

    .line 112
    return-void
.end method

.method public static onHomeResume(Landroid/app/Activity;)V
    .registers 2

    .line 77
    if-nez p0, :cond_3

    return-void

    .line 78
    :cond_3
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lde/telekom/epub/ui/hardcover/HardcoverAccount;->maybeSync(Landroid/content/Context;Z)V

    .line 79
    return-void
.end method

.method public static wire(Landroid/app/Activity;)V
    .registers 9

    .line 26
    if-nez p0, :cond_3

    return-void

    .line 27
    :cond_3
    const-string v0, "account_menu_activity_hardcover_button"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/hardcover/HardcoverUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    .line 28
    if-nez v0, :cond_c

    return-void

    .line 29
    :cond_c
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 30
    if-nez v0, :cond_13

    return-void

    .line 31
    :cond_13
    nop

    .line 32
    const-string v1, "account_menu_activity_hardcover_title"

    invoke-static {p0, v1}, Lde/telekom/epub/ui/hardcover/HardcoverUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    .line 31
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 33
    nop

    .line 34
    const-string v2, "account_menu_activity_hardcover_desc"

    invoke-static {p0, v2}, Lde/telekom/epub/ui/hardcover/HardcoverUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    .line 33
    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 35
    nop

    .line 36
    const-string v3, "account_menu_activity_hardcover_settings"

    invoke-static {p0, v3}, Lde/telekom/epub/ui/hardcover/HardcoverUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    .line 35
    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 37
    invoke-static {p0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->isLoggedIn(Landroid/content/Context;)Z

    move-result v4

    .line 38
    const-string v5, "Hardcover"

    if-eqz v1, :cond_43

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 39
    :cond_43
    if-eqz v2, :cond_74

    .line 40
    if-eqz v4, :cond_6f

    .line 41
    invoke-static {p0}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->username(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 42
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Connected as "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_5d

    move-object v5, v1

    :cond_5d
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, ". Tap to sign out."

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 44
    goto :goto_74

    .line 45
    :cond_6f
    const-string v1, "Not connected. Tap to sign in and sync books."

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 48
    :cond_74
    :goto_74
    if-eqz v3, :cond_87

    .line 49
    if-eqz v4, :cond_7a

    const/4 v1, 0x0

    goto :goto_7c

    :cond_7a
    const/16 v1, 0x8

    :goto_7c
    invoke-virtual {v3, v1}, Landroid/view/View;->setVisibility(I)V

    .line 50
    new-instance v1, Lde/telekom/epub/ui/hardcover/HardcoverAccount$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/hardcover/HardcoverAccount$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v3, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 57
    :cond_87
    new-instance v1, Lde/telekom/epub/ui/hardcover/HardcoverAccount$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/hardcover/HardcoverAccount$2;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 73
    return-void
.end method
