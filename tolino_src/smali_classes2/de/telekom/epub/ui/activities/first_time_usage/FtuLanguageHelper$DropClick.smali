.class public final Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper$DropClick;
.super Ljava/lang/Object;
.source "FtuLanguageHelper.java"

.implements Landroid/widget/AdapterView$OnItemClickListener;

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 1

    const/4 v0, 0x0
    invoke-static {v0, p3}, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper;->onPick(Landroid/app/Activity;I)V
    invoke-static {}, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper;->dismissDropdown()V
    return-void
.end method
