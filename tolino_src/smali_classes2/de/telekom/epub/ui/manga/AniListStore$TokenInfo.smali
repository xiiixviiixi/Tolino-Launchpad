.class final Lde/telekom/epub/ui/manga/AniListStore$TokenInfo;
.super Ljava/lang/Object;
.source "AniListStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/manga/AniListStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "TokenInfo"
.end annotation


# instance fields
.field final token:Ljava/lang/String;

.field final viewer:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 87
    const-string v0, ""

    if-nez p1, :cond_8

    move-object p1, v0

    :cond_8
    iput-object p1, p0, Lde/telekom/epub/ui/manga/AniListStore$TokenInfo;->token:Ljava/lang/String;

    .line 88
    if-nez p2, :cond_d

    move-object p2, v0

    :cond_d
    iput-object p2, p0, Lde/telekom/epub/ui/manga/AniListStore$TokenInfo;->viewer:Ljava/lang/String;

    .line 89
    return-void
.end method
