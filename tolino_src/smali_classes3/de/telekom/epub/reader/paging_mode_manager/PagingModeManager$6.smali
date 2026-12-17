.class Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$6;
.super Ljava/lang/Object;
.source "PagingModeManager.java"

# interfaces
.implements Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->requestJumpToCfi(Ljava/lang/String;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$JumpDone;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

.field final synthetic val$jumpDone:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$JumpDone;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$JumpDone;)V
    .locals 0

    .line 175
    iput-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$6;->this$0:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    iput-object p2, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$6;->val$jumpDone:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$JumpDone;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNewPage(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 178
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$6;->val$jumpDone:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$JumpDone;

    if-eqz v0, :cond_0

    .line 179
    invoke-interface {v0, p1}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$JumpDone;->onJumpFinished(Lde/telekom/epub/reader/model/Pagination;)V

    .line 181
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$6;->this$0:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    invoke-static {v0}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->access$200(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;)Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;->onNewPage(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public onNoNewPage(Ljava/lang/Exception;)V
    .locals 1

    .line 186
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$6;->val$jumpDone:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$JumpDone;

    if-eqz v0, :cond_0

    .line 187
    invoke-interface {v0, p1}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$JumpDone;->onJumpFailed(Ljava/lang/Exception;)V

    .line 189
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$6;->this$0:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    invoke-static {v0}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->access$200(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;)Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    move-result-object v0

    invoke-interface {v0, p1}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;->onNoNewPage(Ljava/lang/Exception;)V

    return-void
.end method
