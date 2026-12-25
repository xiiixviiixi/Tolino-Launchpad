.class Lde/telekom/epub/ui/manga/MangaDetailActivity$27;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity;->orderVolumes()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lde/telekom/epub/ui/manga/MangaStore$Volume;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V
    .registers 2

    .line 1205
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$27;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lde/telekom/epub/ui/manga/MangaStore$Volume;Lde/telekom/epub/ui/manga/MangaStore$Volume;)I
    .registers 5

    .line 1208
    iget-object v0, p1, Lde/telekom/epub/ui/manga/MangaStore$Volume;->name:Ljava/lang/String;

    iget-object v1, p2, Lde/telekom/epub/ui/manga/MangaStore$Volume;->name:Ljava/lang/String;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaStore;->naturalCompare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1209
    if-nez v0, :cond_22

    iget-object v1, p1, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    if-eqz v1, :cond_22

    iget-object v1, p2, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    if-eqz v1, :cond_22

    .line 1210
    iget-object p1, p1, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p2, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lde/telekom/epub/ui/manga/MangaStore;->naturalCompare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1212
    :cond_22
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$27;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->sortDescending:Z
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$800(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Z

    move-result p1

    if-eqz p1, :cond_2b

    neg-int v0, v0

    :cond_2b
    return v0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 1205
    check-cast p1, Lde/telekom/epub/ui/manga/MangaStore$Volume;

    check-cast p2, Lde/telekom/epub/ui/manga/MangaStore$Volume;

    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/ui/manga/MangaDetailActivity$27;->compare(Lde/telekom/epub/ui/manga/MangaStore$Volume;Lde/telekom/epub/ui/manga/MangaStore$Volume;)I

    move-result p1

    return p1
.end method
