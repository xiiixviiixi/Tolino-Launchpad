.class Lde/telekom/epub/ui/activities/ReaderFastOpen$Continue;
.super Ljava/lang/Object;
.source "ReaderFastOpen.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final activity:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

.field private final iv:[B

.field private final pw:[B


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;[B[B)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReaderFastOpen$Continue;->activity:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/ReaderFastOpen$Continue;->pw:[B

    iput-object p3, p0, Lde/telekom/epub/ui/activities/ReaderFastOpen$Continue;->iv:[B

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReaderFastOpen$Continue;->activity:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReaderFastOpen;->peekContainer(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lorg/readium/sdk/android/Container;

    move-result-object v1

    if-nez v1, :cond_1

    return-void

    :cond_1
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :discard

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v2

    if-nez v2, :discard

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReaderFastOpen$Continue;->pw:[B

    iget-object v3, p0, Lde/telekom/epub/ui/activities/ReaderFastOpen$Continue;->iv:[B

    invoke-static {v0, v2, v3}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$000(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;[B[B)Z

    move-result v2

    if-eqz v2, :cond_done

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReaderFastOpen;->postOpen(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    :cond_done
    return-void

    :discard
    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReaderFastOpen;->takeContainer(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lorg/readium/sdk/android/Container;

    invoke-static {v1}, Lorg/readium/sdk/android/EPub3;->closeBook(Lorg/readium/sdk/android/Container;)V

    return-void
.end method
