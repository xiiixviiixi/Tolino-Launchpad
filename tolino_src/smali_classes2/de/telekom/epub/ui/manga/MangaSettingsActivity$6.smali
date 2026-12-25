.class Lde/telekom/epub/ui/manga/MangaSettingsActivity$6;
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

    .line 226
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$6;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 229
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$6;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    const/4 v0, 0x1

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->selectTab(I)V
    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$300(Lde/telekom/epub/ui/manga/MangaSettingsActivity;I)V

    .line 230
    return-void
.end method
