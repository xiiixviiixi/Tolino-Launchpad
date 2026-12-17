.class Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity$ResellerItemClickListener;
.super Ljava/lang/Object;
.source "FirstTimeUsageResellerSelectionActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ResellerItemClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;)V
    .locals 0

    .line 46
    iput-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity$ResellerItemClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity$1;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity$ResellerItemClickListener;-><init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;)V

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

    .line 50
    iget-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity$ResellerItemClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->access$000(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;)Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter;

    move-result-object p1

    invoke-virtual {p1, p3}, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/beans/BeanResellerFtu;

    .line 51
    iget-object p2, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity$ResellerItemClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanResellerFtu;->getId()I

    move-result p1

    invoke-static {p2, p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->access$102(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;I)I

    .line 52
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity$ResellerItemClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;

    new-instance v4, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity$WiFiConnectionListener;

    const/4 p1, 0x0

    invoke-direct {v4, v0, p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity$WiFiConnectionListener;-><init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity$1;)V

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v5, 0x1

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->tryConnectWifiAndCheckNetworkConnectionAsync(ZZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;ZZ)V

    return-void
.end method
