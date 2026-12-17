.class Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$3;
.super Ljava/lang/Object;
.source "SettingsWifiActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->finishActivity()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)V
    .locals 0

    .line 805
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNetworkConnection()V
    .locals 2

    .line 809
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->setResult(I)V

    .line 810
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->finish()V

    return-void
.end method

.method public onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 10

    .line 816
    new-instance v9, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$3$1;

    invoke-direct {v9, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$3$1;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$3;)V

    .line 824
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_0

    .line 825
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    const v0, 0x7f0e01f7

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 826
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "${PRODUCT_NAME}"

    .line 825
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 827
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    const p1, 0x7f0e01b6

    .line 828
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    const v5, 0x7f0e01af

    .line 829
    invoke-virtual {p1, v5}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x1

    const/4 v8, 0x0

    move-object v6, v9

    .line 827
    invoke-static/range {v0 .. v9}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    .line 830
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    :cond_0
    return-void
.end method
