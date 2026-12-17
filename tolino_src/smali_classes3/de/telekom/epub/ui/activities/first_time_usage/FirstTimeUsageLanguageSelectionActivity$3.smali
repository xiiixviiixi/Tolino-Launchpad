.class Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$3;
.super Ljava/lang/Object;
.source "FirstTimeUsageLanguageSelectionActivity.java"

# interfaces
.implements Lde/telekom/epub/application/EpubApplicationInitializer$EpubApplicationInitializeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->getListener()Lde/telekom/epub/application/EpubApplicationInitializer$EpubApplicationInitializeListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;)V
    .locals 0

    .line 248
    iput-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$3;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onInitialized()V
    .locals 2

    .line 251
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$3;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->access$202(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;Z)Z

    .line 252
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$3;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->access$700(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;)V

    .line 253
    invoke-static {}, Lde/telekom/epub/application/EpubApplicationInitializer;->getInstance()Lde/telekom/epub/application/EpubApplicationInitializer;

    move-result-object v0

    invoke-virtual {v0, p0}, Lde/telekom/epub/application/EpubApplicationInitializer;->removeListener(Lde/telekom/epub/application/EpubApplicationInitializer$EpubApplicationInitializeListener;)V

    return-void
.end method
