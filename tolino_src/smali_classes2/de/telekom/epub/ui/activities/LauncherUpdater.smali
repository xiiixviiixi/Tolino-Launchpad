.class public final Lde/telekom/epub/ui/activities/LauncherUpdater;
.super Ljava/lang/Object;
.source "LauncherUpdater.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/LauncherUpdater$Progress;,
        Lde/telekom/epub/ui/activities/LauncherUpdater$UpdateException;
    }
.end annotation


# static fields
.field private static final API_URL:Ljava/lang/String; = "https://api.github.com/repos/xiiixviiixi/Tolino-Launchpad/releases/latest"

.field private static final ASSET_NAME:Ljava/lang/String; = "TolinoLaunchpad.apk"

.field private static final CHECK_INTERVAL_MS:J = 0x5265c00L

.field private static final KEY_LAST_CHECK:Ljava/lang/String; = "last_check"

.field private static final KEY_LAST_VERSION:Ljava/lang/String; = "last_version"

.field private static final KEY_PENDING_PATH:Ljava/lang/String; = "pending_path"

.field private static final KEY_PENDING_VERSION:Ljava/lang/String; = "pending_version"

.field private static final MAIN:Landroid/os/Handler;

.field private static final MAX_APK_BYTES:J = 0x5000000L

.field private static final MAX_JSON_BYTES:J = 0x80000L

.field private static final PREFS:Ljava/lang/String; = "tolino_update"

.field private static final RETRY_MS:J = 0x1b7740L

.field private static final TAG:Ljava/lang/String; = "TOLINO_UPDATE"

.field private static final USER_AGENT:Ljava/lang/String; = "TolinoLaunchpad-Updater/1.0 (Android 4.4.2)"

.field private static sBusy:Z

.field private static sDialogShowing:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 73
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lde/telekom/epub/ui/activities/LauncherUpdater;->MAIN:Landroid/os/Handler;

    .line 74
    const/4 v0, 0x0

    sput-boolean v0, Lde/telekom/epub/ui/activities/LauncherUpdater;->sBusy:Z

    .line 75
    sput-boolean v0, Lde/telekom/epub/ui/activities/LauncherUpdater;->sDialogShowing:Z

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;J)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 57
    invoke-static {p0, p1, p2}, Lde/telekom/epub/ui/activities/LauncherUpdater;->fetchText(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1000(Ljava/lang/String;Ljava/io/File;Lde/telekom/epub/ui/activities/LauncherUpdater$Progress;)J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 57
    invoke-static {p0, p1, p2}, Lde/telekom/epub/ui/activities/LauncherUpdater;->downloadFile(Ljava/lang/String;Ljava/io/File;Lde/telekom/epub/ui/activities/LauncherUpdater$Progress;)J

    move-result-wide p0

    return-wide p0
.end method

.method static synthetic access$102(Z)Z
    .registers 1

    .line 57
    sput-boolean p0, Lde/telekom/epub/ui/activities/LauncherUpdater;->sBusy:Z

    return p0
.end method

.method static synthetic access$1100(Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/ui/activities/LauncherUpdater$UpdateException;
        }
    .end annotation

    .line 57
    invoke-static {p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/LauncherUpdater;->validateApk(Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1200(Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;)V
    .registers 3

    .line 57
    invoke-static {p0, p1, p2}, Lde/telekom/epub/ui/activities/LauncherUpdater;->launchInstaller(Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1300(Landroid/content/Context;)V
    .registers 1

    .line 57
    invoke-static {p0}, Lde/telekom/epub/ui/activities/LauncherUpdater;->clearPending(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$1400(Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;)V
    .registers 3

    .line 57
    invoke-static {p0, p1, p2}, Lde/telekom/epub/ui/activities/LauncherUpdater;->openInstaller(Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    .line 57
    invoke-static {p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/LauncherUpdater;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 57
    invoke-static {p0, p1, p2}, Lde/telekom/epub/ui/activities/LauncherUpdater;->showSimpleDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 57
    invoke-static {p0}, Lde/telekom/epub/ui/activities/LauncherUpdater;->stripV(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500(Ljava/lang/String;Ljava/lang/String;)I
    .registers 2

    .line 57
    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/LauncherUpdater;->compareVersions(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$600(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 57
    invoke-static {p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/LauncherUpdater;->showUpdateDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$700()Landroid/os/Handler;
    .registers 1

    .line 57
    sget-object v0, Lde/telekom/epub/ui/activities/LauncherUpdater;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$800(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 57
    invoke-static {p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/LauncherUpdater;->startDownload(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$902(Z)Z
    .registers 1

    .line 57
    sput-boolean p0, Lde/telekom/epub/ui/activities/LauncherUpdater;->sDialogShowing:Z

    return p0
.end method

.method private static applyTls(Ljavax/net/ssl/HttpsURLConnection;)V
    .registers 8

    .line 762
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "de.telekom.epub.ui.news.Tls12SocketFactory"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 763
    const-string v2, "apply"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Ljavax/net/ssl/HttpsURLConnection;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    aput-object p0, v2, v6

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1c
    .catchall {:try_start_1 .. :try_end_1c} :catchall_1d

    .line 764
    return-void

    .line 765
    :catchall_1d
    move-exception v1

    .line 766
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Tls12SocketFactory not available: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TOLINO_UPDATE"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 769
    :try_start_36
    const-string v1, "TLSv1.2"

    invoke-static {v1}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v1

    .line 771
    invoke-static {}, Ljavax/net/ssl/TrustManagerFactory;->getDefaultAlgorithm()Ljava/lang/String;

    move-result-object v3

    .line 770
    invoke-static {v3}, Ljavax/net/ssl/TrustManagerFactory;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/TrustManagerFactory;

    move-result-object v3

    .line 772
    move-object v4, v0

    check-cast v4, Ljava/security/KeyStore;

    invoke-virtual {v3, v0}, Ljavax/net/ssl/TrustManagerFactory;->init(Ljava/security/KeyStore;)V

    .line 773
    invoke-virtual {v3}, Ljavax/net/ssl/TrustManagerFactory;->getTrustManagers()[Ljavax/net/ssl/TrustManager;

    move-result-object v3

    invoke-virtual {v1, v0, v3, v0}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 774
    invoke-virtual {v1}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V
    :try_end_58
    .catchall {:try_start_36 .. :try_end_58} :catchall_59

    .line 777
    goto :goto_70

    .line 775
    :catchall_59
    move-exception p0

    .line 776
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "TLS 1.2 setup failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 778
    :goto_70
    return-void
.end method

.method public static checkManual(Landroid/app/Activity;)V
    .registers 5

    .line 175
    if-nez p0, :cond_3

    .line 176
    return-void

    .line 178
    :cond_3
    const-string v0, "Check for updates"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "launcher_update_check_button"

    invoke-static {p0, v3, v0, v2}, Lde/telekom/epub/ui/activities/LauncherUpdater;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 179
    sget-boolean v2, Lde/telekom/epub/ui/activities/LauncherUpdater;->sBusy:Z

    if-eqz v2, :cond_1a

    .line 180
    const-string p0, "TOLINO_UPDATE"

    const-string v0, "manual check ignored: busy"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    return-void

    .line 183
    :cond_1a
    invoke-static {p0}, Lde/telekom/epub/ui/activities/LauncherUpdater;->isOnline(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_2e

    .line 184
    new-array v1, v1, [Ljava/lang/Object;

    .line 185
    const-string v2, "launcher_update_no_connection"

    const-string v3, "No internet connection. Connect to Wi-Fi and try again."

    invoke-static {p0, v2, v3, v1}, Lde/telekom/epub/ui/activities/LauncherUpdater;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 184
    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/activities/LauncherUpdater;->showSimpleDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 187
    return-void

    .line 189
    :cond_2e
    const-string v0, "tolino_update"

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 190
    const/4 v1, 0x1

    invoke-static {p0}, Lde/telekom/epub/ui/activities/LauncherUpdater;->currentVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v1, v0, v2}, Lde/telekom/epub/ui/activities/LauncherUpdater;->startCheck(Landroid/app/Activity;ZLandroid/content/SharedPreferences;Ljava/lang/String;)V

    .line 191
    return-void
.end method

.method public static checkOnStart(Landroid/app/Activity;)V
    .registers 12

    .line 92
    const-string v0, "TOLINO_UPDATE"

    if-eqz p0, :cond_c7

    sget-boolean v1, Lde/telekom/epub/ui/activities/LauncherUpdater;->sBusy:Z

    if-eqz v1, :cond_a

    goto/16 :goto_c7

    .line 95
    :cond_a
    invoke-static {p0}, Lde/telekom/epub/ui/activities/LauncherUpdater;->currentVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 96
    if-nez v1, :cond_11

    .line 97
    return-void

    .line 99
    :cond_11
    const-string v2, "tolino_update"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 100
    const-string v4, "pending_version"

    const-string v5, ""

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 101
    const-string v6, "pending_path"

    invoke-interface {v2, v6, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 102
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_93

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_93

    .line 103
    invoke-static {v4, v1}, Lde/telekom/epub/ui/activities/LauncherUpdater;->compareVersions(Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    if-gtz v7, :cond_3c

    .line 104
    invoke-static {p0}, Lde/telekom/epub/ui/activities/LauncherUpdater;->clearPending(Landroid/content/Context;)V

    goto :goto_93

    .line 106
    :cond_3c
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 107
    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v6

    if-nez v6, :cond_4b

    .line 108
    invoke-static {p0}, Lde/telekom/epub/ui/activities/LauncherUpdater;->clearPending(Landroid/content/Context;)V

    goto :goto_93

    .line 109
    :cond_4b
    invoke-static {p0}, Lde/telekom/epub/ui/activities/LauncherUpdater;->unknownSourcesEnabled(Landroid/content/Context;)Z

    move-result v6

    if-eqz v6, :cond_8f

    .line 111
    :try_start_51
    invoke-static {p0, v7, v4, v1}, Lde/telekom/epub/ui/activities/LauncherUpdater;->validateApk(Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 112
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "pending update ready; opening installer version="

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    invoke-static {p0}, Lde/telekom/epub/ui/activities/LauncherUpdater;->clearPending(Landroid/content/Context;)V

    .line 114
    invoke-static {p0, v7, v4}, Lde/telekom/epub/ui/activities/LauncherUpdater;->launchInstaller(Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;)V
    :try_end_70
    .catchall {:try_start_51 .. :try_end_70} :catchall_71

    .line 115
    return-void

    .line 116
    :catchall_71
    move-exception v4

    .line 117
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "pending update invalid: "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    invoke-static {p0}, Lde/telekom/epub/ui/activities/LauncherUpdater;->clearPending(Landroid/content/Context;)V

    .line 119
    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    .line 120
    goto :goto_93

    .line 122
    :cond_8f
    invoke-static {p0, v4}, Lde/telekom/epub/ui/activities/LauncherUpdater;->showAllowUnknownSourcesDialog(Landroid/app/Activity;Ljava/lang/String;)V

    .line 123
    return-void

    .line 127
    :cond_93
    :goto_93
    const-string v0, "last_check"

    const-wide/16 v6, 0x0

    invoke-interface {v2, v0, v6, v7}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v8

    .line 128
    const-string v0, "last_version"

    invoke-interface {v2, v0, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 129
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 130
    cmp-long v10, v8, v6

    if-lez v10, :cond_bc

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_bc

    cmp-long v0, v4, v8

    if-ltz v0, :cond_bc

    sub-long/2addr v4, v8

    const-wide/32 v6, 0x5265c00

    cmp-long v0, v4, v6

    if-gez v0, :cond_bc

    .line 132
    return-void

    .line 134
    :cond_bc
    invoke-static {p0}, Lde/telekom/epub/ui/activities/LauncherUpdater;->isOnline(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_c3

    .line 135
    return-void

    .line 137
    :cond_c3
    invoke-static {p0, v3, v2, v1}, Lde/telekom/epub/ui/activities/LauncherUpdater;->startCheck(Landroid/app/Activity;ZLandroid/content/SharedPreferences;Ljava/lang/String;)V

    .line 138
    return-void

    .line 93
    :cond_c7
    :goto_c7
    return-void
.end method

.method private static clearPending(Landroid/content/Context;)V
    .registers 3

    .line 841
    :try_start_0
    const-string v0, "tolino_update"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "pending_version"

    .line 842
    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "pending_path"

    .line 843
    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 844
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_1a
    .catchall {:try_start_0 .. :try_end_1a} :catchall_1b

    .line 847
    goto :goto_34

    .line 845
    :catchall_1b
    move-exception p0

    .line 846
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "clear pending failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "TOLINO_UPDATE"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 848
    :goto_34
    return-void
.end method

.method private static compareVersions(Ljava/lang/String;Ljava/lang/String;)I
    .registers 7

    .line 873
    invoke-static {p0}, Lde/telekom/epub/ui/activities/LauncherUpdater;->parseVersion(Ljava/lang/String;)[I

    move-result-object p0

    .line 874
    invoke-static {p1}, Lde/telekom/epub/ui/activities/LauncherUpdater;->parseVersion(Ljava/lang/String;)[I

    move-result-object p1

    .line 875
    array-length v0, p0

    array-length v1, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 876
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_10
    if-ge v2, v0, :cond_2b

    .line 877
    array-length v3, p0

    if-ge v2, v3, :cond_18

    aget v3, p0, v2

    goto :goto_19

    :cond_18
    const/4 v3, 0x0

    .line 878
    :goto_19
    array-length v4, p1

    if-ge v2, v4, :cond_1f

    aget v4, p1, v2

    goto :goto_20

    :cond_1f
    const/4 v4, 0x0

    .line 879
    :goto_20
    if-eq v3, v4, :cond_28

    .line 880
    if-ge v3, v4, :cond_26

    const/4 p0, -0x1

    goto :goto_27

    :cond_26
    const/4 p0, 0x1

    :goto_27
    return p0

    .line 876
    :cond_28
    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    .line 883
    :cond_2b
    return v1
.end method

.method private static currentVersion(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 797
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 798
    iget-object v0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    if-nez v0, :cond_14

    const-string p0, ""

    goto :goto_16

    :cond_14
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_16
    .catchall {:try_start_0 .. :try_end_16} :catchall_17

    :goto_16
    return-object p0

    .line 799
    :catchall_17
    move-exception p0

    .line 800
    const/4 p0, 0x0

    return-object p0
.end method

.method private static downloadFile(Ljava/lang/String;Ljava/io/File;Lde/telekom/epub/ui/activities/LauncherUpdater$Progress;)J
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 670
    move-object/from16 v1, p2

    .line 671
    const/4 v2, 0x0

    move-object/from16 v0, p0

    const/4 v3, 0x0

    :goto_6
    const/16 v4, 0x8

    if-ge v3, v4, :cond_19a

    .line 672
    nop

    .line 674
    const/4 v4, 0x0

    :try_start_c
    new-instance v5, Ljava/net/URL;

    invoke-direct {v5, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v5

    .line 675
    instance-of v6, v5, Ljava/net/HttpURLConnection;

    if-eqz v6, :cond_177

    .line 678
    check-cast v5, Ljava/net/HttpURLConnection;
    :try_end_1b
    .catchall {:try_start_c .. :try_end_1b} :catchall_190

    .line 679
    :try_start_1b
    instance-of v6, v5, Ljavax/net/ssl/HttpsURLConnection;

    if-eqz v6, :cond_25

    .line 680
    move-object v6, v5

    check-cast v6, Ljavax/net/ssl/HttpsURLConnection;

    invoke-static {v6}, Lde/telekom/epub/ui/activities/LauncherUpdater;->applyTls(Ljavax/net/ssl/HttpsURLConnection;)V

    .line 682
    :cond_25
    invoke-virtual {v5, v2}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 683
    const/16 v6, 0x3a98

    invoke-virtual {v5, v6}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 684
    const/16 v6, 0x7530

    invoke-virtual {v5, v6}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 685
    const-string v6, "User-Agent"

    const-string v7, "TolinoLaunchpad-Updater/1.0 (Android 4.4.2)"

    invoke-virtual {v5, v6, v7}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 686
    const-string v6, "Accept"

    const-string v7, "application/octet-stream, */*"

    invoke-virtual {v5, v6, v7}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 687
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v6

    .line 688
    const/16 v7, 0x12d

    if-eq v6, v7, :cond_146

    const/16 v7, 0x12e

    if-eq v6, v7, :cond_146

    const/16 v7, 0x12f

    if-eq v6, v7, :cond_146

    const/16 v7, 0x133

    if-eq v6, v7, :cond_146

    const/16 v7, 0x134

    if-ne v6, v7, :cond_5c

    move-object/from16 v11, p1

    goto/16 :goto_148

    .line 696
    :cond_5c
    const/16 v0, 0xc8

    if-ne v6, v0, :cond_12d

    .line 699
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v0
    :try_end_64
    .catchall {:try_start_1b .. :try_end_64} :catchall_173

    int-to-long v6, v0

    .line 700
    const-string v0, "File too large"

    const-wide/32 v8, 0x5000000

    cmp-long v3, v6, v8

    if-gtz v3, :cond_127

    .line 703
    :try_start_6e
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3
    :try_end_72
    .catchall {:try_start_6e .. :try_end_72} :catchall_173

    .line 704
    nop

    .line 706
    :try_start_73
    new-instance v10, Ljava/io/FileOutputStream;

    move-object/from16 v11, p1

    invoke-direct {v10, v11}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_7a
    .catchall {:try_start_73 .. :try_end_7a} :catchall_116

    .line 707
    const/16 v4, 0x4000

    :try_start_7c
    new-array v4, v4, [B

    .line 708
    nop

    .line 709
    const/4 v13, -0x1

    const-wide/16 v14, 0x0

    .line 711
    :goto_82
    invoke-virtual {v3, v4}, Ljava/io/InputStream;->read([B)I

    move-result v11
    :try_end_86
    .catchall {:try_start_7c .. :try_end_86} :catchall_110

    if-lez v11, :cond_bb

    .line 712
    move-object/from16 v16, v3

    int-to-long v2, v11

    add-long/2addr v14, v2

    .line 713
    cmp-long v2, v14, v8

    if-gtz v2, :cond_b5

    .line 716
    const/4 v2, 0x0

    :try_start_91
    invoke-virtual {v10, v4, v2, v11}, Ljava/io/FileOutputStream;->write([BII)V

    .line 717
    const-wide/16 v11, 0x0

    cmp-long v3, v6, v11

    if-lez v3, :cond_b2

    if-eqz v1, :cond_b2

    .line 718
    const-wide/16 v11, 0x64

    mul-long v11, v11, v14

    div-long/2addr v11, v6

    long-to-int v3, v11

    .line 719
    const/16 v11, 0x64

    if-le v3, v11, :cond_a8

    .line 720
    const/16 v3, 0x64

    .line 722
    :cond_a8
    if-eq v3, v13, :cond_af

    .line 723
    nop

    .line 724
    invoke-interface {v1, v3}, Lde/telekom/epub/ui/activities/LauncherUpdater$Progress;->onProgress(I)V

    move v13, v3

    .line 726
    :cond_af
    move-object/from16 v3, v16

    goto :goto_82

    .line 711
    :cond_b2
    move-object/from16 v3, v16

    goto :goto_82

    .line 714
    :cond_b5
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 728
    :cond_bb
    move-object/from16 v16, v3

    invoke-virtual {v10}, Ljava/io/FileOutputStream;->flush()V

    .line 729
    const-wide/16 v0, 0x0

    cmp-long v2, v14, v0

    if-lez v2, :cond_106

    .line 732
    cmp-long v2, v6, v0

    if-lez v2, :cond_f2

    cmp-long v0, v14, v6

    if-nez v0, :cond_cf

    goto :goto_f2

    .line 733
    :cond_cf
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Size mismatch: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_f2
    .catchall {:try_start_91 .. :try_end_f2} :catchall_10e

    .line 735
    :cond_f2
    :goto_f2
    nop

    .line 737
    nop

    .line 739
    :try_start_f4
    invoke-virtual {v10}, Ljava/io/FileOutputStream;->close()V
    :try_end_f7
    .catchall {:try_start_f4 .. :try_end_f7} :catchall_f8

    .line 741
    goto :goto_f9

    .line 740
    :catchall_f8
    move-exception v0

    .line 744
    :goto_f9
    :try_start_f9
    invoke-virtual/range {v16 .. v16}, Ljava/io/InputStream;->close()V
    :try_end_fc
    .catchall {:try_start_f9 .. :try_end_fc} :catchall_fd

    .line 746
    goto :goto_fe

    .line 745
    :catchall_fd
    move-exception v0

    .line 749
    :goto_fe
    if-eqz v5, :cond_105

    .line 751
    :try_start_100
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_103
    .catchall {:try_start_100 .. :try_end_103} :catchall_104

    .line 753
    goto :goto_105

    .line 752
    :catchall_104
    move-exception v0

    .line 735
    :cond_105
    :goto_105
    return-wide v14

    .line 730
    :cond_106
    :try_start_106
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Empty file"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_10e
    .catchall {:try_start_106 .. :try_end_10e} :catchall_10e

    .line 737
    :catchall_10e
    move-exception v0

    goto :goto_113

    :catchall_110
    move-exception v0

    move-object/from16 v16, v3

    :goto_113
    move-object v1, v0

    move-object v4, v10

    goto :goto_11a

    :catchall_116
    move-exception v0

    move-object/from16 v16, v3

    move-object v1, v0

    :goto_11a
    if-eqz v4, :cond_121

    .line 739
    :try_start_11c
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_11f
    .catchall {:try_start_11c .. :try_end_11f} :catchall_120

    .line 741
    goto :goto_121

    .line 740
    :catchall_120
    move-exception v0

    .line 744
    :cond_121
    :goto_121
    :try_start_121
    invoke-virtual/range {v16 .. v16}, Ljava/io/InputStream;->close()V
    :try_end_124
    .catchall {:try_start_121 .. :try_end_124} :catchall_125

    .line 746
    goto :goto_126

    .line 745
    :catchall_125
    move-exception v0

    .line 747
    :goto_126
    :try_start_126
    throw v1

    .line 701
    :cond_127
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 697
    :cond_12d
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HTTP "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 688
    :cond_146
    move-object/from16 v11, p1

    .line 689
    :goto_148
    const-string v4, "Location"

    invoke-virtual {v5, v4}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 690
    if-eqz v4, :cond_16b

    .line 693
    new-instance v6, Ljava/net/URL;

    new-instance v7, Ljava/net/URL;

    invoke-direct {v7, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-direct {v6, v7, v4}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v4
    :try_end_15e
    .catchall {:try_start_126 .. :try_end_15e} :catchall_173

    .line 749
    if-eqz v5, :cond_166

    .line 751
    :try_start_160
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_163
    .catchall {:try_start_160 .. :try_end_163} :catchall_164

    .line 753
    :goto_163
    goto :goto_166

    .line 752
    :catchall_164
    move-exception v0

    goto :goto_163

    .line 671
    :cond_166
    :goto_166
    add-int/lit8 v3, v3, 0x1

    move-object v0, v4

    goto/16 :goto_6

    .line 691
    :cond_16b
    :try_start_16b
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Redirect without location"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_173
    .catchall {:try_start_16b .. :try_end_173} :catchall_173

    .line 749
    :catchall_173
    move-exception v0

    move-object v1, v0

    move-object v4, v5

    goto :goto_192

    .line 676
    :cond_177
    :try_start_177
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Not HTTP: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_190
    .catchall {:try_start_177 .. :try_end_190} :catchall_190

    .line 749
    :catchall_190
    move-exception v0

    move-object v1, v0

    :goto_192
    if-eqz v4, :cond_199

    .line 751
    :try_start_194
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_197
    .catchall {:try_start_194 .. :try_end_197} :catchall_198

    .line 753
    goto :goto_199

    .line 752
    :catchall_198
    move-exception v0

    .line 755
    :cond_199
    :goto_199
    throw v1

    .line 757
    :cond_19a
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Too many redirects"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_1a3

    :goto_1a2
    throw v0

    :goto_1a3
    goto :goto_1a2
.end method

.method private static fetchText(Ljava/lang/String;J)Ljava/lang/String;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 608
    nop

    .line 609
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_3
    const/16 v2, 0x8

    if-ge v1, v2, :cond_10c

    .line 610
    nop

    .line 612
    const/4 v2, 0x0

    :try_start_9
    new-instance v3, Ljava/net/URL;

    invoke-direct {v3, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v3

    .line 613
    instance-of v4, v3, Ljava/net/HttpURLConnection;

    if-eqz v4, :cond_ea

    .line 616
    check-cast v3, Ljava/net/HttpURLConnection;
    :try_end_18
    .catchall {:try_start_9 .. :try_end_18} :catchall_103

    .line 617
    :try_start_18
    instance-of v2, v3, Ljavax/net/ssl/HttpsURLConnection;

    if-eqz v2, :cond_22

    .line 618
    move-object v2, v3

    check-cast v2, Ljavax/net/ssl/HttpsURLConnection;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/LauncherUpdater;->applyTls(Ljavax/net/ssl/HttpsURLConnection;)V

    .line 620
    :cond_22
    invoke-virtual {v3, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 621
    const/16 v2, 0x3a98

    invoke-virtual {v3, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 622
    const/16 v2, 0x7530

    invoke-virtual {v3, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 623
    const-string v2, "User-Agent"

    const-string v4, "TolinoLaunchpad-Updater/1.0 (Android 4.4.2)"

    invoke-virtual {v3, v2, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 624
    const-string v2, "Accept"

    const-string v4, "application/vnd.github+json, application/json, */*"

    invoke-virtual {v3, v2, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 625
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    .line 626
    const/16 v4, 0x12d

    if-eq v2, v4, :cond_bd

    const/16 v4, 0x12e

    if-eq v2, v4, :cond_bd

    const/16 v4, 0x12f

    if-eq v2, v4, :cond_bd

    const/16 v4, 0x133

    if-eq v2, v4, :cond_bd

    const/16 v4, 0x134

    if-ne v2, v4, :cond_56

    goto :goto_bd

    .line 634
    :cond_56
    const/16 p0, 0xc8

    if-lt v2, p0, :cond_a4

    const/16 p0, 0x12c

    if-ge v2, p0, :cond_a4

    .line 637
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0
    :try_end_62
    .catchall {:try_start_18 .. :try_end_62} :catchall_e7

    .line 639
    :try_start_62
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 640
    const/16 v2, 0x2000

    new-array v2, v2, [B

    .line 642
    const-wide/16 v4, 0x0

    .line 643
    :goto_6d
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v6

    if-lez v6, :cond_85

    .line 644
    int-to-long v7, v6

    add-long/2addr v4, v7

    .line 645
    cmp-long v7, v4, p1

    if-gtz v7, :cond_7d

    .line 648
    invoke-virtual {v1, v2, v0, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_6d

    .line 646
    :cond_7d
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Response too large"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 650
    :cond_85
    new-instance p1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p2

    const-string v0, "UTF-8"

    invoke-direct {p1, p2, v0}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_90
    .catchall {:try_start_62 .. :try_end_90} :catchall_9d

    .line 653
    :try_start_90
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_93
    .catchall {:try_start_90 .. :try_end_93} :catchall_94

    .line 655
    goto :goto_95

    .line 654
    :catchall_94
    move-exception p0

    .line 658
    :goto_95
    if-eqz v3, :cond_9c

    .line 660
    :try_start_97
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_9a
    .catchall {:try_start_97 .. :try_end_9a} :catchall_9b

    .line 662
    goto :goto_9c

    .line 661
    :catchall_9b
    move-exception p0

    .line 650
    :cond_9c
    :goto_9c
    return-object p1

    .line 652
    :catchall_9d
    move-exception p1

    .line 653
    :try_start_9e
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_a1
    .catchall {:try_start_9e .. :try_end_a1} :catchall_a2

    .line 655
    goto :goto_a3

    .line 654
    :catchall_a2
    move-exception p0

    .line 656
    :goto_a3
    :try_start_a3
    throw p1

    .line 635
    :cond_a4
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "HTTP "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 627
    :cond_bd
    :goto_bd
    const-string v2, "Location"

    invoke-virtual {v3, v2}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 628
    if-eqz v2, :cond_df

    .line 631
    new-instance v4, Ljava/net/URL;

    new-instance v5, Ljava/net/URL;

    invoke-direct {v5, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-direct {v4, v5, v2}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_d3
    .catchall {:try_start_a3 .. :try_end_d3} :catchall_e7

    .line 658
    if-eqz v3, :cond_db

    .line 660
    :try_start_d5
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_d8
    .catchall {:try_start_d5 .. :try_end_d8} :catchall_d9

    .line 662
    :goto_d8
    goto :goto_db

    .line 661
    :catchall_d9
    move-exception v2

    goto :goto_d8

    .line 609
    :cond_db
    :goto_db
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_3

    .line 629
    :cond_df
    :try_start_df
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Redirect without location"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_e7
    .catchall {:try_start_df .. :try_end_e7} :catchall_e7

    .line 658
    :catchall_e7
    move-exception p0

    move-object v2, v3

    goto :goto_104

    .line 614
    :cond_ea
    :try_start_ea
    new-instance p1, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Not HTTP: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_103
    .catchall {:try_start_ea .. :try_end_103} :catchall_103

    .line 658
    :catchall_103
    move-exception p0

    :goto_104
    if-eqz v2, :cond_10b

    .line 660
    :try_start_106
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_109
    .catchall {:try_start_106 .. :try_end_109} :catchall_10a

    .line 662
    goto :goto_10b

    .line 661
    :catchall_10a
    move-exception p1

    .line 664
    :cond_10b
    :goto_10b
    throw p0

    .line 666
    :cond_10c
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Too many redirects"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_115

    :goto_114
    throw p0

    :goto_115
    goto :goto_114
.end method

.method public static installInfoButton(Landroid/app/Activity;)V
    .registers 8

    .line 142
    const-string v0, "TOLINO_UPDATE"

    if-nez p0, :cond_5

    .line 143
    return-void

    .line 146
    :cond_5
    :try_start_5
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "device_info_activity_update_button"

    const-string v3, "id"

    .line 147
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 146
    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 148
    if-nez v1, :cond_18

    .line 149
    return-void

    .line 151
    :cond_18
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 152
    if-nez v1, :cond_1f

    .line 153
    return-void

    .line 155
    :cond_1f
    instance-of v2, v1, Landroid/widget/TextView;

    const/4 v3, 0x0

    if-eqz v2, :cond_34

    .line 156
    move-object v2, v1

    check-cast v2, Landroid/widget/TextView;

    const-string v4, "launcher_update_check_button"

    const-string v5, "Check for updates"

    new-array v6, v3, [Ljava/lang/Object;

    .line 157
    invoke-static {p0, v4, v5, v6}, Lde/telekom/epub/ui/activities/LauncherUpdater;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 156
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 159
    :cond_34
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 160
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/view/View;->setEnabled(Z)V

    .line 161
    new-instance v2, Lde/telekom/epub/ui/activities/LauncherUpdater$1;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/activities/LauncherUpdater$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 167
    const-string p0, "info update button hooked"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_48
    .catchall {:try_start_5 .. :try_end_48} :catchall_49

    .line 170
    goto :goto_60

    .line 168
    :catchall_49
    move-exception p0

    .line 169
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "info update button hook failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 171
    :goto_60
    return-void
.end method

.method private static isDestroyed(Landroid/app/Activity;)Z
    .registers 3

    .line 815
    const/4 v0, 0x1

    if-nez p0, :cond_4

    .line 816
    return v0

    .line 818
    :cond_4
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_b

    .line 819
    return v0

    .line 822
    :cond_b
    :try_start_b
    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result p0
    :try_end_f
    .catchall {:try_start_b .. :try_end_f} :catchall_10

    return p0

    .line 823
    :catchall_10
    move-exception p0

    .line 824
    const/4 p0, 0x0

    return p0
.end method

.method private static isOnline(Landroid/content/Context;)Z
    .registers 3

    .line 852
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "connectivity"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    .line 854
    if-nez p0, :cond_d

    const/4 p0, 0x0

    goto :goto_11

    :cond_d
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object p0

    .line 855
    :goto_11
    if-eqz p0, :cond_1a

    invoke-virtual {p0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result p0
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_1b

    if-eqz p0, :cond_1a

    const/4 v0, 0x1

    :cond_1a
    return v0

    .line 856
    :catchall_1b
    move-exception p0

    .line 857
    return v0
.end method

.method private static launchInstaller(Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;)V
    .registers 5

    .line 482
    if-eqz p1, :cond_24

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_24

    .line 488
    :cond_9
    invoke-static {p0}, Lde/telekom/epub/ui/activities/LauncherUpdater;->unknownSourcesEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1d

    .line 489
    invoke-static {p0, p2, p1}, Lde/telekom/epub/ui/activities/LauncherUpdater;->savePending(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V

    .line 490
    const-string p1, "TOLINO_UPDATE"

    const-string v0, "unknown sources disabled; asking user to enable it"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 491
    invoke-static {p0, p2}, Lde/telekom/epub/ui/activities/LauncherUpdater;->showAllowUnknownSourcesDialog(Landroid/app/Activity;Ljava/lang/String;)V

    .line 492
    return-void

    .line 494
    :cond_1d
    invoke-static {p0}, Lde/telekom/epub/ui/activities/LauncherUpdater;->clearPending(Landroid/content/Context;)V

    .line 495
    invoke-static {p0, p1, p2}, Lde/telekom/epub/ui/activities/LauncherUpdater;->launchVerifiedInstaller(Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;)V

    .line 496
    return-void

    .line 483
    :cond_24
    :goto_24
    const-string p1, "Update failed"

    const/4 p2, 0x0

    new-array v0, p2, [Ljava/lang/Object;

    const-string v1, "launcher_update_failed_title"

    invoke-static {p0, v1, p1, v0}, Lde/telekom/epub/ui/activities/LauncherUpdater;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-array p2, p2, [Ljava/lang/Object;

    .line 484
    const-string v0, "launcher_update_bad_file"

    const-string v1, "The downloaded update file is not valid."

    invoke-static {p0, v0, v1, p2}, Lde/telekom/epub/ui/activities/LauncherUpdater;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 483
    invoke-static {p0, p1, p2}, Lde/telekom/epub/ui/activities/LauncherUpdater;->showSimpleDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 486
    return-void
.end method

.method private static launchVerifiedInstaller(Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;)V
    .registers 8

    .line 550
    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_2
    invoke-virtual {p1, v0, v1}, Ljava/io/File;->setReadable(ZZ)Z

    .line 551
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 552
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lde/telekom/epub/ui/activities/LauncherUpdater$11;

    invoke-direct {v4, v2, p0, p1, p2}, Lde/telekom/epub/ui/activities/LauncherUpdater$11;-><init>(Landroid/content/Context;Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;)V

    const-string p1, "LauncherUpdater-flush"

    invoke-direct {v3, v4, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 568
    invoke-virtual {v3, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 569
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V
    :try_end_1b
    .catchall {:try_start_2 .. :try_end_1b} :catchall_1c

    .line 576
    goto :goto_63

    .line 570
    :catchall_1c
    move-exception p1

    .line 571
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "installer launch failed: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "TOLINO_UPDATE"

    invoke-static {v0, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 572
    new-array p2, v1, [Ljava/lang/Object;

    .line 573
    const-string v0, "launcher_update_failed_title"

    const-string v2, "Update failed"

    invoke-static {p0, v0, v2, p2}, Lde/telekom/epub/ui/activities/LauncherUpdater;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-array v1, v1, [Ljava/lang/Object;

    .line 574
    const-string v2, "launcher_update_installer_missing"

    const-string v3, "The package installer was not found."

    invoke-static {p0, v2, v3, v1}, Lde/telekom/epub/ui/activities/LauncherUpdater;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 572
    invoke-static {p0, p2, p1}, Lde/telekom/epub/ui/activities/LauncherUpdater;->showSimpleDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 577
    :goto_63
    return-void
.end method

.method private static openInstaller(Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;)V
    .registers 12

    .line 581
    const-string v0, "The package installer was not found."

    const-string v1, "launcher_update_installer_missing"

    const-string v2, "Update failed"

    const-string v3, "launcher_update_failed_title"

    const-string v4, "TOLINO_UPDATE"

    const/4 v5, 0x0

    :try_start_b
    new-instance v6, Landroid/content/Intent;

    const-string v7, "android.intent.action.VIEW"

    invoke-direct {v6, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 582
    invoke-static {p1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v7

    const-string v8, "application/vnd.android.package-archive"

    invoke-virtual {v6, v7, v8}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 584
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v7

    invoke-virtual {v7, v6, v5}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_39

    .line 585
    new-array p1, v5, [Ljava/lang/Object;

    .line 586
    invoke-static {p0, v3, v2, p1}, Lde/telekom/epub/ui/activities/LauncherUpdater;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-array p2, v5, [Ljava/lang/Object;

    .line 587
    invoke-static {p0, v1, v0, p2}, Lde/telekom/epub/ui/activities/LauncherUpdater;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 585
    invoke-static {p0, p1, p2}, Lde/telekom/epub/ui/activities/LauncherUpdater;->showSimpleDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 589
    return-void

    .line 591
    :cond_39
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "starting installer: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v7, " version="

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 592
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_67

    .line 593
    invoke-virtual {p0, v6}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_73

    .line 595
    :cond_67
    const/high16 p1, 0x10000000

    invoke-virtual {v6, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 596
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v6}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_73
    .catchall {:try_start_b .. :try_end_73} :catchall_74

    .line 604
    :goto_73
    goto :goto_b1

    .line 598
    :catchall_74
    move-exception p1

    .line 599
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "installer launch failed: "

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v4, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 600
    new-array p2, v5, [Ljava/lang/Object;

    .line 601
    invoke-static {p0, v3, v2, p2}, Lde/telekom/epub/ui/activities/LauncherUpdater;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    new-array v3, v5, [Ljava/lang/Object;

    .line 602
    invoke-static {p0, v1, v0, v3}, Lde/telekom/epub/ui/activities/LauncherUpdater;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 600
    invoke-static {p0, p2, p1}, Lde/telekom/epub/ui/activities/LauncherUpdater;->showSimpleDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 605
    :goto_b1
    return-void
.end method

.method private static parseVersion(Ljava/lang/String;)[I
    .registers 6

    .line 887
    invoke-static {p0}, Lde/telekom/epub/ui/activities/LauncherUpdater;->stripV(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 888
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 889
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_27

    .line 890
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 891
    const/16 v4, 0x30

    if-lt v3, v4, :cond_1d

    const/16 v4, 0x39

    if-le v3, v4, :cond_21

    :cond_1d
    const/16 v4, 0x2e

    if-ne v3, v4, :cond_27

    .line 892
    :cond_21
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 889
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 897
    :cond_27
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\."

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 898
    array-length v0, p0

    new-array v0, v0, [I

    .line 899
    const/4 v2, 0x0

    :goto_35
    array-length v3, p0

    if-ge v2, v3, :cond_47

    .line 901
    :try_start_38
    aget-object v3, p0, v2

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    aput v3, v0, v2
    :try_end_40
    .catchall {:try_start_38 .. :try_end_40} :catchall_41

    .line 904
    goto :goto_44

    .line 902
    :catchall_41
    move-exception v3

    .line 903
    aput v1, v0, v2

    .line 899
    :goto_44
    add-int/lit8 v2, v2, 0x1

    goto :goto_35

    .line 906
    :cond_47
    return-object v0
.end method

.method private static sameSignatures([Landroid/content/pm/Signature;[Landroid/content/pm/Signature;)Z
    .registers 7

    .line 781
    const/4 v0, 0x0

    if-eqz p0, :cond_4e

    if-eqz p1, :cond_4e

    array-length v1, p0

    if-eqz v1, :cond_4e

    array-length v1, p1

    if-nez v1, :cond_c

    goto :goto_4e

    .line 784
    :cond_c
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 785
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 786
    const/4 v3, 0x0

    :goto_17
    array-length v4, p0

    if-ge v3, v4, :cond_26

    .line 787
    aget-object v4, p0, v3

    invoke-virtual {v4}, Landroid/content/pm/Signature;->toCharsString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 786
    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    .line 789
    :cond_26
    const/4 p0, 0x0

    :goto_27
    array-length v3, p1

    if-ge p0, v3, :cond_36

    .line 790
    aget-object v3, p1, p0

    invoke-virtual {v3}, Landroid/content/pm/Signature;->toCharsString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 789
    add-int/lit8 p0, p0, 0x1

    goto :goto_27

    .line 792
    :cond_36
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p0

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result p1

    if-ne p0, p1, :cond_4d

    invoke-interface {v1, v2}, Ljava/util/List;->containsAll(Ljava/util/Collection;)Z

    move-result p0

    if-eqz p0, :cond_4d

    invoke-interface {v2, v1}, Ljava/util/List;->containsAll(Ljava/util/Collection;)Z

    move-result p0

    if-eqz p0, :cond_4d

    const/4 v0, 0x1

    :cond_4d
    return v0

    .line 782
    :cond_4e
    :goto_4e
    return v0
.end method

.method private static savePending(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V
    .registers 5

    .line 830
    :try_start_0
    const-string v0, "tolino_update"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "pending_version"

    .line 831
    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "pending_path"

    .line 832
    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 833
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_1e
    .catchall {:try_start_0 .. :try_end_1e} :catchall_1f

    .line 836
    goto :goto_38

    .line 834
    :catchall_1f
    move-exception p0

    .line 835
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "save pending failed: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TOLINO_UPDATE"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 837
    :goto_38
    return-void
.end method

.method private static showAllowUnknownSourcesDialog(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 7

    .line 499
    if-eqz p0, :cond_86

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_86

    sget-boolean v0, Lde/telekom/epub/ui/activities/LauncherUpdater;->sDialogShowing:Z

    if-nez v0, :cond_86

    invoke-static {p0}, Lde/telekom/epub/ui/activities/LauncherUpdater;->isDestroyed(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_86

    .line 503
    :cond_13
    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_15
    sput-boolean v0, Lde/telekom/epub/ui/activities/LauncherUpdater;->sDialogShowing:Z

    .line 504
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 505
    const-string v2, "launcher_update_allow_sources_title"

    const-string v3, "Allow installation"

    new-array v4, v1, [Ljava/lang/Object;

    invoke-static {p0, v2, v3, v4}, Lde/telekom/epub/ui/activities/LauncherUpdater;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 507
    const-string v2, "launcher_update_allow_sources_message"

    const-string v3, "To install the update, turn on \"Unknown sources\" in Settings > Security. Tap Open settings, turn it on, then return to Tolino Launchpad."

    new-array v4, v1, [Ljava/lang/Object;

    invoke-static {p0, v2, v3, v4}, Lde/telekom/epub/ui/activities/LauncherUpdater;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 510
    const-string v2, "launcher_update_open_settings"

    const-string v3, "Open settings"

    new-array v4, v1, [Ljava/lang/Object;

    invoke-static {p0, v2, v3, v4}, Lde/telekom/epub/ui/activities/LauncherUpdater;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lde/telekom/epub/ui/activities/LauncherUpdater$8;

    invoke-direct {v3, p1, p0}, Lde/telekom/epub/ui/activities/LauncherUpdater$8;-><init>(Ljava/lang/String;Landroid/app/Activity;)V

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 524
    const-string p1, "launcher_update_later"

    const-string v2, "Later"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {p0, p1, v2, v3}, Lde/telekom/epub/ui/activities/LauncherUpdater;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Lde/telekom/epub/ui/activities/LauncherUpdater$9;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/activities/LauncherUpdater$9;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, p1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 533
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 534
    new-instance p1, Lde/telekom/epub/ui/activities/LauncherUpdater$10;

    invoke-direct {p1}, Lde/telekom/epub/ui/activities/LauncherUpdater$10;-><init>()V

    invoke-virtual {p0, p1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 540
    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V
    :try_end_69
    .catchall {:try_start_15 .. :try_end_69} :catchall_6a

    .line 544
    goto :goto_85

    .line 541
    :catchall_6a
    move-exception p0

    .line 542
    sput-boolean v1, Lde/telekom/epub/ui/activities/LauncherUpdater;->sDialogShowing:Z

    .line 543
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "allow sources dialog failed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TOLINO_UPDATE"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 545
    :goto_85
    return-void

    .line 500
    :cond_86
    :goto_86
    return-void
.end method

.method private static showProgress(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Landroid/app/ProgressDialog;
    .registers 4

    .line 926
    :try_start_0
    new-instance v0, Landroid/app/ProgressDialog;

    invoke-direct {v0, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    .line 927
    invoke-virtual {v0, p1}, Landroid/app/ProgressDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 928
    invoke-virtual {v0, p2}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 929
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/app/ProgressDialog;->setProgressStyle(I)V

    .line 930
    const/16 p0, 0x64

    invoke-virtual {v0, p0}, Landroid/app/ProgressDialog;->setMax(I)V

    .line 931
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/app/ProgressDialog;->setProgress(I)V

    .line 932
    invoke-virtual {v0, p0}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 933
    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V
    :try_end_1e
    .catchall {:try_start_0 .. :try_end_1e} :catchall_1f

    .line 934
    return-object v0

    .line 935
    :catchall_1f
    move-exception p0

    .line 936
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "progress dialog failed: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TOLINO_UPDATE"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 937
    const/4 p0, 0x0

    return-object p0
.end method

.method private static showSimpleDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 942
    if-eqz p0, :cond_56

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_56

    .line 946
    :cond_9
    const/4 v0, 0x1

    :try_start_a
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 947
    invoke-virtual {v1, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 948
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v1, "launcher_update_ok"

    const-string v2, "OK"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    .line 949
    invoke-static {p0, v1, v2, v3}, Lde/telekom/epub/ui/activities/LauncherUpdater;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 950
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 951
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_2e
    .catchall {:try_start_a .. :try_end_2e} :catchall_2f

    .line 958
    goto :goto_55

    .line 952
    :catchall_2f
    move-exception p1

    .line 953
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "dialog failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "TOLINO_UPDATE"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 955
    :try_start_48
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_53
    .catchall {:try_start_48 .. :try_end_53} :catchall_54

    .line 957
    goto :goto_55

    .line 956
    :catchall_54
    move-exception p0

    .line 959
    :goto_55
    return-void

    .line 943
    :cond_56
    :goto_56
    return-void
.end method

.method private static showSpinner(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Landroid/app/ProgressDialog;
    .registers 4

    .line 911
    :try_start_0
    new-instance v0, Landroid/app/ProgressDialog;

    invoke-direct {v0, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    .line 912
    invoke-virtual {v0, p1}, Landroid/app/ProgressDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 913
    invoke-virtual {v0, p2}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 914
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 915
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 916
    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V
    :try_end_16
    .catchall {:try_start_0 .. :try_end_16} :catchall_17

    .line 917
    return-object v0

    .line 918
    :catchall_17
    move-exception p0

    .line 919
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "spinner failed: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TOLINO_UPDATE"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 920
    const/4 p0, 0x0

    return-object p0
.end method

.method private static showUpdateDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 10

    .line 297
    if-eqz p0, :cond_95

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_95

    sget-boolean v0, Lde/telekom/epub/ui/activities/LauncherUpdater;->sDialogShowing:Z

    if-eqz v0, :cond_e

    goto/16 :goto_95

    .line 300
    :cond_e
    invoke-static {p0}, Lde/telekom/epub/ui/activities/LauncherUpdater;->isDestroyed(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 301
    return-void

    .line 304
    :cond_15
    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_17
    sput-boolean v0, Lde/telekom/epub/ui/activities/LauncherUpdater;->sDialogShowing:Z

    .line 305
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 306
    const-string v3, "launcher_update_title"

    const-string v4, "Update available"

    new-array v5, v1, [Ljava/lang/Object;

    invoke-static {p0, v3, v4, v5}, Lde/telekom/epub/ui/activities/LauncherUpdater;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 307
    const-string v3, "launcher_update_message"

    const-string v4, "Tolino Launchpad %1$s is available.\nYou have version %2$s.\n\nYour books, settings and data stay on the device."

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    aput-object p1, v5, v1

    aput-object p3, v5, v0

    invoke-static {p0, v3, v4, v5}, Lde/telekom/epub/ui/activities/LauncherUpdater;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 311
    const-string v0, "launcher_update_now"

    const-string v3, "Update"

    new-array v4, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v3, v4}, Lde/telekom/epub/ui/activities/LauncherUpdater;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Lde/telekom/epub/ui/activities/LauncherUpdater$3;

    invoke-direct {v3, p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/LauncherUpdater$3;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v0, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 319
    const-string p2, "launcher_update_later"

    const-string p3, "Later"

    new-array v0, v1, [Ljava/lang/Object;

    invoke-static {p0, p2, p3, v0}, Lde/telekom/epub/ui/activities/LauncherUpdater;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance p2, Lde/telekom/epub/ui/activities/LauncherUpdater$4;

    invoke-direct {p2, p1}, Lde/telekom/epub/ui/activities/LauncherUpdater$4;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 327
    new-instance p0, Lde/telekom/epub/ui/activities/LauncherUpdater$5;

    invoke-direct {p0}, Lde/telekom/epub/ui/activities/LauncherUpdater$5;-><init>()V

    invoke-virtual {v2, p0}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    .line 333
    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 334
    new-instance p1, Lde/telekom/epub/ui/activities/LauncherUpdater$6;

    invoke-direct {p1}, Lde/telekom/epub/ui/activities/LauncherUpdater$6;-><init>()V

    invoke-virtual {p0, p1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 340
    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V
    :try_end_78
    .catchall {:try_start_17 .. :try_end_78} :catchall_79

    .line 344
    goto :goto_94

    .line 341
    :catchall_79
    move-exception p0

    .line 342
    sput-boolean v1, Lde/telekom/epub/ui/activities/LauncherUpdater;->sDialogShowing:Z

    .line 343
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "update dialog failed: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TOLINO_UPDATE"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 345
    :goto_94
    return-void

    .line 298
    :cond_95
    :goto_95
    return-void
.end method

.method private static startCheck(Landroid/app/Activity;ZLandroid/content/SharedPreferences;Ljava/lang/String;)V
    .registers 13

    .line 195
    const/4 v0, 0x1

    sput-boolean v0, Lde/telekom/epub/ui/activities/LauncherUpdater;->sBusy:Z

    .line 196
    if-eqz p1, :cond_20

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    .line 197
    const-string v3, "launcher_update_check_button"

    const-string v4, "Check for updates"

    invoke-static {p0, v3, v4, v2}, Lde/telekom/epub/ui/activities/LauncherUpdater;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    .line 198
    const-string v3, "launcher_update_checking"

    const-string v4, "Checking for updates..."

    invoke-static {p0, v3, v4, v1}, Lde/telekom/epub/ui/activities/LauncherUpdater;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 196
    invoke-static {p0, v2, v1}, Lde/telekom/epub/ui/activities/LauncherUpdater;->showSpinner(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Landroid/app/ProgressDialog;

    move-result-object v1

    move-object v4, v1

    goto :goto_22

    .line 198
    :cond_20
    const/4 v1, 0x0

    move-object v4, v1

    .line 199
    :goto_22
    new-instance v1, Ljava/lang/Thread;

    new-instance v8, Lde/telekom/epub/ui/activities/LauncherUpdater$2;

    move-object v2, v8

    move-object v3, p3

    move-object v5, p2

    move v6, p1

    move-object v7, p0

    invoke-direct/range {v2 .. v7}, Lde/telekom/epub/ui/activities/LauncherUpdater$2;-><init>(Ljava/lang/String;Landroid/app/ProgressDialog;Landroid/content/SharedPreferences;ZLandroid/app/Activity;)V

    const-string p0, "LauncherUpdater-check"

    invoke-direct {v1, v8, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 291
    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 292
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 293
    return-void
.end method

.method private static startDownload(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 14

    .line 349
    sget-boolean v0, Lde/telekom/epub/ui/activities/LauncherUpdater;->sBusy:Z

    if-eqz v0, :cond_5

    .line 350
    return-void

    .line 352
    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, Lde/telekom/epub/ui/activities/LauncherUpdater;->sBusy:Z

    .line 353
    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    .line 354
    const-string v3, "launcher_update_title"

    const-string v4, "Update available"

    invoke-static {p0, v3, v4, v2}, Lde/telekom/epub/ui/activities/LauncherUpdater;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-array v3, v0, [Ljava/lang/Object;

    aput-object p1, v3, v1

    .line 355
    const-string v1, "launcher_update_downloading"

    const-string v4, "Downloading update %1$s..."

    invoke-static {p0, v1, v4, v3}, Lde/telekom/epub/ui/activities/LauncherUpdater;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 353
    invoke-static {p0, v2, v1}, Lde/telekom/epub/ui/activities/LauncherUpdater;->showProgress(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Landroid/app/ProgressDialog;

    move-result-object v6

    .line 357
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    .line 358
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lde/telekom/epub/ui/activities/LauncherUpdater$7;

    move-object v3, v2

    move-object v5, p2

    move-object v7, p0

    move-object v8, p1

    move-object v9, p3

    invoke-direct/range {v3 .. v9}, Lde/telekom/epub/ui/activities/LauncherUpdater$7;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/app/ProgressDialog;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "LauncherUpdater-download"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 442
    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 443
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 444
    return-void
.end method

.method private static stripV(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 862
    if-nez p0, :cond_5

    .line 863
    const-string p0, ""

    return-object p0

    .line 865
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 866
    const-string v0, "v"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_19

    const-string v0, "V"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 867
    :cond_19
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 869
    :cond_1e
    return-object p0
.end method

.method private static varargs text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 7

    .line 963
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "string"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 964
    if-eqz p1, :cond_1f

    .line 965
    if-eqz p3, :cond_1a

    array-length v0, p3

    if-lez v0, :cond_1a

    .line 966
    invoke-virtual {p0, p1, p3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 968
    :cond_1a
    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0
    :try_end_1e
    .catchall {:try_start_0 .. :try_end_1e} :catchall_20

    return-object p0

    .line 971
    :cond_1f
    goto :goto_21

    .line 970
    :catchall_20
    move-exception p0

    .line 972
    :goto_21
    if-eqz p3, :cond_2c

    array-length p0, p3

    if-lez p0, :cond_2c

    .line 974
    :try_start_26
    invoke-static {p2, p3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0
    :try_end_2a
    .catchall {:try_start_26 .. :try_end_2a} :catchall_2b

    return-object p0

    .line 975
    :catchall_2b
    move-exception p0

    .line 978
    :cond_2c
    return-object p2
.end method

.method private static unknownSourcesEnabled(Landroid/content/Context;)Z
    .registers 4

    .line 806
    const/4 v0, 0x1

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "install_non_market_apps"

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_11

    if-eqz p0, :cond_f

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    return v0

    .line 808
    :catchall_11
    move-exception p0

    .line 809
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unknown sources read failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "TOLINO_UPDATE"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 810
    return v0
.end method

.method private static validateApk(Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/ui/activities/LauncherUpdater$UpdateException;
        }
    .end annotation

    .line 449
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 450
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    const/16 v1, 0x40

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1
    :try_end_e
    .catch Lde/telekom/epub/ui/activities/LauncherUpdater$UpdateException; {:try_start_0 .. :try_end_e} :catch_b3
    .catchall {:try_start_0 .. :try_end_e} :catchall_99

    .line 452
    const-string v2, "The downloaded update file is not valid."

    const-string v3, "launcher_update_bad_file"

    const/4 v4, 0x0

    if-eqz p1, :cond_8d

    .line 456
    :try_start_15
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_81

    .line 460
    iget-object v2, p1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    .line 461
    if-eqz v2, :cond_54

    invoke-static {v2, p2}, Lde/telekom/epub/ui/activities/LauncherUpdater;->compareVersions(Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    if-nez v3, :cond_54

    .line 462
    invoke-static {v2, p3}, Lde/telekom/epub/ui/activities/LauncherUpdater;->compareVersions(Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    if-lez v3, :cond_54

    .line 466
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p2

    .line 468
    iget-object p2, p2, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    iget-object p1, p1, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    invoke-static {p2, p1}, Lde/telekom/epub/ui/activities/LauncherUpdater;->sameSignatures([Landroid/content/pm/Signature;[Landroid/content/pm/Signature;)Z

    move-result p1

    if-eqz p1, :cond_44

    .line 473
    return-object v2

    .line 469
    :cond_44
    new-instance p1, Lde/telekom/epub/ui/activities/LauncherUpdater$UpdateException;

    const-string p2, "launcher_update_bad_signature"

    const-string p3, "The update file is not signed with the same key as this app. Installation stopped to protect your data."

    new-array v0, v4, [Ljava/lang/Object;

    invoke-static {p0, p2, p3, v0}, Lde/telekom/epub/ui/activities/LauncherUpdater;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/activities/LauncherUpdater$UpdateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 463
    :cond_54
    new-instance p0, Lde/telekom/epub/ui/activities/LauncherUpdater$UpdateException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Version mismatch: file="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " release="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " installed="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/LauncherUpdater$UpdateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 457
    :cond_81
    new-instance p1, Lde/telekom/epub/ui/activities/LauncherUpdater$UpdateException;

    new-array p2, v4, [Ljava/lang/Object;

    invoke-static {p0, v3, v2, p2}, Lde/telekom/epub/ui/activities/LauncherUpdater;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/activities/LauncherUpdater$UpdateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 453
    :cond_8d
    new-instance p1, Lde/telekom/epub/ui/activities/LauncherUpdater$UpdateException;

    new-array p2, v4, [Ljava/lang/Object;

    invoke-static {p0, v3, v2, p2}, Lde/telekom/epub/ui/activities/LauncherUpdater;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/activities/LauncherUpdater$UpdateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_99
    .catch Lde/telekom/epub/ui/activities/LauncherUpdater$UpdateException; {:try_start_15 .. :try_end_99} :catch_b3
    .catchall {:try_start_15 .. :try_end_99} :catchall_99

    .line 476
    :catchall_99
    move-exception p0

    .line 477
    new-instance p1, Lde/telekom/epub/ui/activities/LauncherUpdater$UpdateException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Invalid update file: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/activities/LauncherUpdater$UpdateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 474
    :catch_b3
    move-exception p0

    .line 475
    throw p0
.end method
