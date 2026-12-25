.class Lde/telekom/epub/ui/manga/MangaReaderActivity$3;
.super Ljava/lang/Object;
.source "MangaReaderActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/manga/MangaReaderView$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaReaderActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 214
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$3;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onVisiblePagesChanged(II)V
    .registers 4

    .line 217
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$3;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->onContinuousVisible(II)V
    invoke-static {v0, p1, p2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$100(Lde/telekom/epub/ui/manga/MangaReaderActivity;II)V

    .line 218
    return-void
.end method
