.class final Lde/telekom/epub/ui/manga/AniListClient$AniListException;
.super Ljava/lang/Exception;
.source "AniListClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/manga/AniListClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "AniListException"
.end annotation


# instance fields
.field final kind:I


# direct methods
.method constructor <init>(ILjava/lang/String;)V
    .registers 3

    .line 43
    invoke-direct {p0, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 44
    iput p1, p0, Lde/telekom/epub/ui/manga/AniListClient$AniListException;->kind:I

    .line 45
    return-void
.end method
