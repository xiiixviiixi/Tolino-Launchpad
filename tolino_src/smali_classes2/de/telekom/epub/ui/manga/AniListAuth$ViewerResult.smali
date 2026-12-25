.class final Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;
.super Ljava/lang/Object;
.source "AniListAuth.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/manga/AniListAuth;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ViewerResult"
.end annotation


# instance fields
.field final invalidToken:Z

.field final message:Ljava/lang/String;

.field final name:Ljava/lang/String;

.field final ok:Z


# direct methods
.method constructor <init>(ZLjava/lang/String;Ljava/lang/String;Z)V
    .registers 5

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    iput-boolean p1, p0, Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;->ok:Z

    .line 63
    const-string p1, ""

    if-nez p2, :cond_a

    move-object p2, p1

    :cond_a
    iput-object p2, p0, Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;->name:Ljava/lang/String;

    .line 64
    if-nez p3, :cond_f

    move-object p3, p1

    :cond_f
    iput-object p3, p0, Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;->message:Ljava/lang/String;

    .line 65
    iput-boolean p4, p0, Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;->invalidToken:Z

    .line 66
    return-void
.end method
