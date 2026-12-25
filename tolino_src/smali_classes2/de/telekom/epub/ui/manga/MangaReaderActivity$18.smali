.class Lde/telekom/epub/ui/manga/MangaReaderActivity$18;
.super Ljava/lang/Object;
.source "MangaReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaReaderActivity;->setIlluminationVisible(Z)V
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

    .line 562
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 565
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationVisible:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$600(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$18;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateHeaderDivider()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$2800(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    .line 566
    :cond_d
    return-void
.end method
