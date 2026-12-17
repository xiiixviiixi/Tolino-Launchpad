.class Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext$4;
.super Ljava/lang/Object;
.source "WifiReceiverInApplicationContext.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->onWifiStateChangedAction(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;


# direct methods
.method constructor <init>(Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;)V
    .locals 0

    .line 424
    iput-object p1, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext$4;->this$0:Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 428
    iget-object v0, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext$4;->this$0:Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

    invoke-static {v0}, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->access$500(Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;)Lde/telekom/epub/application/EPubApplication;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/EPubApplication;->getCurrentActivity()Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext$4;->this$0:Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

    invoke-static {v1}, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->access$500(Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;)Lde/telekom/epub/application/EPubApplication;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/EPubApplication;->getCurrentActivity()Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v1

    const v2, 0x7f0e0624

    .line 429
    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/activities/BaseActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 428
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->updateProgressDialogMessage(Ljava/lang/String;)V

    return-void
.end method
