.class Lde/telekom/epub/ui/manga/MangaDetailActivity$10;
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

    .line 263
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$10;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 266
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$10;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->confirmDeleteSelected()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$700(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    .line 267
    return-void
.end method
