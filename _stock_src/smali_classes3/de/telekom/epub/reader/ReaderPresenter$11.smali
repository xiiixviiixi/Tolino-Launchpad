.class Lde/telekom/epub/reader/ReaderPresenter$11;
.super Ljava/lang/Object;
.source "ReaderPresenter.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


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

    .line 849
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$11;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 852
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$11;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {p1}, Lde/telekom/epub/reader/ReaderPresenter;->access$1600(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->dismissDialog()V

    .line 853
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$11;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-virtual {p1}, Lde/telekom/epub/reader/ReaderPresenter;->handleFinish()V

    return-void
.end method
