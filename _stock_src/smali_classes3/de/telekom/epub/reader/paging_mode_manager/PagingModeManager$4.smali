.class Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$4;
.super Ljava/lang/Object;
.source "PagingModeManager.java"

# interfaces
.implements Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->stopPreloadingPagingModesAsync(Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

.field final synthetic val$finished:Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;)V
    .locals 0

    .line 136
    iput-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$4;->this$0:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    iput-object p2, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$4;->val$finished:Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public terminationFinished()V
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "stopPreloadingPagingModesAsync() -> a mode was successfully stopped. /\\"

    .line 139
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 140
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$4;->this$0:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    iget-object v1, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$4;->val$finished:Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->stopPreloadingPagingModesAsync(Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;)V

    return-void
.end method
