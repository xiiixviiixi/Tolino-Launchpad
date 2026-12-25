.class public final Lde/telekom/epub/ui/manga/MangaBootstrap;
.super Ljava/lang/Object;
.source "MangaBootstrap.java"


# static fields
.field private static checkedAtStartup:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 5
    const/4 v0, 0x0

    sput-boolean v0, Lde/telekom/epub/ui/manga/MangaBootstrap;->checkedAtStartup:Z

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static ensureRootAtStartup()V
    .registers 1

    .line 11
    sget-boolean v0, Lde/telekom/epub/ui/manga/MangaBootstrap;->checkedAtStartup:Z

    if-eqz v0, :cond_5

    return-void

    .line 12
    :cond_5
    invoke-static {}, Lde/telekom/epub/ui/manga/MangaStore;->ensureRoot()Z

    move-result v0

    sput-boolean v0, Lde/telekom/epub/ui/manga/MangaBootstrap;->checkedAtStartup:Z

    .line 13
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListStore;->pruneDiscoverCache()V

    .line 14
    return-void
.end method
