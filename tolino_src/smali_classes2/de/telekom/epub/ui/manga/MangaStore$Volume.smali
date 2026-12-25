.class final Lde/telekom/epub/ui/manga/MangaStore$Volume;
.super Ljava/lang/Object;
.source "MangaStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/manga/MangaStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Volume"
.end annotation


# instance fields
.field final file:Ljava/io/File;

.field final format:Ljava/lang/String;

.field final name:Ljava/lang/String;

.field page:I

.field totalPages:I


# direct methods
.method constructor <init>(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    .line 68
    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->name:Ljava/lang/String;

    .line 69
    iput-object p3, p0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->format:Ljava/lang/String;

    .line 70
    return-void
.end method
