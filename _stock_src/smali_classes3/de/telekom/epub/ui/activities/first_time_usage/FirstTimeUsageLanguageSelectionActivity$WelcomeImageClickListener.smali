.class final Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$WelcomeImageClickListener;
.super Ljava/lang/Object;
.source "FirstTimeUsageLanguageSelectionActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "WelcomeImageClickListener"
.end annotation


# instance fields
.field private mCountClickOnHelloArea:I

.field final synthetic this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$WelcomeImageClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 54
    iput p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$WelcomeImageClickListener;->mCountClickOnHelloArea:I

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$1;)V
    .locals 0

    .line 52
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$WelcomeImageClickListener;-><init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 60
    iget p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$WelcomeImageClickListener;->mCountClickOnHelloArea:I

    add-int/lit8 v0, p1, 0x1

    iput v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$WelcomeImageClickListener;->mCountClickOnHelloArea:I

    const/16 v0, 0x14

    if-lt p1, v0, :cond_0

    const/4 p1, 0x0

    .line 61
    iput p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$WelcomeImageClickListener;->mCountClickOnHelloArea:I

    .line 63
    :try_start_0
    new-instance v0, Lde/telekom/epub/debug/EnvironmentSelectionDialog;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$WelcomeImageClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;

    invoke-direct {v0, v1}, Lde/telekom/epub/debug/EnvironmentSelectionDialog;-><init>(Landroid/content/Context;)V

    .line 64
    invoke-virtual {v0, p1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 65
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 67
    invoke-static {}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Error showing the hidden welcomeImage dialog at FTU"

    invoke-static {v0, v1, p1}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    return-void
.end method
