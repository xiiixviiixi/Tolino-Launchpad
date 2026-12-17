.class Lde/telekom/epub/utils/wifi/WifiHandler$2;
.super Ljava/lang/Thread;
.source "WifiHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/utils/wifi/WifiHandler;->handleMessage(Landroid/os/Message;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/utils/wifi/WifiHandler;

.field final synthetic val$wifiManager:Landroid/net/wifi/WifiManager;


# direct methods
.method constructor <init>(Lde/telekom/epub/utils/wifi/WifiHandler;Landroid/net/wifi/WifiManager;)V
    .locals 0

    .line 54
    iput-object p1, p0, Lde/telekom/epub/utils/wifi/WifiHandler$2;->this$0:Lde/telekom/epub/utils/wifi/WifiHandler;

    iput-object p2, p0, Lde/telekom/epub/utils/wifi/WifiHandler$2;->val$wifiManager:Landroid/net/wifi/WifiManager;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 59
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/utils/wifi/WifiHandler$2;->val$wifiManager:Landroid/net/wifi/WifiManager;

    invoke-static {v0}, Lde/telekom/epub/utils/wifi/WiFiUtils;->shutdown(Landroid/net/wifi/WifiManager;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 62
    invoke-static {v0}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method
