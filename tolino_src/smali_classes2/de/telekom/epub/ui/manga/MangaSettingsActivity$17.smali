.class Lde/telekom/epub/ui/manga/MangaSettingsActivity$17;
.super Ljava/lang/Object;
.source "MangaSettingsActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/manga/AniListAuth$ViewerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaSettingsActivity;->verifyAniListAccount()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

.field final synthetic val$gen:I

.field final synthetic val$token:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 592
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    iput p2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17;->val$gen:I

    iput-object p3, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17;->val$token:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;)V
    .registers 4

    .line 595
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->handler:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1700(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$17$1;-><init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity$17;Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 616
    return-void
.end method
