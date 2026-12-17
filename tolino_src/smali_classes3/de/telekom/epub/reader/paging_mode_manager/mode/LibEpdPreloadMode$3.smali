.class Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$3;
.super Ljava/lang/Object;
.source "LibEpdPreloadMode.java"

# interfaces
.implements Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->terminate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;)V
    .locals 0

    .line 160
    iput-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$3;->this$0:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNewPage(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 163
    iget-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$3;->this$0:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->access$502(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;Lde/telekom/epub/reader/touch/ReaderTouchEvent;)Lde/telekom/epub/reader/touch/ReaderTouchEvent;

    .line 164
    iget-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$3;->this$0:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->access$602(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;Z)Z

    return-void
.end method

.method public onNoNewPage(Ljava/lang/Exception;)V
    .locals 1

    .line 169
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$3;->this$0:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;

    invoke-static {v0}, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->access$000(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    iget-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$3;->this$0:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->access$502(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;Lde/telekom/epub/reader/touch/ReaderTouchEvent;)Lde/telekom/epub/reader/touch/ReaderTouchEvent;

    .line 171
    iget-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$3;->this$0:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;->access$602(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode;Z)Z

    return-void
.end method
