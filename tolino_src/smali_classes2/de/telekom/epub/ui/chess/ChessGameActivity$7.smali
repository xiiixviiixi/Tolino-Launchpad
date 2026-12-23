.class Lde/telekom/epub/ui/chess/ChessGameActivity$7;
.super Ljava/lang/Object;
.source "ChessGameActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/chess/ChessDialogs$PromotionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/chess/ChessGameActivity;->handleTap(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

.field final synthetic val$matches:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/chess/ChessGameActivity;Ljava/util/ArrayList;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 295
    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$7;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$7;->val$matches:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPromote(I)V
    .registers 5

    .line 298
    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$7;->val$matches:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1e

    .line 299
    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$7;->val$matches:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/chess/ChessEngine$Move;

    .line 300
    iget v2, v1, Lde/telekom/epub/ui/chess/ChessEngine$Move;->promo:I

    if-ne v2, p1, :cond_1b

    .line 301
    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessGameActivity$7;->this$0:Lde/telekom/epub/ui/chess/ChessGameActivity;

    # invokes: Lde/telekom/epub/ui/chess/ChessGameActivity;->applyMove(Lde/telekom/epub/ui/chess/ChessEngine$Move;)V
    invoke-static {p1, v1}, Lde/telekom/epub/ui/chess/ChessGameActivity;->access$500(Lde/telekom/epub/ui/chess/ChessGameActivity;Lde/telekom/epub/ui/chess/ChessEngine$Move;)V

    .line 302
    return-void

    .line 298
    :cond_1b
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 305
    :cond_1e
    return-void
.end method
