.class Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$4;
.super Ljava/lang/Object;
.source "SettingsWifiActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->handleUnexceptedError(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

.field final synthetic val$shouldForget:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Z)V
    .locals 0

    .line 865
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$4;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    iput-boolean p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$4;->val$shouldForget:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .line 869
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$4;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->hideProgressDialog()V

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    .line 870
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$3300()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string/jumbo v2, "tried to connect, but it goes wrong, saved networdid: %s"

    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    new-array v0, v0, [Ljava/lang/Object;

    .line 871
    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$4;->val$shouldForget:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    aput-object v1, v0, v3

    const-string/jumbo v1, "should forget network: %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 873
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$4;->val$shouldForget:Z

    if-eqz v0, :cond_0

    .line 874
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$4;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$3300()I

    move-result v1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$3900(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;I)V

    .line 876
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$4;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$700(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/ui/dialog/WifiDialog;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$4;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$700(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/ui/dialog/WifiDialog;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/WifiDialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_3

    .line 877
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$4;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$4000(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Landroid/app/Dialog;

    move-result-object v0

    if-nez v0, :cond_2

    .line 878
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$4;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    const v1, 0x7f0e0576

    .line 879
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$4;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    const v3, 0x7f0e0577

    .line 880
    invoke-virtual {v1, v3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$4;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    const v6, 0x7f0e01af

    .line 881
    invoke-virtual {v1, v6}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v1, v0

    .line 878
    invoke-static/range {v1 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$4002(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Landroid/app/Dialog;)Landroid/app/Dialog;

    .line 883
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$4;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$4000(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_3

    .line 884
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$4;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$4000(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 887
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$4;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$200(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Landroid/net/wifi/WifiManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->disconnect()Z

    .line 888
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$4;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$4102(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Landroid/net/NetworkInfo$DetailedState;)Landroid/net/NetworkInfo$DetailedState;

    return-void
.end method
