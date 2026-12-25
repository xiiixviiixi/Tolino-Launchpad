.class Lde/telekom/epub/ui/manga/AniListQrDialog$3$4;
.super Ljava/lang/Object;
.source "AniListQrDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/AniListQrDialog$3;->onConnected(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

.field final synthetic val$viewerName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/AniListQrDialog$3;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 158
    iput-object p1, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$4;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$4;->val$viewerName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 161
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$4;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    # getter for: Lde/telekom/epub/ui/manga/AniListQrDialog;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$200(Lde/telekom/epub/ui/manga/AniListQrDialog;)Z

    move-result v0

    if-nez v0, :cond_6c

    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$4;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget v0, v0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$4;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    # getter for: Lde/telekom/epub/ui/manga/AniListQrDialog;->sessionGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$300(Lde/telekom/epub/ui/manga/AniListQrDialog;)I

    move-result v1

    if-eq v0, v1, :cond_19

    goto :goto_6c

    .line 162
    :cond_19
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$4;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/AniListQrDialog;->session:Lde/telekom/epub/ui/manga/AniListAuth$Session;
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$902(Lde/telekom/epub/ui/manga/AniListQrDialog;Lde/telekom/epub/ui/manga/AniListAuth$Session;)Lde/telekom/epub/ui/manga/AniListAuth$Session;

    .line 163
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$4;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    # getter for: Lde/telekom/epub/ui/manga/AniListQrDialog;->statusView:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$400(Lde/telekom/epub/ui/manga/AniListQrDialog;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_4b

    .line 164
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$4;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    # getter for: Lde/telekom/epub/ui/manga/AniListQrDialog;->statusView:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$400(Lde/telekom/epub/ui/manga/AniListQrDialog;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Connected as "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$4;->val$viewerName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 166
    :cond_4b
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$4;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    const-string v1, ""

    # invokes: Lde/telekom/epub/ui/manga/AniListQrDialog;->showQr(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$500(Lde/telekom/epub/ui/manga/AniListQrDialog;Ljava/lang/String;)V

    .line 167
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$4;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    const-string v1, "You can close this popup."

    # invokes: Lde/telekom/epub/ui/manga/AniListQrDialog;->setHint(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$600(Lde/telekom/epub/ui/manga/AniListQrDialog;Ljava/lang/String;)V

    .line 168
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$4;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    # invokes: Lde/telekom/epub/ui/manga/AniListQrDialog;->notifyChanged()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$1000(Lde/telekom/epub/ui/manga/AniListQrDialog;)V

    .line 169
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$4;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    # invokes: Lde/telekom/epub/ui/manga/AniListQrDialog;->refreshScreen()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$700(Lde/telekom/epub/ui/manga/AniListQrDialog;)V

    .line 170
    return-void

    .line 161
    :cond_6c
    :goto_6c
    return-void
.end method
