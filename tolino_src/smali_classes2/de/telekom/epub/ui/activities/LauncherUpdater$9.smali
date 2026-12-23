.class Lde/telekom/epub/ui/activities/LauncherUpdater$9;
.super Ljava/lang/Object;
.source "LauncherUpdater.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/LauncherUpdater;->showAllowUnknownSourcesDialog(Landroid/app/Activity;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 525
    iput-object p1, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$9;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 528
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 529
    iget-object p1, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$9;->val$activity:Landroid/app/Activity;

    # invokes: Lde/telekom/epub/ui/activities/LauncherUpdater;->clearPending(Landroid/content/Context;)V
    invoke-static {p1}, Lde/telekom/epub/ui/activities/LauncherUpdater;->access$1300(Landroid/content/Context;)V

    .line 530
    const-string p1, "TOLINO_UPDATE"

    const-string p2, "unknown sources prompt postponed"

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 531
    return-void
.end method
