.class Lde/telekom/epub/ui/activities/LauncherUpdater$3;
.super Ljava/lang/Object;
.source "LauncherUpdater.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/LauncherUpdater;->showUpdateDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$current:Ljava/lang/String;

.field final synthetic val$remoteVersion:Ljava/lang/String;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 312
    iput-object p1, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$3;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$3;->val$remoteVersion:Ljava/lang/String;

    iput-object p3, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$3;->val$url:Ljava/lang/String;

    iput-object p4, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$3;->val$current:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 315
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 316
    iget-object p1, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$3;->val$activity:Landroid/app/Activity;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$3;->val$remoteVersion:Ljava/lang/String;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$3;->val$url:Ljava/lang/String;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$3;->val$current:Ljava/lang/String;

    # invokes: Lde/telekom/epub/ui/activities/LauncherUpdater;->startDownload(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {p1, p2, v0, v1}, Lde/telekom/epub/ui/activities/LauncherUpdater;->access$800(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 317
    return-void
.end method
