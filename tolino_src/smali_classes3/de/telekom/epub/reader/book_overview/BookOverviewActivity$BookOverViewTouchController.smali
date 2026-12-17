.class Lde/telekom/epub/reader/book_overview/BookOverviewActivity$BookOverViewTouchController;
.super Ljava/lang/Object;
.source "BookOverviewActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/book_overview/BookOverviewActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "BookOverViewTouchController"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/book_overview/BookOverviewActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/reader/book_overview/BookOverviewActivity;)V
    .locals 0

    .line 267
    iput-object p1, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity$BookOverViewTouchController;->this$0:Lde/telekom/epub/reader/book_overview/BookOverviewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/reader/book_overview/BookOverviewActivity;Lde/telekom/epub/reader/book_overview/BookOverviewActivity$1;)V
    .locals 0

    .line 267
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity$BookOverViewTouchController;-><init>(Lde/telekom/epub/reader/book_overview/BookOverviewActivity;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 271
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    sparse-switch p1, :sswitch_data_0

    goto :goto_0

    .line 280
    :sswitch_0
    iget-object p1, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity$BookOverViewTouchController;->this$0:Lde/telekom/epub/reader/book_overview/BookOverviewActivity;

    const/4 v0, 0x2

    invoke-static {p1, v0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->access$300(Lde/telekom/epub/reader/book_overview/BookOverviewActivity;I)V

    goto :goto_0

    .line 274
    :sswitch_1
    iget-object p1, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity$BookOverViewTouchController;->this$0:Lde/telekom/epub/reader/book_overview/BookOverviewActivity;

    invoke-virtual {p1}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->finish()V

    goto :goto_0

    .line 277
    :sswitch_2
    iget-object p1, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity$BookOverViewTouchController;->this$0:Lde/telekom/epub/reader/book_overview/BookOverviewActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->access$300(Lde/telekom/epub/reader/book_overview/BookOverviewActivity;I)V

    :goto_0
    return-void

    :sswitch_data_0
    .sparse-switch
        0x7f080123 -> :sswitch_2
        0x7f08012e -> :sswitch_1
        0x7f08012f -> :sswitch_1
        0x7f080135 -> :sswitch_0
    .end sparse-switch
.end method
