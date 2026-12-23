.class Lde/telekom/epub/ui/manga/MangaActivity$7;
.super Ljava/lang/Object;
.source "MangaActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaActivity;->scan()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaActivity;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$gen:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaActivity;Landroid/content/Context;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 259
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity$7;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaActivity$7;->val$ctx:Landroid/content/Context;

    iput p3, p0, Lde/telekom/epub/ui/manga/MangaActivity$7;->val$gen:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 262
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$7;->val$ctx:Landroid/content/Context;

    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaStore;->scan(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v0

    .line 263
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity$7;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->handler:Landroid/os/Handler;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaActivity;->access$1100(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/manga/MangaActivity$7$1;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/manga/MangaActivity$7$1;-><init>(Lde/telekom/epub/ui/manga/MangaActivity$7;Ljava/util/ArrayList;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 271
    return-void
.end method
