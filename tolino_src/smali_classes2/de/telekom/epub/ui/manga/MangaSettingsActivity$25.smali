.class Lde/telekom/epub/ui/manga/MangaSettingsActivity$25;
.super Ljava/lang/Object;
.source "MangaSettingsActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaSettingsActivity;->onSourceClick(Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

.field final synthetic val$id:Ljava/lang/String;

.field final synthetic val$name:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1111
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$25;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$25;->val$id:Ljava/lang/String;

    iput-object p3, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$25;->val$name:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 1114
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 1115
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$25;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    iget-object p2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$25;->val$id:Ljava/lang/String;

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$25;->val$name:Ljava/lang/String;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->doUninstall(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {p1, p2, v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$3800(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 1116
    return-void
.end method
