.class Lde/telekom/epub/ui/manga/MangaReaderActivity$18;
.super Ljava/lang/Object;
.source "MangaReaderActivity.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaReaderActivity;->setupHeaderDivider()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V
    .registers 2

    .line 623
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .registers 10

    .line 627
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsVisible:Z
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result p1

    if-nez p1, :cond_10

    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationVisible:Z
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$500(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result p1

    if-eqz p1, :cond_15

    :cond_10
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateHeaderDivider()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$2700(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    .line 628
    :cond_15
    return-void
.end method
