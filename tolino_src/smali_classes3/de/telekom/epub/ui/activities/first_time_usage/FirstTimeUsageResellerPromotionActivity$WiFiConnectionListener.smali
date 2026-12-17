.class Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$WiFiConnectionListener;
.super Ljava/lang/Object;
.source "FirstTimeUsageResellerPromotionActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "WiFiConnectionListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;)V
    .locals 0

    .line 109
    iput-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$WiFiConnectionListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$1;)V
    .locals 0

    .line 109
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$WiFiConnectionListener;-><init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;)V

    return-void
.end method


# virtual methods
.method public hasNetworkConnection()V
    .locals 1

    .line 113
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$WiFiConnectionListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->hideProgressDialog()V

    .line 114
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$WiFiConnectionListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->access$700(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;)V

    return-void
.end method

.method public onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 1

    .line 120
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$WiFiConnectionListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->hideProgressDialog()V

    .line 121
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$WiFiConnectionListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    return-void
.end method
