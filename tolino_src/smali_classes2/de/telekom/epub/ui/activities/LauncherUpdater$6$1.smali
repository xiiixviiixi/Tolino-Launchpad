.class Lde/telekom/epub/ui/activities/LauncherUpdater$6$1;
.super Ljava/lang/Object;
.source "LauncherUpdater.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/LauncherUpdater$Progress;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/LauncherUpdater$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$6;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/LauncherUpdater$6;)V
    .registers 2

    .line 346
    iput-object p1, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$6$1;->this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgress(I)V
    .registers 4

    .line 349
    # getter for: Lde/telekom/epub/ui/activities/LauncherUpdater;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lde/telekom/epub/ui/activities/LauncherUpdater;->access$700()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/LauncherUpdater$6$1$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/LauncherUpdater$6$1$1;-><init>(Lde/telekom/epub/ui/activities/LauncherUpdater$6$1;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 360
    return-void
.end method
