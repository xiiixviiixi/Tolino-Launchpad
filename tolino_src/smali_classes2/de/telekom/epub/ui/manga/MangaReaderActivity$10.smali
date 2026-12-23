.class Lde/telekom/epub/ui/manga/MangaReaderActivity$10;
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

    .line 381
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$10;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 3

    .line 384
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$10;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationUpdating:Z
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$700(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result p1

    if-eqz p1, :cond_9

    return-void

    .line 385
    :cond_9
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$10;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->setDarkMode(Z)V
    invoke-static {p1, p2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$1200(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)V

    .line 386
    return-void
.end method
