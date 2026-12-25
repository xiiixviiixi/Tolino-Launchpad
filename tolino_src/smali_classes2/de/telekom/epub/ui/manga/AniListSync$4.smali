.class Lde/telekom/epub/ui/manga/AniListSync$4;
.super Ljava/lang/Object;
.source "AniListSync.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/AniListSync;->flushQueueAsync(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$app:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 434
    iput-object p1, p0, Lde/telekom/epub/ui/manga/AniListSync$4;->val$app:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 437
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListSync$4;->val$app:Landroid/content/Context;

    # invokes: Lde/telekom/epub/ui/manga/AniListSync;->flushQueueBlocking(Landroid/content/Context;)V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListSync;->access$200(Landroid/content/Context;)V

    .line 438
    return-void
.end method
