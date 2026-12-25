.class Lde/telekom/epub/ui/manga/MangaDetailActivity$11;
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

    .line 271
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$11;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 274
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$11;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    const/4 v0, -0x1

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->turn(I)V
    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$000(Lde/telekom/epub/ui/manga/MangaDetailActivity;I)V

    .line 275
    return-void
.end method
