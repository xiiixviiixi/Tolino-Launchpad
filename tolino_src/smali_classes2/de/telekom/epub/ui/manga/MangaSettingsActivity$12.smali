.class Lde/telekom/epub/ui/manga/MangaSettingsActivity$12;
.super Ljava/lang/Object;
.source "MangaSettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 295
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$12;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 298
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$12;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # operator++ for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountCheckGen:I
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$708(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)I

    .line 299
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$12;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    const/4 v0, 0x0

    # setter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountChecking:Z
    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$802(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Z)Z

    .line 300
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListStore;->clearToken()Z

    .line 301
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$12;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    const-string v0, ""

    # setter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountNotice:Ljava/lang/String;
    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$902(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 302
    const-string p1, "TOLINO_ANILIST"

    const-string v0, "AniList disconnected"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 303
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$12;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->renderAniListBanner()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1000(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    .line 304
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$12;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->refreshRoot()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1200(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    .line 305
    return-void
.end method
