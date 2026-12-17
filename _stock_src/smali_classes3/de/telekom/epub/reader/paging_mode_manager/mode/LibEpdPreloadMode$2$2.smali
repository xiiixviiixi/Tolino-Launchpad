.class Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2$2;
.super Ljava/lang/Object;
.source "LibEpdPreloadMode.java"

# interfaces
.implements Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2;->onNoNewPage(Ljava/lang/Exception;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2;

.field final synthetic val$e:Ljava/lang/Exception;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2;Ljava/lang/Exception;)V
    .locals 0

    .line 123
    iput-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2$2;->this$1:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2;

    iput-object p2, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2$2;->val$e:Ljava/lang/Exception;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public terminationFinished()V
    .locals 2

    .line 126
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2$2;->this$1:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2;

    iget-object v0, v0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2;->val$listener:Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnPagingFinished;

    invoke-interface {v0}, Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnPagingFinished;->pagingModeFinished()V

    .line 127
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2$2;->this$1:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2;

    iget-object v0, v0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2;->val$callback:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    iget-object v1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$2$2;->val$e:Ljava/lang/Exception;

    invoke-interface {v0, v1}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;->onNoNewPage(Ljava/lang/Exception;)V

    return-void
.end method
