.class Lde/telekom/epub/ui/manga/MangaSettingsActivity$24;
.super Ljava/lang/Object;
.source "MangaSettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaSettingsActivity;->renderSources()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

.field final synthetic val$entry:Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1064
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$24;->val$entry:Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 1067
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$24;->val$entry:Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->onSourceClick(Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;)V
    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$3700(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;)V

    .line 1068
    return-void
.end method
