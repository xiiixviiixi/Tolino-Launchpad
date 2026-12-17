.class public final Lde/telekom/epub/ui/activities/CustomLauncherHelper$OverflowSyncClickListener;
.super Ljava/lang/Object;
.source "CustomLauncherHelper.java"
.implements Landroid/view/View$OnClickListener;

.field private final context:Landroid/content/Context;

.method constructor <init>(Landroid/content/Context;Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CustomLauncherHelper$OverflowSyncClickListener;->context:Landroid/content/Context;
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CustomLauncherHelper$OverflowSyncClickListener;->context:Landroid/content/Context;
    if-eqz v0, :done
    const-string v1, "Sync started"
    const/4 v2, 0x0
    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :done
    return-void
.end method
