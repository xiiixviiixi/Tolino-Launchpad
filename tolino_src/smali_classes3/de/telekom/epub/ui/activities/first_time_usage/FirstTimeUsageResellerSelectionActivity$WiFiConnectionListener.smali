.class Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity$WiFiConnectionListener;
.super Ljava/lang/Object;
.source "FirstTimeUsageResellerSelectionActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "WiFiConnectionListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity$WiFiConnectionListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity$1;)V
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity$WiFiConnectionListener;-><init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;)V

    return-void
.end method


# virtual methods
.method public hasNetworkConnection()V
    .locals 1

    .line 61
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity$WiFiConnectionListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->hideProgressDialog()V

    .line 62
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity$WiFiConnectionListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->access$300(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;)V

    return-void
.end method

.method public onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 1

    .line 68
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity$WiFiConnectionListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->hideProgressDialog()V

    .line 69
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity$WiFiConnectionListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    return-void
.end method
