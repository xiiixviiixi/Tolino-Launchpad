.class Lde/telekom/epub/ui/manga/MangaSettingsActivity$20;
.super Ljava/lang/Object;
.source "MangaSettingsActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/manga/MangaOnline$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaSettingsActivity;->setupOnlineListener()V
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

    .line 774
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$20;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onOnlineChanged(Z)V
    .registers 3

    .line 777
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$20;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->applyOnlineState(Z)V
    invoke-static {v0, p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$2400(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Z)V

    .line 778
    return-void
.end method
