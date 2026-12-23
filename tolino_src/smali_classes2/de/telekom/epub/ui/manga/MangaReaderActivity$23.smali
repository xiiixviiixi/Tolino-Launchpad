.class Lde/telekom/epub/ui/manga/MangaReaderActivity$23;
.super Ljava/lang/Object;
.source "MangaReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaReaderActivity;->onDestroy()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

.field final synthetic val$a:Lde/telekom/epub/ui/manga/MangaPages$Archive;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;Lde/telekom/epub/ui/manga/MangaPages$Archive;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1178
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23;->val$a:Lde/telekom/epub/ui/manga/MangaPages$Archive;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 1181
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23;->val$a:Lde/telekom/epub/ui/manga/MangaPages$Archive;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->close()V

    .line 1182
    return-void
.end method
