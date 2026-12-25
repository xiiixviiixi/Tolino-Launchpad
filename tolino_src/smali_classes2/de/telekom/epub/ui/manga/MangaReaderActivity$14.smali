.class Lde/telekom/epub/ui/manga/MangaReaderActivity$14;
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

    .line 456
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$14;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 3

    .line 459
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$14;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->controlsUpdating:Z
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$1900(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result p1

    if-eqz p1, :cond_9

    return-void

    .line 460
    :cond_9
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$14;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->continuous:Z
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$2100(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result p1

    if-ne p1, p2, :cond_12

    return-void

    .line 461
    :cond_12
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$14;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->setContinuousEnabled(Z)V
    invoke-static {p1, p2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$2200(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)V

    .line 462
    return-void
.end method
