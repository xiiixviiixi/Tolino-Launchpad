.class Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity$BackButtonClickListener;
.super Ljava/lang/Object;
.source "FirstTimeUsageCountrySelectionActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "BackButtonClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;)V
    .locals 0

    .line 31
    iput-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity$BackButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity$1;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity$BackButtonClickListener;-><init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x0

    .line 35
    sput-boolean p1, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->isAppActivated:Z

    .line 36
    iget-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity$BackButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;->finish()V

    return-void
.end method
