.class Lde/telekom/epub/ui/manga/MangaActivity$2;
.super Ljava/lang/Object;
.source "MangaActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/manga/MangaSwipe$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 106
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity$2;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSwipe(I)V
    .registers 3

    .line 109
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$2;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaActivity;->turn(I)V
    invoke-static {v0, p1}, Lde/telekom/epub/ui/manga/MangaActivity;->access$200(Lde/telekom/epub/ui/manga/MangaActivity;I)V

    .line 110
    return-void
.end method
