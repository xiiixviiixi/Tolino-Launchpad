.class Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$1$1;
.super Ljava/lang/Object;
.source "LibEpdPreloadMode.java"

# interfaces
.implements Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$1;->onNoNewPage(Ljava/lang/Exception;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$1;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$1;)V
    .locals 0

    .line 88
    iput-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$1$1;->this$1:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public terminationFinished()V
    .locals 1

    .line 91
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$1$1;->this$1:Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$1;

    iget-object v0, v0, Lde/telekom/epub/reader/paging_mode_manager/mode/LibEpdPreloadMode$1;->val$listener:Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnPagingFinished;

    invoke-interface {v0}, Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnPagingFinished;->pagingModeFinished()V

    return-void
.end method
