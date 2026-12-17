.class Lde/telekom/epub/reader/book_overview/BookOverviewActivity$1;
.super Ljava/lang/Object;
.source "BookOverviewActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->initTouch()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/book_overview/BookOverviewActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/book_overview/BookOverviewActivity;)V
    .locals 0

    .line 121
    iput-object p1, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity$1;->this$0:Lde/telekom/epub/reader/book_overview/BookOverviewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 124
    iget-object p1, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity$1;->this$0:Lde/telekom/epub/reader/book_overview/BookOverviewActivity;

    invoke-static {p1}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->access$100(Lde/telekom/epub/reader/book_overview/BookOverviewActivity;)Lde/telekom/epub/reader/model/DocumentInfo;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/DocumentInfo;->getAbstact()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lde/telekom/epub/reader/view/dialogs/DialogUtil;->getBookOverviewAbstractDialog(Landroid/content/Context;Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method
