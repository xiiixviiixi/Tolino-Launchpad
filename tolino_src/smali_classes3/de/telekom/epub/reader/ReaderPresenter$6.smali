.class Lde/telekom/epub/reader/ReaderPresenter$6;
.super Ljava/lang/Object;
.source "ReaderPresenter.java"

# interfaces
.implements Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/ReaderPresenter;->initPagingModeManager(Landroid/graphics/Bitmap;)V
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

    .line 456
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$6;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNewPage(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 459
    sget-object v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->GLR16_PARTIAL:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    iget v0, v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->enableMandatoryMode(I)V

    .line 460
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$6;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {v0, p1}, Lde/telekom/epub/reader/ReaderPresenter;->access$300(Lde/telekom/epub/reader/ReaderPresenter;Lde/telekom/epub/reader/model/Pagination;)V

    if-eqz p1, :cond_0

    .line 464
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    .line 466
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$6;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {v0}, Lde/telekom/epub/reader/ReaderPresenter;->access$100(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/IContentLayerHandler;

    move-result-object v0

    invoke-interface {v0, p2, p1}, Lde/telekom/epub/reader/IContentLayerHandler;->onUpdateContentLayer(Landroid/graphics/Bitmap;Ljava/lang/String;)V

    return-void
.end method

.method public onNoNewPage(Ljava/lang/Exception;)V
    .locals 1

    .line 471
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AlreadyLastPageException"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 472
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsEndlessReadModeEnabled()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 473
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$6;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {p1}, Lde/telekom/epub/reader/ReaderPresenter;->access$700(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->requestJumpToPage(I)V

    goto :goto_0

    .line 475
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$6;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {p1}, Lde/telekom/epub/reader/ReaderPresenter;->access$800(Lde/telekom/epub/reader/ReaderPresenter;)V

    :cond_1
    :goto_0
    const-string p1, "ReaderPresenter"

    const-string v0, "onNoNewPage"

    .line 478
    invoke-static {p1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
