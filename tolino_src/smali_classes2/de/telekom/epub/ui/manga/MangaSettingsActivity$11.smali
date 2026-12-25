.class Lde/telekom/epub/ui/manga/MangaSettingsActivity$11;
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

    .line 286
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$11;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 289
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$11;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    const-string v0, ""

    # setter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->accountNotice:Ljava/lang/String;
    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$902(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 290
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$11;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->verifyAniListAccount()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1300(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    .line 291
    return-void
.end method
