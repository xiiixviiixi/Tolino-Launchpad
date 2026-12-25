.class Lde/telekom/epub/ui/activities/LauncherUpdater$11$1;
.super Ljava/lang/Object;
.source "LauncherUpdater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/LauncherUpdater$11;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$11;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/LauncherUpdater$11;)V
    .registers 2

    .line 560
    iput-object p1, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$11$1;->this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$11;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 563
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$11$1;->this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$11;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/LauncherUpdater$11;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$11$1;->this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$11;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/LauncherUpdater$11;->val$apk:Ljava/io/File;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$11$1;->this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$11;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/LauncherUpdater$11;->val$version:Ljava/lang/String;

    # invokes: Lde/telekom/epub/ui/activities/LauncherUpdater;->openInstaller(Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;)V
    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/activities/LauncherUpdater;->access$1400(Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;)V

    .line 564
    return-void
.end method
