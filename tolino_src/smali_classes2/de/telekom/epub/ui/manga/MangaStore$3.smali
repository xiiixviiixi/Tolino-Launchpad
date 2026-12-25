.class Lde/telekom/epub/ui/manga/MangaStore$3;
.super Ljava/lang/Object;
.source "MangaStore.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaStore;->scan(Landroid/content/Context;)Ljava/util/ArrayList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lde/telekom/epub/ui/manga/MangaStore$Series;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 388
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lde/telekom/epub/ui/manga/MangaStore$Series;Lde/telekom/epub/ui/manga/MangaStore$Series;)I
    .registers 3

    .line 391
    iget-object p1, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->title:Ljava/lang/String;

    iget-object p2, p2, Lde/telekom/epub/ui/manga/MangaStore$Series;->title:Ljava/lang/String;

    invoke-static {p1, p2}, Lde/telekom/epub/ui/manga/MangaStore;->naturalCompare(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 388
    check-cast p1, Lde/telekom/epub/ui/manga/MangaStore$Series;

    check-cast p2, Lde/telekom/epub/ui/manga/MangaStore$Series;

    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/ui/manga/MangaStore$3;->compare(Lde/telekom/epub/ui/manga/MangaStore$Series;Lde/telekom/epub/ui/manga/MangaStore$Series;)I

    move-result p1

    return p1
.end method
