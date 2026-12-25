.class Lde/telekom/epub/ui/manga/AniListQrDialog$4;
.super Ljava/lang/Object;
.source "AniListQrDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/AniListQrDialog;->refreshScreen()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/AniListQrDialog;)V
    .registers 2

    .line 259
    iput-object p1, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$4;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 262
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$4;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    # getter for: Lde/telekom/epub/ui/manga/AniListQrDialog;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$200(Lde/telekom/epub/ui/manga/AniListQrDialog;)Z

    move-result v0

    if-nez v0, :cond_12

    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$4;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    # getter for: Lde/telekom/epub/ui/manga/AniListQrDialog;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$1200(Lde/telekom/epub/ui/manga/AniListQrDialog;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 263
    :cond_12
    return-void
.end method
