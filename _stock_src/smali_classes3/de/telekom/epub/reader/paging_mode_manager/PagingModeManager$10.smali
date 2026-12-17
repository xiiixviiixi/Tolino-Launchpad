.class Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$10;
.super Ljava/lang/Object;
.source "PagingModeManager.java"

# interfaces
.implements Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->update(Lde/telekom/epub/reader/touch/ReaderTouchEvent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

.field final synthetic val$rte:Lde/telekom/epub/reader/touch/ReaderTouchEvent;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;Lde/telekom/epub/reader/touch/ReaderTouchEvent;)V
    .locals 0

    .line 274
    iput-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$10;->this$0:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    iput-object p2, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$10;->val$rte:Lde/telekom/epub/reader/touch/ReaderTouchEvent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public terminationFinished()V
    .locals 2

    .line 277
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$10;->this$0:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    invoke-static {v0}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->access$000(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "paging mode terminated: /\\"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 278
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$10;->this$0:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    iget-object v1, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$10;->val$rte:Lde/telekom/epub/reader/touch/ReaderTouchEvent;

    invoke-static {v0, v1}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->access$400(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;Lde/telekom/epub/reader/touch/ReaderTouchEvent;)V

    return-void
.end method
