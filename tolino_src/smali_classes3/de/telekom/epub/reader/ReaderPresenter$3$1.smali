.class Lde/telekom/epub/reader/ReaderPresenter$3$1;
.super Ljava/lang/Object;
.source "ReaderPresenter.java"

# interfaces
.implements Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/ReaderPresenter$3;->terminationFinished()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/reader/ReaderPresenter$3;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/ReaderPresenter$3;)V
    .locals 0

    .line 357
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$3$1;->this$1:Lde/telekom/epub/reader/ReaderPresenter$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public failed(Ljava/lang/Exception;)V
    .locals 1

    .line 382
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 383
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$3$1;->this$1:Lde/telekom/epub/reader/ReaderPresenter$3;

    iget-object p1, p1, Lde/telekom/epub/reader/ReaderPresenter$3;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lde/telekom/epub/reader/ReaderPresenter;->dogearInProgress:Z

    return-void
.end method

.method public invalidated()V
    .locals 3

    .line 360
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$3$1;->this$1:Lde/telekom/epub/reader/ReaderPresenter$3;

    iget-object v0, v0, Lde/telekom/epub/reader/ReaderPresenter$3;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {v0}, Lde/telekom/epub/reader/ReaderPresenter;->access$600(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter$3$1;->this$1:Lde/telekom/epub/reader/ReaderPresenter$3;

    iget-object v1, v1, Lde/telekom/epub/reader/ReaderPresenter$3;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {v1}, Lde/telekom/epub/reader/ReaderPresenter;->access$500(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/model/Pagination;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/reader/ReaderPresenter$3$1$1;

    invoke-direct {v2, p0}, Lde/telekom/epub/reader/ReaderPresenter$3$1$1;-><init>(Lde/telekom/epub/reader/ReaderPresenter$3$1;)V

    invoke-interface {v0, v1, v2}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->toggleDogear(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    return-void
.end method

.method public success(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 0

    return-void
.end method
