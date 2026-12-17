.class Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$9;
.super Ljava/lang/Object;
.source "PagingModeManager.java"

# interfaces
.implements Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnPagingFinished;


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


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;)V
    .locals 0

    .line 262
    iput-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$9;->this$0:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public pagingModeFinished()V
    .locals 2

    .line 265
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$9;->this$0:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->access$102(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;Z)Z

    .line 266
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$9;->this$0:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    invoke-static {v0}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->access$000(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "paging just finished /\\"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
