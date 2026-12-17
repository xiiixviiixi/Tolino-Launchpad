.class Lde/telekom/epub/ui/dialog/WifiDialog$8;
.super Ljava/lang/Object;
.source "WifiDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/dialog/WifiDialog;->resetWifi()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/WifiDialog;

.field final synthetic val$wifiManager:Landroid/net/wifi/WifiManager;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/dialog/WifiDialog;Landroid/net/wifi/WifiManager;)V
    .locals 0

    .line 987
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog$8;->this$0:Lde/telekom/epub/ui/dialog/WifiDialog;

    iput-object p2, p0, Lde/telekom/epub/ui/dialog/WifiDialog$8;->val$wifiManager:Landroid/net/wifi/WifiManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 990
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog$8;->val$wifiManager:Landroid/net/wifi/WifiManager;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    .line 991
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog$8;->val$wifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->startScan()Z

    return-void
.end method
