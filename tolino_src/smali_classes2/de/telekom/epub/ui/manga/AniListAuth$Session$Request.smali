.class final Lde/telekom/epub/ui/manga/AniListAuth$Session$Request;
.super Ljava/lang/Object;
.source "AniListAuth.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/manga/AniListAuth$Session;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Request"
.end annotation


# instance fields
.field final body:Ljava/lang/String;

.field final method:Ljava/lang/String;

.field final path:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 507
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 508
    iput-object p1, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session$Request;->method:Ljava/lang/String;

    .line 509
    iput-object p2, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session$Request;->path:Ljava/lang/String;

    .line 510
    iput-object p3, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session$Request;->body:Ljava/lang/String;

    .line 511
    return-void
.end method
