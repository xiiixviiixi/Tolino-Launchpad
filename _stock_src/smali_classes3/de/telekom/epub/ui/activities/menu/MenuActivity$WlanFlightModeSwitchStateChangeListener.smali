.class Lde/telekom/epub/ui/activities/menu/MenuActivity$WlanFlightModeSwitchStateChangeListener;
.super Ljava/lang/Object;
.source "MenuActivity.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/MenuActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "WlanFlightModeSwitchStateChangeListener"
.end annotation


# instance fields
.field preferencesManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/MenuActivity;)V
    .locals 0

    .line 54
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$WlanFlightModeSwitchStateChangeListener;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$WlanFlightModeSwitchStateChangeListener;->preferencesManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/MenuActivity;Lde/telekom/epub/ui/activities/menu/MenuActivity$1;)V
    .locals 0

    .line 54
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/MenuActivity$WlanFlightModeSwitchStateChangeListener;-><init>(Lde/telekom/epub/ui/activities/menu/MenuActivity;)V

    return-void
.end method

.method private enableFlightMode(ZZ)V
    .locals 0

    if-eqz p2, :cond_0

    .line 82
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$WlanFlightModeSwitchStateChangeListener;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-static {p1, p2}, Lde/telekom/epub/utils/Utils;->switchFlightMode(ZLandroid/content/Context;)V

    .line 84
    :cond_0
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$WlanFlightModeSwitchStateChangeListener;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->access$200(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Landroid/widget/CheckBox;

    move-result-object p2

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {p2, p1}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    xor-int/lit8 p1, p2, 0x1

    const/4 v0, 0x1

    .line 61
    invoke-direct {p0, p1, v0}, Lde/telekom/epub/ui/activities/menu/MenuActivity$WlanFlightModeSwitchStateChangeListener;->enableFlightMode(ZZ)V

    .line 62
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$WlanFlightModeSwitchStateChangeListener;->preferencesManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsWifiActive()Z

    move-result p1

    if-eq p2, p1, :cond_1

    .line 64
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$WlanFlightModeSwitchStateChangeListener;->preferencesManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-virtual {p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIsWifiActive(Z)V

    const/16 p1, 0x8

    if-eqz p2, :cond_0

    .line 69
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$WlanFlightModeSwitchStateChangeListener;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->access$000(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$WlanFlightModeSwitchStateChangeListener;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->access$000(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/TextView;->getPaintFlags()I

    move-result v1

    or-int/2addr p1, v1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setPaintFlags(I)V

    .line 70
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$WlanFlightModeSwitchStateChangeListener;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    const v0, 0x7f0e057e

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 71
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$WlanFlightModeSwitchStateChangeListener;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->access$000(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 72
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$WlanFlightModeSwitchStateChangeListener;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->access$000(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Landroid/widget/TextView;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 74
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$WlanFlightModeSwitchStateChangeListener;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->access$000(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 76
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$WlanFlightModeSwitchStateChangeListener;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->access$100(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Landroid/net/wifi/WifiManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    :cond_1
    return-void
.end method
