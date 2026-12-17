.class Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$8;
.super Ljava/lang/Object;
.source "PagingModeManager.java"

# interfaces
.implements Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$ViewerSettingsChange;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->informViewerSettingsChange(Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$ViewerSettingsChange;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

.field final synthetic val$callback:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$ViewerSettingsChange;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$ViewerSettingsChange;)V
    .locals 0

    .line 208
    iput-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$8;->this$0:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    iput-object p2, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$8;->val$callback:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$ViewerSettingsChange;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 2

    .line 211
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$8;->this$0:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->access$302(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;Z)Z

    .line 212
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$8;->val$callback:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$ViewerSettingsChange;

    invoke-interface {v0, p1, p2}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$ViewerSettingsChange;->done(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public failed()V
    .locals 2

    .line 217
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$8;->this$0:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->access$302(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;Z)Z

    .line 218
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$8;->val$callback:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$ViewerSettingsChange;

    invoke-interface {v0}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$ViewerSettingsChange;->failed()V

    return-void
.end method
