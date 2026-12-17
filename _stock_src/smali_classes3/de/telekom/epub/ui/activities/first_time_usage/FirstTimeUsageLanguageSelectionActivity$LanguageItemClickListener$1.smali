.class Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$LanguageItemClickListener$1;
.super Ljava/lang/Object;
.source "FirstTimeUsageLanguageSelectionActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$LanguageItemClickListener;->onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$LanguageItemClickListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$LanguageItemClickListener;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$LanguageItemClickListener$1;->this$1:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$LanguageItemClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 86
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$LanguageItemClickListener$1;->this$1:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$LanguageItemClickListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$LanguageItemClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/utils/SleepscreenUtil;->onSleepScreenChanged(Landroid/content/Context;)V

    return-void
.end method
