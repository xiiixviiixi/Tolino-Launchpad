.class final Lde/telekom/epub/ui/activities/BasicViewerActivity$KillActivityReceiver;
.super Landroid/content/BroadcastReceiver;
.source "BasicViewerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "KillActivityReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 0

    .line 465
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$KillActivityReceiver;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/activities/BasicViewerActivity$1;)V
    .locals 0

    .line 465
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$KillActivityReceiver;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 469
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "de.telekom.epub.intent.BROADCAST_ACTION_KILL_READER_WHEN_FILE_AWAY_ONLY"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 471
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$KillActivityReceiver;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->filePath:Ljava/lang/String;

    if-eqz p1, :cond_0

    .line 472
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$KillActivityReceiver;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->filePath:Ljava/lang/String;

    invoke-static {p1}, Lde/telekom/epub/utils/SDCardChecker;->isOnInternalSdcard(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const-string p2, "Currently opened file is on internal sdcard, no need to finish reader."

    .line 473
    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 478
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$KillActivityReceiver;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$502(Lde/telekom/epub/ui/activities/BasicViewerActivity;Z)Z

    .line 479
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$KillActivityReceiver;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->finish()V

    return-void
.end method
