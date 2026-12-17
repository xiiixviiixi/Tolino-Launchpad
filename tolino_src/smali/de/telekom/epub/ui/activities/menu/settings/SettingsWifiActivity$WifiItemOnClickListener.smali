.class Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;
.super Ljava/lang/Object;
.source "SettingsWifiActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;
.implements Landroid/widget/AdapterView$OnItemLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "WifiItemOnClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)V
    .locals 0

    .line 322
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$1;)V
    .locals 0

    .line 322
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 327
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1100(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->getCount()I

    move-result p1

    const/4 p2, 0x1

    sub-int/2addr p1, p2

    if-ne p3, p1, :cond_0

    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1100(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->isShowAddNetworkItem()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 329
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    const/4 p2, 0x0

    const/4 p3, 0x0

    invoke-static {p1, p2, p3, p3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1200(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Lde/telekom/epub/utils/wifi/WifiAccessPoint;ZZ)V

    return-void

    .line 332
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1300(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lt p3, p1, :cond_1

    return-void

    .line 335
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1300(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Ljava/util/List;

    move-result-object p4

    invoke-interface {p4, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    invoke-static {p1, p4}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1402(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Lde/telekom/epub/utils/wifi/WifiAccessPoint;)Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    .line 336
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1400(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getIsTkip()Z

    move-result p1

    if-nez p1, :cond_3

    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1400(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getSecurity()I

    move-result p1

    if-eq p1, p2, :cond_3

    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1400(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getSecurity()I

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    .line 346
    :cond_2
    invoke-virtual {p0, p3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->resumeOnItemClick(I)V

    goto :goto_1

    .line 337
    :cond_3
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    const p1, 0x7f0e0623

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    const p2, 0x7f0e01af

    .line 338
    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener$1;

    invoke-direct {v6, p0, p3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener$1;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;I)V

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-string v1, ""

    const-string v3, ""

    const-string v4, ""

    .line 337
    invoke-static/range {v0 .. v9}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    .line 344
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    :goto_1
    return-void
.end method

.method public onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)Z"
        }
    .end annotation

    .line 381
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1100(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->getCount()I

    move-result p1

    const/4 p2, 0x1

    sub-int/2addr p1, p2

    const/4 p4, 0x0

    if-ne p3, p1, :cond_0

    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1100(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->isShowAddNetworkItem()Z

    move-result p1

    if-eqz p1, :cond_0

    return p4

    .line 385
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1300(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lt p3, p1, :cond_1

    return p4

    .line 388
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1300(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Ljava/util/List;

    move-result-object p5

    invoke-interface {p5, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    invoke-static {p1, p5}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1402(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Lde/telekom/epub/utils/wifi/WifiAccessPoint;)Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    .line 389
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1400(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    move-result-object p1

    if-eqz p1, :cond_3

    if-nez p3, :cond_2

    .line 390
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1500(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1400(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getSsid()Ljava/lang/String;

    move-result-object p1

    iget-object p3, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1500(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    move-result-object p3

    invoke-virtual {p3}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getSsid()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 392
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1500(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    move-result-object p3

    invoke-static {p1, p3, p2, p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1200(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Lde/telekom/epub/utils/wifi/WifiAccessPoint;ZZ)V

    goto :goto_0

    .line 394
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1400(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    move-result-object p3

    invoke-static {p1, p3, p4, p4}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1200(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Lde/telekom/epub/utils/wifi/WifiAccessPoint;ZZ)V

    :cond_3
    :goto_0
    return p2
.end method

.method public resumeOnItemClick(I)V
    .locals 3

    .line 352
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1400(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    move-result-object v0

    if-eqz v0, :cond_4

    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 353
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1500(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1400(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getSsid()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1500(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getSsid()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 355
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1500(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    move-result-object v1

    invoke-static {p1, v1, v0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1200(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Lde/telekom/epub/utils/wifi/WifiAccessPoint;ZZ)V

    goto/16 :goto_0

    .line 357
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1400(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getNetworkId()I

    move-result p1

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-eq p1, v1, :cond_2

    .line 358
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1400(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getConfig()Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    invoke-static {p1, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1600(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Landroid/net/wifi/WifiConfiguration;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 359
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1400(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getNetworkId()I

    move-result v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1400(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getSsid()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1700(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;ILjava/lang/String;)V

    goto :goto_0

    .line 361
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1400(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    move-result-object v1

    invoke-static {p1, v1, v0, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1200(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Lde/telekom/epub/utils/wifi/WifiAccessPoint;ZZ)V

    goto :goto_0

    .line 363
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1400(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getSecurity()I

    move-result p1

    if-nez p1, :cond_3

    .line 365
    new-instance p1, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {p1}, Landroid/net/wifi/WifiConfiguration;-><init>()V

    .line 366
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1400(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getSsid()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->convertToQuotedString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 367
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v0, v2}, Ljava/util/BitSet;->set(I)V

    .line 368
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$200(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Landroid/net/wifi/WifiManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/wifi/WifiManager;->addNetwork(Landroid/net/wifi/WifiConfiguration;)I

    move-result v0

    .line 369
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$200(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Landroid/net/wifi/WifiManager;

    move-result-object v1

    invoke-virtual {v1, v0, v2}, Landroid/net/wifi/WifiManager;->enableNetwork(IZ)Z

    .line 370
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {v1, v0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1700(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;ILjava/lang/String;)V

    goto :goto_0

    .line 372
    :cond_3
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1400(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    move-result-object v0

    invoke-static {p1, v0, v2, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$1200(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Lde/telekom/epub/utils/wifi/WifiAccessPoint;ZZ)V

    :cond_4
    :goto_0
    return-void
.end method
