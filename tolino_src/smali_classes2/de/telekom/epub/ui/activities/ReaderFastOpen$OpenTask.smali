.class Lde/telekom/epub/ui/activities/ReaderFastOpen$OpenTask;
.super Ljava/lang/Object;
.source "ReaderFastOpen.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final activity:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

.field private final iv:[B

.field private final path:Ljava/lang/String;

.field private final pw:[B


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;[B[B)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReaderFastOpen$OpenTask;->activity:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/ReaderFastOpen$OpenTask;->path:Ljava/lang/String;

    iput-object p3, p0, Lde/telekom/epub/ui/activities/ReaderFastOpen$OpenTask;->pw:[B

    iput-object p4, p0, Lde/telekom/epub/ui/activities/ReaderFastOpen$OpenTask;->iv:[B

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    const/4 v0, 0x0

    :try_start_0
    iget-object v4, p0, Lde/telekom/epub/ui/activities/ReaderFastOpen$OpenTask;->activity:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v4}, Lorg/readium/sdk/android/EPub3;->setSdkErrorHandler(Lorg/readium/sdk/android/SdkErrorHandler;)V

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReaderFastOpen$OpenTask;->path:Ljava/lang/String;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReaderFastOpen$OpenTask;->pw:[B

    iget-object v3, p0, Lde/telekom/epub/ui/activities/ReaderFastOpen$OpenTask;->iv:[B

    invoke-static {v1, v2, v3}, Lorg/readium/sdk/android/EPub3;->openBook(Ljava/lang/String;[B[B)Lorg/readium/sdk/android/Container;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :after_open

    :catchall_0
    move-exception v1

    :try_start_1
    const-string v2, "ReaderFastOpen"

    const-string v3, "native open failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :after_open

    :catchall_1
    move-exception v1

    :after_open
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReaderFastOpen$OpenTask;->activity:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v1, v0}, Lde/telekom/epub/ui/activities/ReaderFastOpen;->storeContainer(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Lorg/readium/sdk/android/Container;)V

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    new-instance v3, Landroid/os/Handler;

    invoke-direct {v3, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v4, Lde/telekom/epub/ui/activities/ReaderFastOpen$Continue;

    iget-object v5, p0, Lde/telekom/epub/ui/activities/ReaderFastOpen$OpenTask;->pw:[B

    iget-object v6, p0, Lde/telekom/epub/ui/activities/ReaderFastOpen$OpenTask;->iv:[B

    invoke-direct {v4, v1, v5, v6}, Lde/telekom/epub/ui/activities/ReaderFastOpen$Continue;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;[B[B)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
