.class Lde/telekom/epub/ui/manga/MangaDetailActivity$5;
.super Landroid/content/BroadcastReceiver;
.source "MangaDetailActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity;->registerStatus()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V
    .registers 2

    .line 148
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$5;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 151
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$5;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->updateStatusIcons()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$200(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    .line 152
    return-void
.end method
