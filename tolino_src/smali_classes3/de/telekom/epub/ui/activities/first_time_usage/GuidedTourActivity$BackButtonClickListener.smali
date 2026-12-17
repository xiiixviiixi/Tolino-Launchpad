.class final Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$BackButtonClickListener;
.super Ljava/lang/Object;
.source "GuidedTourActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "BackButtonClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$BackButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$1;)V
    .locals 0

    .line 60
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$BackButtonClickListener;-><init>(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 64
    iget-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$BackButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->access$000(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;)I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 69
    :cond_0
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$BackButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;

    const-class v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 70
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$BackButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 66
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$BackButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$BackButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;

    const-class v2, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->startActivity(Landroid/content/Intent;)V

    .line 75
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$BackButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->finish()V

    return-void
.end method
