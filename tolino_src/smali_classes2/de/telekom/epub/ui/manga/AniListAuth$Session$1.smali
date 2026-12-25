.class Lde/telekom/epub/ui/manga/AniListAuth$Session$1;
.super Ljava/lang/Object;
.source "AniListAuth.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/AniListAuth$Session;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/AniListAuth$Session;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/AniListAuth$Session;)V
    .registers 2

    .line 251
    iput-object p1, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session$1;->this$0:Lde/telekom/epub/ui/manga/AniListAuth$Session;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 254
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session$1;->this$0:Lde/telekom/epub/ui/manga/AniListAuth$Session;

    # invokes: Lde/telekom/epub/ui/manga/AniListAuth$Session;->serve()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->access$100(Lde/telekom/epub/ui/manga/AniListAuth$Session;)V

    .line 255
    return-void
.end method
