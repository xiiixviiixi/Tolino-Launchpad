.class Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$3$1;
.super Ljava/lang/Object;
.source "SettingsWifiActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$3;->onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$3;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$3;)V
    .locals 0

    .line 816
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$3$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 820
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
