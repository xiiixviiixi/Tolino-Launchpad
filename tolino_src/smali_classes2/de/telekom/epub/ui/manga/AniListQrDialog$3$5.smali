.class Lde/telekom/epub/ui/manga/AniListQrDialog$3$5;
.super Ljava/lang/Object;
.source "AniListQrDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/AniListQrDialog$3;->onExpired()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/AniListQrDialog$3;)V
    .registers 2

    .line 176
    iput-object p1, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$5;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 179
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$5;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    # getter for: Lde/telekom/epub/ui/manga/AniListQrDialog;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$200(Lde/telekom/epub/ui/manga/AniListQrDialog;)Z

    move-result v0

    if-nez v0, :cond_52

    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$5;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget v0, v0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$5;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    # getter for: Lde/telekom/epub/ui/manga/AniListQrDialog;->sessionGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$300(Lde/telekom/epub/ui/manga/AniListQrDialog;)I

    move-result v1

    if-eq v0, v1, :cond_19

    goto :goto_52

    .line 180
    :cond_19
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$5;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/AniListQrDialog;->session:Lde/telekom/epub/ui/manga/AniListAuth$Session;
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$902(Lde/telekom/epub/ui/manga/AniListQrDialog;Lde/telekom/epub/ui/manga/AniListAuth$Session;)Lde/telekom/epub/ui/manga/AniListAuth$Session;

    .line 181
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$5;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    # getter for: Lde/telekom/epub/ui/manga/AniListQrDialog;->statusView:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$400(Lde/telekom/epub/ui/manga/AniListQrDialog;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_38

    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$5;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    # getter for: Lde/telekom/epub/ui/manga/AniListQrDialog;->statusView:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$400(Lde/telekom/epub/ui/manga/AniListQrDialog;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "Phone page expired"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 182
    :cond_38
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$5;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    const-string v1, ""

    # invokes: Lde/telekom/epub/ui/manga/AniListQrDialog;->showQr(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$500(Lde/telekom/epub/ui/manga/AniListQrDialog;Ljava/lang/String;)V

    .line 183
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$5;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    const-string v1, "Close this popup and tap CONNECT again."

    # invokes: Lde/telekom/epub/ui/manga/AniListQrDialog;->setHint(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$600(Lde/telekom/epub/ui/manga/AniListQrDialog;Ljava/lang/String;)V

    .line 184
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$5;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    # invokes: Lde/telekom/epub/ui/manga/AniListQrDialog;->refreshScreen()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$700(Lde/telekom/epub/ui/manga/AniListQrDialog;)V

    .line 185
    return-void

    .line 179
    :cond_52
    :goto_52
    return-void
.end method
