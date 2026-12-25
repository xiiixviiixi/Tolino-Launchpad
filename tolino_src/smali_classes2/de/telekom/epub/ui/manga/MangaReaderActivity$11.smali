.class Lde/telekom/epub/ui/manga/MangaReaderActivity$11;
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

    .line 417
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$11;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 3

    .line 420
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$11;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationUpdating:Z
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$800(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result p1

    if-eqz p1, :cond_9

    return-void

    .line 421
    :cond_9
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$11;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->setDarkMode(Z)V
    invoke-static {p1, p2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$1300(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)V

    .line 422
    return-void
.end method
