.class Lde/telekom/epub/reader/menu/ReaderMenuView$4;
.super Ljava/lang/Object;
.source "ReaderMenuView.java"

# interfaces
.implements Lde/telekom/epub/reader/menu/LitesRotationDialog$OnRotationsShouldBeChanged;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/menu/ReaderMenuView;->showRotationDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/menu/ReaderMenuView;)V
    .locals 0

    .line 816
    iput-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$4;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public rotateTo(I)V
    .locals 1

    .line 819
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$4;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/reader/model/ViewingConfig;->setOrientation(I)V

    .line 820
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$4;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1600(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/menu/IMenuPresenter;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$4;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v0

    invoke-interface {p1, v0}, Lde/telekom/epub/reader/menu/IMenuPresenter;->onViewingConfigChanged(Lde/telekom/epub/reader/model/ViewingConfig;)V

    return-void
.end method
