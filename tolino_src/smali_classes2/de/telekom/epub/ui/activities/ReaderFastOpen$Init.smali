.class Lde/telekom/epub/ui/activities/ReaderFastOpen$Init;
.super Ljava/lang/Object;
.source "ReaderFastOpen.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final activity:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReaderFastOpen$Init;->activity:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReaderFastOpen$Init;->activity:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_return

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_return
    return-void

    :cond_1
    const-string v1, "initLcpService"

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ReaderFastOpen;->invokeNoArg(Ljava/lang/Object;Ljava/lang/String;)Z

    const-string v1, "handleDeliverable"

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ReaderFastOpen;->invokeNoArg(Ljava/lang/Object;Ljava/lang/String;)Z

    const-string v1, "initWebView"

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ReaderFastOpen;->invokeNoArg(Ljava/lang/Object;Ljava/lang/String;)Z

    return-void
.end method
