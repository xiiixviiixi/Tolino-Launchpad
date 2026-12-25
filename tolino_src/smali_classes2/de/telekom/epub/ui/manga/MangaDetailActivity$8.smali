.class Lde/telekom/epub/ui/manga/MangaDetailActivity$8;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 247
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$8;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 250
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$8;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->showHeaderMenu(Landroid/view/View;)V
    invoke-static {v0, p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$500(Lde/telekom/epub/ui/manga/MangaDetailActivity;Landroid/view/View;)V

    .line 251
    return-void
.end method
