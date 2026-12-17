.class Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$1;
.super Ljava/lang/Object;
.source "PagingModeManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->initPageturnTimeout()V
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

    .line 70
    iput-object p1, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$1;->this$0:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 73
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$1;->this$0:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    invoke-static {v0}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->access$000(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "paging just finished by x /\\"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    iget-object v0, p0, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$1;->this$0:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->access$102(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;Z)Z

    return-void
.end method
