.class Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$7;
.super Ljava/lang/Object;
.source "PagingModeManager.java"

# interfaces
.implements Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnPagingFinished;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->requestJumpToCfi(Ljava/lang/String;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$JumpDone;)V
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

    .line 191
    iput-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$7;->this$0:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public pagingModeFinished()V
    .locals 2

    .line 194
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$7;->this$0:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->access$102(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;Z)Z

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "paging just finished /\\"

    .line 195
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method
