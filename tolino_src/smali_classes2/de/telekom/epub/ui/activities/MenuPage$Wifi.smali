.class public final Lde/telekom/epub/ui/activities/MenuPage$Wifi;
.super Landroid/content/BroadcastReceiver;
.source "MenuPage.java"

# Keeps the WLAN text of the menu page in step with the Wi-Fi state while the
# page is visible: switched on or off, connected or not connected.

.field private final act:Landroid/app/Activity;

.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/MenuPage$Wifi;->act:Landroid/app/Activity;

    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    # Only the text: do not touch the switch here, a state change during the
    # Wi-Fi start-up would switch the Wi-Fi off again.
    iget-object v0, p0, Lde/telekom/epub/ui/activities/MenuPage$Wifi;->act:Landroid/app/Activity;
    if-eqz v0, :done

    invoke-static {v0}, Lde/telekom/epub/ui/activities/MenuPage;->updateWifiLabel(Landroid/app/Activity;)V

    :done
    return-void
.end method
