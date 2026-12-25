.class Lde/telekom/epub/ui/manga/MangaSettingsActivity$1;
.super Ljava/lang/Object;
.source "MangaSettingsActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/manga/MangaSwipe$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaSettingsActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V
    .registers 2

    .line 181
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$1;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSwipe(I)V
    .registers 4

    .line 184
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$1;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->tabIndex:I
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$000(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_a

    return-void

    .line 185
    :cond_a
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$1;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->turn(I)V
    invoke-static {v0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$100(Lde/telekom/epub/ui/manga/MangaSettingsActivity;I)V

    .line 186
    return-void
.end method
