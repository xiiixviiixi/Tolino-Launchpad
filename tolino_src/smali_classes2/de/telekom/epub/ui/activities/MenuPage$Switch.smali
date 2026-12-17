.class public final Lde/telekom/epub/ui/activities/MenuPage$Switch;
.super Ljava/lang/Object;
.source "MenuPage.java"

.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;

.field private final act:Landroid/app/Activity;

.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lde/telekom/epub/ui/activities/MenuPage$Switch;->act:Landroid/app/Activity;
    return-void
.end method

.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 3

    iget-object v0, p0, Lde/telekom/epub/ui/activities/MenuPage$Switch;->act:Landroid/app/Activity;
    if-eqz v0, :done

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "wifi"
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/net/wifi/WifiManager;
    if-eqz v0, :done

    invoke-virtual {v0, p2}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    :done
    return-void
.end method
