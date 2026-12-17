.class public final Lde/telekom/epub/ui/activities/MenuPage$Click;
.super Ljava/lang/Object;
.source "MenuPage.java"

.implements Landroid/view/View$OnClickListener;

.field private final act:Landroid/app/Activity;

.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lde/telekom/epub/ui/activities/MenuPage$Click;->act:Landroid/app/Activity;
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 6

    if-eqz p1, :done
    iget-object v0, p0, Lde/telekom/epub/ui/activities/MenuPage$Click;->act:Landroid/app/Activity;
    if-eqz v0, :done

    invoke-virtual {p1}, Landroid/view/View;->getId()I
    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual {v0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v3

    const-string v4, "menu_activity_files_button"
    const-string v5, "id"
    invoke-virtual {v2, v4, v5, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v4
    if-eq v1, v4, :files

    const-string v4, "menu_activity_settings_button"
    const-string v5, "id"
    invoke-virtual {v2, v4, v5, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v4
    if-eq v1, v4, :settings

    const-string v4, "menu_activity_account_button"
    const-string v5, "id"
    invoke-virtual {v2, v4, v5, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v4
    if-eq v1, v4, :account

    const-string v4, "menu_activity_info_button"
    const-string v5, "id"
    invoke-virtual {v2, v4, v5, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v4
    if-eq v1, v4, :info

    const-string v4, "menu_activity_wlan"
    const-string v5, "id"
    invoke-virtual {v2, v4, v5, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v4
    if-eq v1, v4, :wifi_on

    const-string v4, "menu_activity_flightmode"
    const-string v5, "id"
    invoke-virtual {v2, v4, v5, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v4
    if-eq v1, v4, :wifi_off
    goto :done

    :files
    const/4 p1, 0x5
    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->showPage(Landroid/app/Activity;I)V
    goto :done

    :settings
    const-string p1, "de.telekom.epub.ui.activities.menu.settings.SettingsMenuActivity"
    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/MenuPage;->start(Landroid/app/Activity;Ljava/lang/String;)V
    goto :done

    :account
    const-string p1, "de.telekom.epub.ui.activities.menu.AccountMenuActivity"
    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/MenuPage;->start(Landroid/app/Activity;Ljava/lang/String;)V
    goto :done

    :info
    const-string p1, "de.telekom.epub.ui.activities.menu.DeviceInfoActivity"
    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/MenuPage;->start(Landroid/app/Activity;Ljava/lang/String;)V
    goto :done

    :wifi_on
    const/4 p1, 0x1
    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/MenuPage;->setWifi(Landroid/app/Activity;Z)V
    const-string p1, "de.telekom.epub.ui.activities.menu.settings.SettingsWifiActivity"
    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/MenuPage;->start(Landroid/app/Activity;Ljava/lang/String;)V
    goto :done

    :wifi_off
    const/4 p1, 0x0
    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/MenuPage;->setWifi(Landroid/app/Activity;Z)V

    :done
    return-void
.end method
