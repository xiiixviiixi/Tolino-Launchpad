.class Lde/telekom/epub/ui/manga/MangaDetailActivity$58;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity;->showVolumeMenu(Lde/telekom/epub/ui/manga/MangaStore$Volume;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

.field final synthetic val$vol:Lde/telekom/epub/ui/manga/MangaStore$Volume;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Lde/telekom/epub/ui/manga/MangaStore$Volume;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1958
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$58;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$58;->val$vol:Lde/telekom/epub/ui/manga/MangaStore$Volume;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 1961
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$58;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$58;->val$vol:Lde/telekom/epub/ui/manga/MangaStore$Volume;

    const/4 v1, 0x0

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->markVolume(Lde/telekom/epub/ui/manga/MangaStore$Volume;Z)V
    invoke-static {p1, v0, v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$6800(Lde/telekom/epub/ui/manga/MangaDetailActivity;Lde/telekom/epub/ui/manga/MangaStore$Volume;Z)V

    .line 1962
    return-void
.end method
