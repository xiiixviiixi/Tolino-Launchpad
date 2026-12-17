.class Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity$WiFiConnectionListener;
.super Ljava/lang/Object;
.source "FirstTimeUsageCountrySelectionActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "WiFiConnectionListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity$WiFiConnectionListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity$1;)V
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity$WiFiConnectionListener;-><init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;)V

    return-void
.end method


# virtual methods
.method public hasNetworkConnection()V
    .locals 1

    .line 53
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity$WiFiConnectionListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;->hideProgressDialog()V

    .line 54
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity$WiFiConnectionListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;->access$300(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;)V

    return-void
.end method

.method public onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 1

    .line 59
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity$WiFiConnectionListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;->hideProgressDialog()V

    .line 60
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity$WiFiConnectionListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    return-void
.end method
