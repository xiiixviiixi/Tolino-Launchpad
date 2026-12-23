.class Lde/telekom/epub/ui/chess/ChessDialogs$2;
.super Ljava/lang/Object;
.source "ChessDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/chess/ChessDialogs;->showConfirm(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$d:Landroid/app/Dialog;

.field final synthetic val$onConfirm:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/app/Dialog;Ljava/lang/Runnable;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 120
    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessDialogs$2;->val$d:Landroid/app/Dialog;

    iput-object p2, p0, Lde/telekom/epub/ui/chess/ChessDialogs$2;->val$onConfirm:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 123
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessDialogs$2;->val$d:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 124
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessDialogs$2;->val$onConfirm:Ljava/lang/Runnable;

    if-eqz v0, :cond_c

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 125
    :cond_c
    return-void
.end method
