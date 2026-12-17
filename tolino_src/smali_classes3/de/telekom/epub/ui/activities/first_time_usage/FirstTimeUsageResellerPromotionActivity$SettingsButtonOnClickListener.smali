.class Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$SettingsButtonOnClickListener;
.super Ljava/lang/Object;
.source "FirstTimeUsageResellerPromotionActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SettingsButtonOnClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;)V
    .locals 0

    .line 92
    iput-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$1;)V
    .locals 0

    .line 92
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$SettingsButtonOnClickListener;-><init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 96
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->access$300(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    .line 97
    sput-boolean p1, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->isAppActivated:Z

    .line 98
    iget-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->finish()V

    goto :goto_0

    .line 99
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->access$400(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;)Lde/telekom/epub/ui/views/TelekomButton;

    move-result-object v0

    if-ne p1, v0, :cond_1

    .line 100
    iget-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->access$500(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;)V

    goto :goto_0

    .line 101
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->access$600(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-ne p1, v0, :cond_2

    .line 102
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;

    const-class v1, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 104
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->startActivity(Landroid/content/Intent;)V

    :cond_2
    :goto_0
    return-void
.end method
