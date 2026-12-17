.class public Lde/telekom/epub/utils/wifi/WifiHandler;
.super Landroid/os/Handler;
.source "WifiHandler.java"


# static fields
.field public static final MSG_ARG1_ELSE:I = 0x2

.field public static final MSG_ARG1_SUSPEND:I = 0x1

.field public static final MSG_DELAYED_ID:I = 0x1

.field public static final MSG_ID:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string v2, "handleMessage(%s)"

    .line 31
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 32
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string/jumbo v2, "wifi"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    .line 34
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->isRCActive()Z

    move-result v2

    if-eqz v2, :cond_0

    return-void

    .line 37
    :cond_0
    iget p1, p1, Landroid/os/Message;->arg1:I

    if-ne p1, v0, :cond_1

    .line 38
    new-instance p1, Lde/telekom/epub/utils/wifi/WifiHandler$1;

    invoke-direct {p1, p0, v1}, Lde/telekom/epub/utils/wifi/WifiHandler$1;-><init>(Lde/telekom/epub/utils/wifi/WifiHandler;Landroid/net/wifi/WifiManager;)V

    .line 52
    invoke-virtual {p1}, Lde/telekom/epub/utils/wifi/WifiHandler$1;->start()V

    goto :goto_0

    .line 54
    :cond_1
    new-instance p1, Lde/telekom/epub/utils/wifi/WifiHandler$2;

    invoke-direct {p1, p0, v1}, Lde/telekom/epub/utils/wifi/WifiHandler$2;-><init>(Lde/telekom/epub/utils/wifi/WifiHandler;Landroid/net/wifi/WifiManager;)V

    .line 65
    invoke-virtual {p1}, Lde/telekom/epub/utils/wifi/WifiHandler$2;->start()V

    :goto_0
    return-void
.end method
