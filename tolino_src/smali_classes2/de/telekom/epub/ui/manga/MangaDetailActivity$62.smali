.class Lde/telekom/epub/ui/manga/MangaDetailActivity$62;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity;->confirmDeleteVolume(Lde/telekom/epub/ui/manga/MangaStore$Volume;)V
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

    .line 2016
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$62;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$62;->val$vol:Lde/telekom/epub/ui/manga/MangaStore$Volume;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 2019
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$62;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iget-object p2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$62;->val$vol:Lde/telekom/epub/ui/manga/MangaStore$Volume;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->deleteVolume(Lde/telekom/epub/ui/manga/MangaStore$Volume;)V
    invoke-static {p1, p2}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$7100(Lde/telekom/epub/ui/manga/MangaDetailActivity;Lde/telekom/epub/ui/manga/MangaStore$Volume;)V

    .line 2020
    return-void
.end method
