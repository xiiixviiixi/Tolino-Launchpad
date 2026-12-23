.class Lde/telekom/epub/ui/manga/MangaReaderActivity$7;
.super Ljava/lang/Object;
.source "MangaReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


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

    .line 344
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$7;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 347
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$7;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->illuminationVisible:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$500(Lde/telekom/epub/ui/manga/MangaReaderActivity;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->setIlluminationVisible(Z)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$600(Lde/telekom/epub/ui/manga/MangaReaderActivity;Z)V

    .line 348
    return-void
.end method
