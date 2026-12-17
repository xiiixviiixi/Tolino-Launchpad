.class Lde/telekom/epub/reader/ReaderPresenter$10;
.super Ljava/lang/Object;
.source "ReaderPresenter.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/ReaderPresenter;->getOnInitCompleteListener()Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;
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

    .line 800
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$10;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onContentOpened(Lde/telekom/epub/reader/model/Pagination;ILandroid/graphics/Bitmap;)V
    .locals 1

    .line 803
    invoke-static {}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->getInstance()Lde/telekom/epub/utils/QuicklyOpenedBookFaker;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->deactivate()V

    .line 804
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$10;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {v0}, Lde/telekom/epub/reader/ReaderPresenter;->access$1100(Lde/telekom/epub/reader/ReaderPresenter;)V

    .line 805
    invoke-static {}, Lde/telekom/epub/utils/Benchmarker;->setOpenBookDone()V

    .line 806
    sget-object v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->GLR16_PARTIAL:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    iget v0, v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->enableMandatoryMode(I)V

    .line 807
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$10;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {v0}, Lde/telekom/epub/reader/ReaderPresenter;->access$900(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/model/DocumentInfo;

    move-result-object v0

    invoke-virtual {v0, p2}, Lde/telekom/epub/reader/model/DocumentInfo;->setPageCount(I)V

    .line 808
    iget-object p2, p0, Lde/telekom/epub/reader/ReaderPresenter$10;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {p2, p1}, Lde/telekom/epub/reader/ReaderPresenter;->access$300(Lde/telekom/epub/reader/ReaderPresenter;Lde/telekom/epub/reader/model/Pagination;)V

    .line 809
    iget-object p2, p0, Lde/telekom/epub/reader/ReaderPresenter$10;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {p2, p3}, Lde/telekom/epub/reader/ReaderPresenter;->access$1200(Lde/telekom/epub/reader/ReaderPresenter;Landroid/graphics/Bitmap;)V

    .line 810
    iget-object p2, p0, Lde/telekom/epub/reader/ReaderPresenter$10;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {p2}, Lde/telekom/epub/reader/ReaderPresenter;->access$100(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/IContentLayerHandler;

    move-result-object p2

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p3, p1}, Lde/telekom/epub/reader/IContentLayerHandler;->onUpdateContentLayer(Landroid/graphics/Bitmap;Ljava/lang/String;)V

    .line 811
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$10;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {p1}, Lde/telekom/epub/reader/ReaderPresenter;->access$1300(Lde/telekom/epub/reader/ReaderPresenter;)V

    .line 812
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$10;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {p1}, Lde/telekom/epub/reader/ReaderPresenter;->access$1400(Lde/telekom/epub/reader/ReaderPresenter;)V

    .line 813
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$10;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {p1}, Lde/telekom/epub/reader/ReaderPresenter;->access$1500(Lde/telekom/epub/reader/ReaderPresenter;)V

    return-void
.end method

.method public onFailedContentOpening(Ljava/lang/String;)V
    .locals 1

    .line 818
    invoke-static {}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->getInstance()Lde/telekom/epub/utils/QuicklyOpenedBookFaker;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->deactivate()V

    .line 819
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$10;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {v0}, Lde/telekom/epub/reader/ReaderPresenter;->access$100(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/IContentLayerHandler;

    move-result-object v0

    invoke-interface {v0, p1}, Lde/telekom/epub/reader/IContentLayerHandler;->finishWithError(Ljava/lang/String;)V

    return-void
.end method

.method public onRequestContentDeletion(Ljava/lang/String;)V
    .locals 3

    .line 824
    new-instance v0, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1}, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;-><init>(Ljava/lang/String;Z)V

    .line 826
    :try_start_0
    invoke-virtual {v0}, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;->execute()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 828
    invoke-static {}, Lde/telekom/epub/reader/ReaderPresenter;->access$400()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Deletion of file failed"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 829
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 831
    :goto_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    return-void
.end method
