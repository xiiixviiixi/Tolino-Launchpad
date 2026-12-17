.class Lde/telekom/epub/reader/ReaderPresenter$2;
.super Ljava/lang/Object;
.source "ReaderPresenter.java"

# interfaces
.implements Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$ViewerSettingsChange;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/ReaderPresenter;->handleOnNewRenderingConfig(Lde/telekom/epub/reader/model/ViewingConfig;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/ReaderPresenter;

.field final synthetic val$screenRotation:Z

.field final synthetic val$viewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

.field final synthetic val$viewingConfigNew:Lde/telekom/epub/reader/model/ViewingConfig;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/ReaderPresenter;ZLde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/model/ViewingConfig;)V
    .locals 0

    .line 278
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$2;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    iput-boolean p2, p0, Lde/telekom/epub/reader/ReaderPresenter$2;->val$screenRotation:Z

    iput-object p3, p0, Lde/telekom/epub/reader/ReaderPresenter$2;->val$viewingConfigNew:Lde/telekom/epub/reader/model/ViewingConfig;

    iput-object p4, p0, Lde/telekom/epub/reader/ReaderPresenter$2;->val$viewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 3

    .line 281
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$2;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {v0}, Lde/telekom/epub/reader/ReaderPresenter;->access$100(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/IContentLayerHandler;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "TODO"

    invoke-interface {v0, v1, v2}, Lde/telekom/epub/reader/IContentLayerHandler;->onUpdateContentLayer(Landroid/graphics/Bitmap;Ljava/lang/String;)V

    .line 282
    iget-boolean v0, p0, Lde/telekom/epub/reader/ReaderPresenter$2;->val$screenRotation:Z

    if-eqz v0, :cond_0

    .line 283
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$2;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {v0}, Lde/telekom/epub/reader/ReaderPresenter;->access$200(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/IContentLayerHandler$RotatableView;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter$2;->val$viewingConfigNew:Lde/telekom/epub/reader/model/ViewingConfig;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/ViewingConfig;->getOrientation()I

    move-result v1

    invoke-interface {v0, v1}, Lde/telekom/epub/reader/IContentLayerHandler$RotatableView;->changeRotation(I)V

    .line 285
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$2;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {v0}, Lde/telekom/epub/reader/ReaderPresenter;->access$100(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/IContentLayerHandler;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p2, v1}, Lde/telekom/epub/reader/IContentLayerHandler;->onUpdateContentLayer(Landroid/graphics/Bitmap;Ljava/lang/String;)V

    .line 286
    iget-object p2, p0, Lde/telekom/epub/reader/ReaderPresenter$2;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {p2, p1}, Lde/telekom/epub/reader/ReaderPresenter;->access$300(Lde/telekom/epub/reader/ReaderPresenter;Lde/telekom/epub/reader/model/Pagination;)V

    .line 287
    iget-boolean p1, p0, Lde/telekom/epub/reader/ReaderPresenter$2;->val$screenRotation:Z

    if-eqz p1, :cond_1

    .line 288
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$2;->val$viewingConfigNew:Lde/telekom/epub/reader/model/ViewingConfig;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getOrientation()I

    move-result p1

    invoke-static {p1}, Lde/telekom/epub/ui/utils/SleepscreenUtil;->changeSleepscreenOrientation(I)V

    :cond_1
    return-void
.end method

.method public failed()V
    .locals 3

    .line 294
    invoke-static {}, Lde/telekom/epub/reader/ReaderPresenter;->access$400()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleOnNewRenderingConfig(viewingConfig) -> failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/reader/ReaderPresenter$2;->val$viewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/ViewingConfig;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
