.class Lde/telekom/epub/ui/activities/LauncherUpdater$6;
.super Ljava/lang/Object;
.source "LauncherUpdater.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/LauncherUpdater;->showUpdateDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 334
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .registers 2

    .line 337
    const/4 p1, 0x0

    # setter for: Lde/telekom/epub/ui/activities/LauncherUpdater;->sDialogShowing:Z
    invoke-static {p1}, Lde/telekom/epub/ui/activities/LauncherUpdater;->access$902(Z)Z

    .line 338
    return-void
.end method
