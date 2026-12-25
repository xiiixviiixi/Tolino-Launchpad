.class Lde/telekom/epub/ui/manga/MangaActivity$10;
.super Ljava/lang/Object;
.source "MangaActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/manga/MangaOnline$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaActivity;->onResume()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaActivity;)V
    .registers 2

    .line 238
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity$10;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onOnlineChanged(Z)V
    .registers 3

    .line 241
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$10;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaActivity;->applyOnlineState(Z)V
    invoke-static {v0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->access$900(Lde/telekom/epub/ui/manga/MangaActivity;Z)V

    .line 242
    return-void
.end method
