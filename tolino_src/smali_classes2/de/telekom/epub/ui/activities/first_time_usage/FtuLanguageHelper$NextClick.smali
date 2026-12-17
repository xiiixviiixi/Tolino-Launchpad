.class public final Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper$NextClick;
.super Ljava/lang/Object;
.source "FtuLanguageHelper.java"

.implements Landroid/view/View$OnClickListener;

.field private act:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;

.method public constructor <init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper$NextClick;->act:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper$NextClick;->act:Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper;->onNext(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;)V
    return-void
.end method
