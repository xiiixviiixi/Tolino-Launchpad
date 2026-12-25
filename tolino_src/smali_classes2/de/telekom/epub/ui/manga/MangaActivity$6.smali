.class Lde/telekom/epub/ui/manga/MangaActivity$6;
.super Ljava/lang/Object;
.source "MangaActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaActivity;)V
    .registers 2

    .line 174
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity$6;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 177
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity$6;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->show(Landroid/app/Activity;Z)V

    .line 178
    return-void
.end method
