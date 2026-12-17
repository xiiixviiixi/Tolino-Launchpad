.class public final Lde/telekom/epub/ui/activities/CustomLauncherHelper$AppClickListener;
.super Ljava/lang/Object;
.source "CustomLauncherHelper.java"
.implements Landroid/view/View$OnClickListener;

.field private final activity:Landroid/app/Activity;
.field private final intent:Landroid/content/Intent;

.method constructor <init>(Landroid/app/Activity;Landroid/content/Intent;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CustomLauncherHelper$AppClickListener;->activity:Landroid/app/Activity;
    iput-object p2, p0, Lde/telekom/epub/ui/activities/CustomLauncherHelper$AppClickListener;->intent:Landroid/content/Intent;
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CustomLauncherHelper$AppClickListener;->activity:Landroid/app/Activity;
    if-eqz v0, :done
    iget-object v1, p0, Lde/telekom/epub/ui/activities/CustomLauncherHelper$AppClickListener;->intent:Landroid/content/Intent;
    if-eqz v1, :done
    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :done
    return-void
.end method
