.class Lde/telekom/epub/ui/manga/RakuDetailActivity$2;
.super Ljava/lang/Object;
.source "RakuDetailActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/manga/MangaSwipe$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuDetailActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 125
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$2;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSwipe(I)V
    .registers 3

    .line 128
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$2;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->turn(I)V
    invoke-static {v0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$000(Lde/telekom/epub/ui/manga/RakuDetailActivity;I)V

    .line 129
    return-void
.end method
