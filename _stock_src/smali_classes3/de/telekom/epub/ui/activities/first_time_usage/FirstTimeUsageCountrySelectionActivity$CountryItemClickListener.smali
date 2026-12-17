.class Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity$CountryItemClickListener;
.super Ljava/lang/Object;
.source "FirstTimeUsageCountrySelectionActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CountryItemClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity$CountryItemClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity$1;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity$CountryItemClickListener;-><init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;)V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 44
    iget-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity$CountryItemClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;->access$100(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;)Lde/telekom/epub/ui/adapter/FirstTimeUsageCountryListAdapter;

    move-result-object p2

    invoke-virtual {p2, p3}, Lde/telekom/epub/ui/adapter/FirstTimeUsageCountryListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lde/telekom/epub/business/beans/BeanCountryFtu;

    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;->access$002(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;Lde/telekom/epub/business/beans/BeanCountryFtu;)Lde/telekom/epub/business/beans/BeanCountryFtu;

    .line 45
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity$CountryItemClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;

    new-instance v4, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity$WiFiConnectionListener;

    const/4 p1, 0x0

    invoke-direct {v4, v0, p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity$WiFiConnectionListener;-><init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity$1;)V

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v5, 0x1

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;->tryConnectWifiAndCheckNetworkConnectionAsync(ZZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;ZZ)V

    return-void
.end method
