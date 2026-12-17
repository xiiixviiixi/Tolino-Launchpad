.class Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;
.super Landroid/widget/BaseAdapter;
.source "SettingsWifiActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "WifiListAdapter"
.end annotation


# instance fields
.field private connectedString:Ljava/lang/String;

.field private showAddNetworkItem:Z

.field private signalLevelDrawables:[Landroid/graphics/drawable/Drawable;

.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Landroid/content/Context;)V
    .locals 4

    .line 418
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const/4 p1, 0x1

    .line 414
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->showAddNetworkItem:Z

    const/4 v0, 0x5

    new-array v0, v0, [Landroid/graphics/drawable/Drawable;

    .line 419
    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->signalLevelDrawables:[Landroid/graphics/drawable/Drawable;

    const v1, 0x7f0e0347

    const/16 v2, 0x14

    .line 420
    invoke-static {p2, v1, v2}, Lde/telekom/epub/ui/utils/IconFontUtils;->createFontIconDrawable(Landroid/content/Context;II)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v0, v3

    .line 421
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->signalLevelDrawables:[Landroid/graphics/drawable/Drawable;

    aget-object v0, v0, v3

    const/16 v2, 0x55

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 422
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->signalLevelDrawables:[Landroid/graphics/drawable/Drawable;

    const v2, 0x7f0e0344

    invoke-static {p2, v1, v2, v3}, Lde/telekom/epub/ui/utils/IconFontUtils;->createLayerDrawable(Landroid/content/Context;IIZ)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v2

    aput-object v2, v0, p1

    .line 424
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->signalLevelDrawables:[Landroid/graphics/drawable/Drawable;

    const v0, 0x7f0e0345

    invoke-static {p2, v1, v0, v3}, Lde/telekom/epub/ui/utils/IconFontUtils;->createLayerDrawable(Landroid/content/Context;IIZ)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v0

    const/4 v2, 0x2

    aput-object v0, p1, v2

    .line 426
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->signalLevelDrawables:[Landroid/graphics/drawable/Drawable;

    const v0, 0x7f0e0346

    invoke-static {p2, v1, v0, v3}, Lde/telekom/epub/ui/utils/IconFontUtils;->createLayerDrawable(Landroid/content/Context;IIZ)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v0

    const/4 v2, 0x3

    aput-object v0, p1, v2

    .line 428
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->signalLevelDrawables:[Landroid/graphics/drawable/Drawable;

    invoke-static {p2, v1, v1, v3}, Lde/telekom/epub/ui/utils/IconFontUtils;->createLayerDrawable(Landroid/content/Context;IIZ)Landroid/graphics/drawable/LayerDrawable;

    move-result-object p2

    const/4 v0, 0x4

    aput-object p2, p1, v0

    return-void
.end method

.method private updateAccessPointView(Lde/telekom/epub/utils/wifi/WifiAccessPoint;Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;Landroid/view/View;)V
    .locals 6

    .line 508
    invoke-virtual {p1}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getSsid()Ljava/lang/String;

    move-result-object v0

    .line 509
    invoke-static {v0}, Lde/telekom/epub/business/hotspot/HotSpot;->isSSIDaTelekomHotspot(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    .line 510
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    const v4, 0x7f0e0586

    new-array v5, v2, [Ljava/lang/Object;

    aput-object v0, v5, v3

    invoke-virtual {v1, v4, v5}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 512
    :cond_0
    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;->access$1900(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 516
    invoke-virtual {p1}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getNetworkId()I

    move-result v0

    const/4 v1, -0x1

    const-string v4, ""

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    .line 517
    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1500(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getSsid()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1500(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getSsid()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 522
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$2600()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    move-object v0, v4

    .line 526
    :goto_0
    invoke-virtual {p1}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getSecurity()I

    move-result v1

    const-string v5, ", "

    if-eqz v1, :cond_7

    .line 529
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 530
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 532
    :cond_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$2700()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-eq v1, v2, :cond_6

    const/4 v2, 0x2

    if-eq v1, v2, :cond_5

    const/4 v2, 0x3

    if-eq v1, v2, :cond_4

    goto :goto_1

    .line 542
    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "EAP"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 539
    :cond_5
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "WPA/WPA2"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 536
    :cond_6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "WEP"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 547
    :goto_1
    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;->access$2100(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2

    .line 549
    :cond_7
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    .line 550
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 552
    :cond_8
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$2800()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 554
    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;->access$2100(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;)Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 557
    :goto_2
    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;->access$2400(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;)Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 558
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1500(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    move-result-object v1

    if-eqz v1, :cond_b

    invoke-virtual {p1}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getSsid()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1500(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getSsid()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 559
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$500(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_9

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$500(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_9

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$2900(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Z

    move-result v1

    if-nez v1, :cond_9

    .line 560
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$500(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    .line 562
    :cond_9
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$2900(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 563
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->connectedString:Ljava/lang/String;

    if-nez v0, :cond_a

    .line 564
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    const v1, 0x7f0e0581

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->connectedString:Ljava/lang/String;

    .line 566
    :cond_a
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->connectedString:Ljava/lang/String;

    .line 567
    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;->access$2400(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 573
    :cond_b
    :goto_3
    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;->access$2000(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 574
    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;->access$2200(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 575
    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;->access$2200(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;)Landroid/widget/ImageView;

    move-result-object p2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->signalLevelDrawables:[Landroid/graphics/drawable/Drawable;

    .line 576
    invoke-virtual {p1}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getLevel()I

    move-result p1

    invoke-static {p1, v3}, Ljava/lang/Math;->max(II)I

    move-result p1

    aget-object p1, v0, p1

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 577
    invoke-virtual {p3}, Landroid/view/View;->invalidate()V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 436
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->showAddNetworkItem:Z

    if-eqz v0, :cond_0

    .line 437
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1300(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    return v0

    .line 439
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1300(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 446
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1300(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 452
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1300(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    invoke-virtual {p1}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getNetworkId()I

    move-result p1

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    if-nez p2, :cond_0

    .line 460
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-virtual {p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p2

    const p3, 0x7f0b012f

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 461
    new-instance p3, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;

    invoke-direct {p3, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$1;)V

    const v0, 0x7f080608

    .line 462
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-static {p3, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;->access$1902(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;Landroid/widget/TextView;)Landroid/widget/TextView;

    const v0, 0x7f080606

    .line 464
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 463
    invoke-static {p3, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;->access$2002(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;Landroid/widget/TextView;)Landroid/widget/TextView;

    const v0, 0x7f080607

    .line 465
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {p3, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;->access$2102(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;Landroid/view/View;)Landroid/view/View;

    const v0, 0x7f080609

    .line 467
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 466
    invoke-static {p3, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;->access$2202(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;Landroid/widget/ImageView;)Landroid/widget/ImageView;

    const v0, 0x7f080605

    .line 469
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 468
    invoke-static {p3, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;->access$2302(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;Landroid/view/View;)Landroid/view/View;

    const v0, 0x7f08060a

    .line 471
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 470
    invoke-static {p3, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;->access$2402(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;Landroid/view/View;)Landroid/view/View;

    .line 472
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 474
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;

    .line 476
    :goto_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->getCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ne p1, v0, :cond_1

    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->showAddNetworkItem:Z

    if-eqz v0, :cond_1

    .line 477
    invoke-static {p3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;->access$1900(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    const v1, 0x7f0e0580

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 478
    invoke-static {p3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;->access$2000(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    const v1, 0x7f0e057f

    .line 479
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 480
    invoke-static {p3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;->access$2100(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 481
    invoke-static {p3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;->access$2200(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 482
    invoke-static {p3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;->access$2300(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;)Landroid/view/View;

    move-result-object p3

    const/4 v0, 0x0

    invoke-virtual {p3, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    .line 484
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1300(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    .line 485
    invoke-direct {p0, v0, p3, p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->updateAccessPointView(Lde/telekom/epub/utils/wifi/WifiAccessPoint;Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;Landroid/view/View;)V

    .line 486
    invoke-static {p3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;->access$2300(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;)Landroid/view/View;

    move-result-object p3

    const/16 v0, 0x8

    invoke-virtual {p3, v0}, Landroid/view/View;->setVisibility(I)V

    .line 489
    :goto_1
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$2500()I

    move-result p3

    rem-int/2addr p1, p3

    invoke-static {}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$2500()I

    move-result p3

    add-int/lit8 p3, p3, -0x1

    if-ne p1, p3, :cond_2

    const p1, 0x7f070077

    .line 490
    invoke-virtual {p2, p1}, Landroid/view/View;->setBackgroundResource(I)V

    :cond_2
    return-object p2
.end method

.method public isShowAddNetworkItem()Z
    .locals 1

    .line 497
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->showAddNetworkItem:Z

    return v0
.end method

.method public setShowAddNetworkItem(Z)V
    .locals 0

    .line 502
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->showAddNetworkItem:Z

    return-void
.end method
