.class Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$4;
.super Ljava/lang/Object;
.source "LibEpdPreloadMode.java"

# interfaces
.implements Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->terminate(Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;

.field final synthetic val$callback:Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;)V
    .locals 0

    .line 194
    iput-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$4;->this$0:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;

    iput-object p2, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$4;->val$callback:Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNewPage(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 197
    iget-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$4;->this$0:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;

    invoke-static {p1}, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->access$700(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;)Lde/telekom/epub/reader/cache/CacheManager;

    move-result-object p1

    const/4 p2, -0x1

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lde/telekom/epub/reader/cache/CacheManager;->requestCacheBoundsChange(II)V

    .line 198
    iget-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$4;->this$0:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->access$502(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;Lde/telekom/epub/reader/touch/ReaderTouchEvent;)Lde/telekom/epub/reader/touch/ReaderTouchEvent;

    .line 199
    iget-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$4;->this$0:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;

    invoke-static {p1, v0}, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->access$602(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;Z)Z

    .line 200
    iget-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$4;->val$callback:Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;

    invoke-interface {p1}, Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;->terminationFinished()V

    return-void
.end method

.method public onNoNewPage(Ljava/lang/Exception;)V
    .locals 2

    .line 205
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$4;->this$0:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;

    invoke-static {v0}, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->access$000(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 206
    iget-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$4;->this$0:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;

    invoke-static {p1}, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->access$700(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;)Lde/telekom/epub/reader/cache/CacheManager;

    move-result-object p1

    const/4 v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/reader/cache/CacheManager;->requestCacheBoundsChange(II)V

    .line 207
    iget-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$4;->this$0:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->access$502(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;Lde/telekom/epub/reader/touch/ReaderTouchEvent;)Lde/telekom/epub/reader/touch/ReaderTouchEvent;

    .line 208
    iget-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$4;->this$0:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;

    invoke-static {p1, v1}, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->access$602(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;Z)Z

    .line 209
    iget-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$4;->val$callback:Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;

    invoke-interface {p1}, Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;->terminationFinished()V

    return-void
.end method
