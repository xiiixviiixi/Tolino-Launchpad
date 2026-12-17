.class Lde/telekom/epub/reader/book_overview/BookOverviewActivity$ChapterListTouchController;
.super Ljava/lang/Object;
.source "BookOverviewActivity.java"

# interfaces
.implements Lde/telekom/epub/reader/book_overview/ChapterListAdapter$IChapterItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/book_overview/BookOverviewActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ChapterListTouchController"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/book_overview/BookOverviewActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/reader/book_overview/BookOverviewActivity;)V
    .locals 0

    .line 289
    iput-object p1, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity$ChapterListTouchController;->this$0:Lde/telekom/epub/reader/book_overview/BookOverviewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/reader/book_overview/BookOverviewActivity;Lde/telekom/epub/reader/book_overview/BookOverviewActivity$1;)V
    .locals 0

    .line 289
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity$ChapterListTouchController;-><init>(Lde/telekom/epub/reader/book_overview/BookOverviewActivity;)V

    return-void
.end method


# virtual methods
.method public onChapterClicked(Landroid/view/View;I)V
    .locals 1

    .line 293
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v0, "jump to page"

    .line 294
    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 295
    iget-object p2, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity$ChapterListTouchController;->this$0:Lde/telekom/epub/reader/book_overview/BookOverviewActivity;

    const/16 v0, 0xb

    invoke-virtual {p2, v0, p1}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->setResult(ILandroid/content/Intent;)V

    .line 296
    iget-object p1, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity$ChapterListTouchController;->this$0:Lde/telekom/epub/reader/book_overview/BookOverviewActivity;

    invoke-virtual {p1}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->finish()V

    return-void
.end method
