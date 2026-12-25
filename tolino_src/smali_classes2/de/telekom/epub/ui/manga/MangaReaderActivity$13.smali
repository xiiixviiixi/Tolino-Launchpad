.class Lde/telekom/epub/ui/manga/MangaReaderActivity$13;
.super Ljava/lang/Object;
.source "MangaReaderActivity.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaReaderActivity;->bindControls()V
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

    .line 444
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 3

    .line 447
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsUpdating:Z
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$1900(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result p1

    if-eqz p1, :cond_9

    return-void

    .line 448
    :cond_9
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->swipeScroll:Z
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$2000(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result p1

    if-ne p1, p2, :cond_12

    return-void

    .line 449
    :cond_12
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->swipeScroll:Z
    invoke-static {p1, p2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$2002(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)Z

    .line 450
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->savePrefs()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$1700(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    .line 451
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "controls swipe="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$13;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->swipeScroll:Z
    invoke-static {p2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$2000(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "TOLINO_MANGA"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 452
    return-void
.end method
