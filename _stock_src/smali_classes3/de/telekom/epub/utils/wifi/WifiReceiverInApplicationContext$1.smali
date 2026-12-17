.class final Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext$1;
.super Ljava/lang/Thread;
.source "WifiReceiverInApplicationContext.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->getInstance(Lde/telekom/epub/application/EPubApplication;ZZZ)Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 79
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 84
    :try_start_0
    invoke-static {}, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "sleep(30000"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 v0, 0x7530

    .line 85
    invoke-static {v0, v1}, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext$1;->sleep(J)V

    .line 86
    invoke-static {}, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->access$100()Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 87
    invoke-static {}, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->access$100()Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    invoke-direct {v1}, Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;-><init>()V

    invoke-static {v0, v1}, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->access$200(Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 90
    sget-boolean v1, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v1, :cond_0

    .line 91
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method
