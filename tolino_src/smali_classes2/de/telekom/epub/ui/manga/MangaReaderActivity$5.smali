.class Lde/telekom/epub/ui/manga/MangaReaderActivity$5;
.super Landroid/content/BroadcastReceiver;
.source "MangaReaderActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaReaderActivity;->registerStatus()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V
    .registers 2

    .line 267
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$5;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 270
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$5;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->updateStatusIcons()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$300(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V

    .line 271
    return-void
.end method
