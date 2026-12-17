.class Lde/telekom/epub/reader/ReaderPresenter$3;
.super Ljava/lang/Object;
.source "ReaderPresenter.java"

# interfaces
.implements Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/ReaderPresenter;->handleToggleDogearButtonPress()V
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

    .line 354
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$3;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public terminationFinished()V
    .locals 2

    .line 357
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$3;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {v0}, Lde/telekom/epub/reader/ReaderPresenter;->access$700(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/reader/ReaderPresenter$3$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/reader/ReaderPresenter$3$1;-><init>(Lde/telekom/epub/reader/ReaderPresenter$3;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->clearCacheForNextAction(Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;)V

    return-void
.end method
