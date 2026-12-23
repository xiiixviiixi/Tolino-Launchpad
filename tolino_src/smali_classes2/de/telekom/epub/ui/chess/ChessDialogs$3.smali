.class Lde/telekom/epub/ui/chess/ChessDialogs$3;
.super Ljava/lang/Object;
.source "ChessDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/chess/ChessDialogs;->showPromotion(Landroid/content/Context;Lde/telekom/epub/ui/chess/ChessDialogs$PromotionListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$d:Landroid/app/Dialog;

.field final synthetic val$listener:Lde/telekom/epub/ui/chess/ChessDialogs$PromotionListener;

.field final synthetic val$type:I


# direct methods
.method constructor <init>(Landroid/app/Dialog;Lde/telekom/epub/ui/chess/ChessDialogs$PromotionListener;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 154
    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessDialogs$3;->val$d:Landroid/app/Dialog;

    iput-object p2, p0, Lde/telekom/epub/ui/chess/ChessDialogs$3;->val$listener:Lde/telekom/epub/ui/chess/ChessDialogs$PromotionListener;

    iput p3, p0, Lde/telekom/epub/ui/chess/ChessDialogs$3;->val$type:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 157
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessDialogs$3;->val$d:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 158
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessDialogs$3;->val$listener:Lde/telekom/epub/ui/chess/ChessDialogs$PromotionListener;

    if-eqz v0, :cond_e

    iget v1, p0, Lde/telekom/epub/ui/chess/ChessDialogs$3;->val$type:I

    invoke-interface {v0, v1}, Lde/telekom/epub/ui/chess/ChessDialogs$PromotionListener;->onPromote(I)V

    .line 159
    :cond_e
    return-void
.end method
