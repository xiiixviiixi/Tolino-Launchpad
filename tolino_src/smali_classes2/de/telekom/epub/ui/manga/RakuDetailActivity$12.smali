.class Lde/telekom/epub/ui/manga/RakuDetailActivity$12;
.super Ljava/lang/Object;
.source "RakuDetailActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/manga/MangaOnline$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuDetailActivity;->onResume()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V
    .registers 2

    .line 270
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$12;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onOnlineChanged(Z)V
    .registers 3

    .line 273
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$12;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->applyOnlineState(Z)V
    invoke-static {v0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1700(Lde/telekom/epub/ui/manga/RakuDetailActivity;Z)V

    .line 274
    return-void
.end method
