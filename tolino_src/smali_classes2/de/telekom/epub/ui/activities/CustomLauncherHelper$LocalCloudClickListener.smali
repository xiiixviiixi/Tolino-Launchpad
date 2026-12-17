.class public final Lde/telekom/epub/ui/activities/CustomLauncherHelper$LocalCloudClickListener;
.super Ljava/lang/Object;
.source "CustomLauncherHelper.java"
.implements Landroid/view/View$OnClickListener;

.field private final activity:Landroid/app/Activity;

.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CustomLauncherHelper$LocalCloudClickListener;->activity:Landroid/app/Activity;
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4

    sget-boolean v0, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->showCloudBooks:Z
    if-eqz v0, :to_cloud
    const/4 v0, 0x0
    goto :store
    :to_cloud
    const/4 v0, 0x1
    :store
    sput-boolean v0, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->showCloudBooks:Z

    const-string v1, "TOLINO_MODE:click"
    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;
    move-result-object v2
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, p0, Lde/telekom/epub/ui/activities/CustomLauncherHelper$LocalCloudClickListener;->activity:Landroid/app/Activity;
    if-eqz v1, :done

    invoke-static {v1}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->refreshForModeChange(Landroid/app/Activity;)V

    if-nez v0, :cloud_text
    const-string v2, "Local library"
    goto :show_toast
    :cloud_text
    const-string v2, "Cloud library"
    :show_toast
    const/4 v3, 0x0
    invoke-static {v1, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :done
    return-void
.end method
