.class public final Lde/telekom/epub/ui/activities/CustomLauncherHelper$HeaderClickListener;
.super Ljava/lang/Object;
.source "CustomLauncherHelper.java"
.implements Landroid/view/View$OnClickListener;

.field private final activity:Landroid/app/Activity;

.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CustomLauncherHelper$HeaderClickListener;->activity:Landroid/app/Activity;
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CustomLauncherHelper$HeaderClickListener;->activity:Landroid/app/Activity;
    if-nez v0, :done
    if-nez p1, :done
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I
    move-result v1
    :done
    return-void
.end method
