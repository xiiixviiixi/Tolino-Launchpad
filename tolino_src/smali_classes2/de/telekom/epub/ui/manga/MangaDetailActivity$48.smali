.class Lde/telekom/epub/ui/manga/MangaDetailActivity$48;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity;->confirmRemoveFromLibrary()V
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

    .line 1755
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$48;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 1758
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$48;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->removeFromLibrary()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$6300(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    .line 1759
    return-void
.end method
