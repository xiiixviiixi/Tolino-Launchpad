.class Lde/telekom/epub/reader/ReaderPresenter$12;
.super Ljava/lang/Object;
.source "ReaderPresenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/ReaderPresenter;->handlePleaseWaitDialog()V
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

    .line 856
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$12;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 859
    invoke-static {}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->getInstance()Lde/telekom/epub/utils/QuicklyOpenedBookFaker;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->deactivate()V

    .line 860
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$12;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {v0}, Lde/telekom/epub/reader/ReaderPresenter;->access$1600(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->showDialog()V

    return-void
.end method
