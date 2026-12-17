.class Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected;
.super Landroid/os/AsyncTask;
.source "SettingsWifiActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AyncTaskWaitForConnected"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field private isRunning:Z

.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)V
    .locals 0

    .line 145
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$1;)V
    .locals 0

    .line 145
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)V

    return-void
.end method

.method static synthetic access$5000(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected;)Z
    .locals 0

    .line 145
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected;->isRunning:Z

    return p0
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Boolean;
    .locals 2

    .line 152
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    const-wide/16 v0, 0x3e8

    const/4 p1, 0x0

    .line 154
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 155
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$200(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Landroid/net/wifi/WifiManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getSupplicantState()Landroid/net/wifi/SupplicantState;

    move-result-object v0

    sget-object v1, Landroid/net/wifi/SupplicantState;->COMPLETED:Landroid/net/wifi/SupplicantState;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception v0

    .line 157
    invoke-static {v0}, Ltimber/log/Timber;->d(Ljava/lang/Throwable;)V

    .line 159
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 145
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected;->doInBackground([Ljava/lang/Void;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method protected onPostExecute(Ljava/lang/Boolean;)V
    .locals 4

    .line 165
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 166
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 169
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "waiting for complete finished with "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/utils/wifi/WiFiUtils;->logWifiExtra(Ljava/lang/String;)V

    .line 171
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const/4 v1, 0x0

    if-eqz p1, :cond_5

    .line 172
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIsWifiConnected(Z)V

    .line 173
    invoke-static {}, Lde/telekom/epub/business/hotspot/HotSpot;->getInstance()Lde/telekom/epub/business/hotspot/HotSpot;

    move-result-object p1

    .line 174
    invoke-virtual {p1}, Lde/telekom/epub/business/hotspot/HotSpot;->isJoinedNetworkAHotspot()Z

    move-result v3

    if-eqz v3, :cond_2

    if-eqz v0, :cond_1

    const-string v0, "network is a telekom hotspot"

    .line 176
    invoke-static {v0}, Lde/telekom/epub/utils/wifi/WiFiUtils;->logWifiExtra(Ljava/lang/String;)V

    .line 178
    :cond_1
    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$302(Z)Z

    .line 179
    new-instance v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-direct {v0, v2, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Lde/telekom/epub/business/hotspot/HotSpot;)V

    new-array p1, v1, [Ljava/lang/Void;

    .line 180
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_1

    :cond_2
    if-eqz v0, :cond_3

    const-string p1, "network is not a telekom hotspot"

    .line 183
    invoke-static {p1}, Lde/telekom/epub/utils/wifi/WiFiUtils;->logWifiExtra(Ljava/lang/String;)V

    .line 185
    :cond_3
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$300()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 188
    :try_start_0
    invoke-static {v1, v2}, Lde/telekom/epub/business/NetworkManager;->checkNetworkConnection(ZZ)V
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 191
    :catch_0
    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$302(Z)Z

    .line 192
    new-instance p1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected$1;

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected$1;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected;)V

    .line 204
    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected$1;->start()V

    .line 207
    :cond_4
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->hideProgressDialog()V

    .line 208
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$400(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)V

    goto :goto_1

    .line 211
    :cond_5
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->hideProgressDialog()V

    .line 213
    :goto_1
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected;->isRunning:Z

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 145
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected;->onPostExecute(Ljava/lang/Boolean;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 2

    .line 219
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    const/4 v0, 0x1

    .line 220
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected;->isRunning:Z

    .line 221
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-virtual {v1, v0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->showProgressDialog(ZZ)V

    .line 222
    invoke-static {}, Lde/telekom/epub/business/NetworkManager;->resetInternetConnectinTimestamps()V

    return-void
.end method
