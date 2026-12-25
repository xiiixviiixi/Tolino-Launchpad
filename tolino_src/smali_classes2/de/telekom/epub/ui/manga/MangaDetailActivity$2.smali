.class Lde/telekom/epub/ui/manga/MangaDetailActivity$2;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/manga/MangaSwipe$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V
    .registers 2

    .line 151
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$2;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSwipe(I)V
    .registers 3

    .line 154
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$2;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->turn(I)V
    invoke-static {v0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$000(Lde/telekom/epub/ui/manga/MangaDetailActivity;I)V

    .line 155
    return-void
.end method
