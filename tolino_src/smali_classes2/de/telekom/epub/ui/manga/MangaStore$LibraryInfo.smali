.class final Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;
.super Ljava/lang/Object;
.source "MangaStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/manga/MangaStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "LibraryInfo"
.end annotation


# instance fields
.field final coverUrl:Ljava/lang/String;

.field final mangaId:Ljava/lang/String;

.field final sourceId:Ljava/lang/String;

.field final title:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 1035
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1036
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;->sourceId:Ljava/lang/String;

    .line 1037
    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;->mangaId:Ljava/lang/String;

    .line 1038
    iput-object p3, p0, Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;->title:Ljava/lang/String;

    .line 1039
    iput-object p4, p0, Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;->coverUrl:Ljava/lang/String;

    .line 1040
    return-void
.end method
