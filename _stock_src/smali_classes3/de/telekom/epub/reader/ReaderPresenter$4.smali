.class Lde/telekom/epub/reader/ReaderPresenter$4;
.super Ljava/lang/Object;
.source "ReaderPresenter.java"

# interfaces
.implements Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/ReaderPresenter;->handleOpenMenuTouchEvent()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/ReaderPresenter;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/ReaderPresenter;)V
    .locals 0

    .line 409
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$4;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public terminationFinished()V
    .locals 4

    .line 412
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$4;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {v0}, Lde/telekom/epub/reader/ReaderPresenter;->access$100(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/IContentLayerHandler;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter$4;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {v1}, Lde/telekom/epub/reader/ReaderPresenter;->access$500(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/model/Pagination;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v1

    new-instance v2, Lde/telekom/epub/reader/model/ViewingConfig;

    iget-object v3, p0, Lde/telekom/epub/reader/ReaderPresenter$4;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {v3}, Lde/telekom/epub/reader/ReaderPresenter;->access$600(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    move-result-object v3

    invoke-interface {v3}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->getViewingSettingsHandler()Lde/telekom/epub/reader/renderingengine/IRenderingEngine$ViewingSettingsHandler;

    move-result-object v3

    invoke-interface {v3}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine$ViewingSettingsHandler;->getViewingConfig()Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v3

    invoke-direct {v2, v3}, Lde/telekom/epub/reader/model/ViewingConfig;-><init>(Lde/telekom/epub/reader/model/ViewingConfig;)V

    invoke-interface {v0, v1, v2}, Lde/telekom/epub/reader/IContentLayerHandler;->onToggleMenu(ILde/telekom/epub/reader/model/ViewingConfig;)V

    .line 413
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$4;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lde/telekom/epub/reader/ReaderPresenter;->toggleMenuInProgress:Z

    return-void
.end method
