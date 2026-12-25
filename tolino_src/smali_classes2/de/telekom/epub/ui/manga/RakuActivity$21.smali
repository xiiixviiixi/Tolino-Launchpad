.class Lde/telekom/epub/ui/manga/RakuActivity$21;
.super Ljava/lang/Object;
.source "RakuActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuActivity;->onSearchTextChanged(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/RakuActivity;

.field final synthetic val$gen:I

.field final synthetic val$q:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuActivity;ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 847
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity$21;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    iput p2, p0, Lde/telekom/epub/ui/manga/RakuActivity$21;->val$gen:I

    iput-object p3, p0, Lde/telekom/epub/ui/manga/RakuActivity$21;->val$q:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 850
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$21;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/RakuActivity;->pendingSuggest:Ljava/lang/Runnable;
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuActivity;->access$2602(Lde/telekom/epub/ui/manga/RakuActivity;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    .line 851
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$21;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$000(Lde/telekom/epub/ui/manga/RakuActivity;)Z

    move-result v0

    if-nez v0, :cond_2c

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$21;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2c

    iget v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$21;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity$21;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->suggestionsGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuActivity;->access$2700(Lde/telekom/epub/ui/manga/RakuActivity;)I

    move-result v1

    if-eq v0, v1, :cond_21

    goto :goto_2c

    .line 852
    :cond_21
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$21;->val$q:Ljava/lang/String;

    new-instance v1, Lde/telekom/epub/ui/manga/RakuActivity$21$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/RakuActivity$21$1;-><init>(Lde/telekom/epub/ui/manga/RakuActivity$21;)V

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/AniListDiscover;->suggestAsync(Ljava/lang/String;Lde/telekom/epub/ui/manga/AniListDiscover$SuggestCallback;)V

    .line 868
    return-void

    .line 851
    :cond_2c
    :goto_2c
    return-void
.end method
