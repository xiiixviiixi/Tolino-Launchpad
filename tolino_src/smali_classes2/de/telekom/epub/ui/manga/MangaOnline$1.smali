.class Lde/telekom/epub/ui/manga/MangaOnline$1;
.super Landroid/content/BroadcastReceiver;
.source "MangaOnline.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaOnline;->registerReceiverLocked()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 116
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 119
    const/4 p1, 0x1

    # invokes: Lde/telekom/epub/ui/manga/MangaOnline;->refresh(Z)V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaOnline;->access$000(Z)V

    .line 120
    return-void
.end method
