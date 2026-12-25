.class Lde/telekom/epub/ui/manga/RakuActivity$21$1;
.super Ljava/lang/Object;
.source "RakuActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/manga/AniListDiscover$SuggestCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuActivity$21;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/RakuActivity$21;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuActivity$21;)V
    .registers 2

    .line 852
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity$21$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$21;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Ljava/util/ArrayList;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 855
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$21$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$21;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->handler:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$900(Lde/telekom/epub/ui/manga/RakuActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/manga/RakuActivity$21$1$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/manga/RakuActivity$21$1$1;-><init>(Lde/telekom/epub/ui/manga/RakuActivity$21$1;Ljava/util/ArrayList;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 866
    return-void
.end method
