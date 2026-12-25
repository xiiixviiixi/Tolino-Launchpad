.class Lde/telekom/epub/ui/manga/MangaReaderActivity$23$1;
.super Ljava/lang/Object;
.source "MangaReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaReaderActivity$23;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$23;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaReaderActivity$23;)V
    .registers 2

    .line 1146
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$23;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1149
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$23;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->prefetching:I
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$4800(Lde/telekom/epub/ui/manga/MangaReaderActivity;)I

    move-result v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$23;

    iget v1, v1, Lde/telekom/epub/ui/manga/MangaReaderActivity$23;->val$page0:I

    if-ne v0, v1, :cond_16

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23$1;->this$1:Lde/telekom/epub/ui/manga/MangaReaderActivity$23;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaReaderActivity$23;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    const/4 v1, -0x1

    # setter for: Lde/telekom/epub/ui/manga/MangaReaderActivity;->prefetching:I
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$4802(Lde/telekom/epub/ui/manga/MangaReaderActivity;I)I

    .line 1150
    :cond_16
    return-void
.end method
