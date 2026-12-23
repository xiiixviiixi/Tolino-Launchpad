.class Lde/telekom/epub/ui/manga/MangaActivity$6;
.super Landroid/content/BroadcastReceiver;
.source "MangaActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaActivity;->registerStatus()V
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

    .line 181
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity$6;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 184
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity$6;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaActivity;->updateStatusIcons()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaActivity;->access$700(Lde/telekom/epub/ui/manga/MangaActivity;)V

    .line 185
    return-void
.end method
