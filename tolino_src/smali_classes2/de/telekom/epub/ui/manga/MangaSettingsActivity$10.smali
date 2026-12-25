.class Lde/telekom/epub/ui/manga/MangaSettingsActivity$10;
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

    .line 264
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$10;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 267
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$10;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # operator++ for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountCheckGen:I
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$708(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)I

    .line 268
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$10;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    const/4 v0, 0x0

    # setter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountChecking:Z
    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$802(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Z)Z

    .line 269
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$10;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    const-string v0, ""

    # setter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountNotice:Ljava/lang/String;
    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$902(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 270
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$10;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->renderAniListBanner()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1000(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    .line 271
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$10;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    new-instance v0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$10$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$10$1;-><init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity$10;)V

    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->show(Landroid/app/Activity;Ljava/lang/Runnable;)V

    .line 282
    return-void
.end method
