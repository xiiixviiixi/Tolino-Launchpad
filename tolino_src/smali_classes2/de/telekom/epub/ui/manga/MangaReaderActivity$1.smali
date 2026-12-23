.class Lde/telekom/epub/ui/manga/MangaReaderActivity$1;
.super Ljava/lang/Object;
.source "MangaReaderActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaReaderActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V
    .registers 2

    .line 169
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$1;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 172
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$1;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->finish()V

    .line 173
    return-void
.end method
