.class Lde/telekom/epub/reader/ReaderPresenter$3$1$1;
.super Ljava/lang/Object;
.source "ReaderPresenter.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/ReaderPresenter$3$1;->invalidated()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lde/telekom/epub/reader/ReaderPresenter$3$1;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/ReaderPresenter$3$1;)V
    .locals 0

    .line 360
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$3$1$1;->this$2:Lde/telekom/epub/reader/ReaderPresenter$3$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public pageRendered(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 3

    .line 363
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$3$1$1;->this$2:Lde/telekom/epub/reader/ReaderPresenter$3$1;

    iget-object v0, v0, Lde/telekom/epub/reader/ReaderPresenter$3$1;->this$1:Lde/telekom/epub/reader/ReaderPresenter$3;

    iget-object v0, v0, Lde/telekom/epub/reader/ReaderPresenter$3;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {v0}, Lde/telekom/epub/reader/ReaderPresenter;->access$100(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/IContentLayerHandler;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p2, p1}, Lde/telekom/epub/reader/IContentLayerHandler;->onUpdateContentLayer(Landroid/graphics/Bitmap;Ljava/lang/String;)V

    .line 364
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$3$1$1;->this$2:Lde/telekom/epub/reader/ReaderPresenter$3$1;

    iget-object p1, p1, Lde/telekom/epub/reader/ReaderPresenter$3$1;->this$1:Lde/telekom/epub/reader/ReaderPresenter$3;

    iget-object p1, p1, Lde/telekom/epub/reader/ReaderPresenter$3;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    const/4 p2, 0x0

    iput-boolean p2, p1, Lde/telekom/epub/reader/ReaderPresenter;->dogearInProgress:Z

    return-void
.end method

.method public renderingFailed(Ljava/lang/Exception;)V
    .locals 1

    .line 369
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 370
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$3$1$1;->this$2:Lde/telekom/epub/reader/ReaderPresenter$3$1;

    iget-object p1, p1, Lde/telekom/epub/reader/ReaderPresenter$3$1;->this$1:Lde/telekom/epub/reader/ReaderPresenter$3;

    iget-object p1, p1, Lde/telekom/epub/reader/ReaderPresenter$3;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lde/telekom/epub/reader/ReaderPresenter;->dogearInProgress:Z

    return-void
.end method
