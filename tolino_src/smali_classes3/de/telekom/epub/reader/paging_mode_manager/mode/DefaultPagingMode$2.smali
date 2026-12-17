.class Lde/telekom/epub/reader/paging_mode_manager/mode/DefaultPagingMode$2;
.super Ljava/lang/Object;
.source "DefaultPagingMode.java"

# interfaces
.implements Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/paging_mode_manager/mode/DefaultPagingMode;->start(Lde/telekom/epub/reader/cache/CacheManager;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnPagingFinished;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/paging_mode_manager/mode/DefaultPagingMode;

.field final synthetic val$callback:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

.field final synthetic val$listener:Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnPagingFinished;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/paging_mode_manager/mode/DefaultPagingMode;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnPagingFinished;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/DefaultPagingMode$2;->this$0:Lde/telekom/epub/reader/paging_mode_manager/mode/DefaultPagingMode;

    iput-object p2, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/DefaultPagingMode$2;->val$callback:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    iput-object p3, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/DefaultPagingMode$2;->val$listener:Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnPagingFinished;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNewPage(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 70
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/DefaultPagingMode$2;->val$callback:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    if-eqz v0, :cond_0

    .line 71
    invoke-interface {v0, p1, p2}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;->onNewPage(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    .line 73
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/DefaultPagingMode$2;->val$listener:Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnPagingFinished;

    if-eqz p1, :cond_1

    .line 74
    invoke-interface {p1}, Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnPagingFinished;->pagingModeFinished()V

    :cond_1
    return-void
.end method

.method public onNoNewPage(Ljava/lang/Exception;)V
    .locals 1

    .line 80
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/DefaultPagingMode$2;->val$callback:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    if-eqz v0, :cond_0

    .line 81
    invoke-interface {v0, p1}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;->onNoNewPage(Ljava/lang/Exception;)V

    .line 83
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/DefaultPagingMode$2;->val$listener:Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnPagingFinished;

    if-eqz p1, :cond_1

    .line 84
    invoke-interface {p1}, Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnPagingFinished;->pagingModeFinished()V

    :cond_1
    return-void
.end method
