.class Lde/telekom/epub/ui/manga/AniListQrDialog$3$1;
.super Ljava/lang/Object;
.source "AniListQrDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/AniListQrDialog$3;->onStarted(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/AniListQrDialog$3;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 116
    iput-object p1, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$1;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$1;->val$url:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 119
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$1;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    # getter for: Lde/telekom/epub/ui/manga/AniListQrDialog;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$200(Lde/telekom/epub/ui/manga/AniListQrDialog;)Z

    move-result v0

    if-nez v0, :cond_4a

    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$1;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget v0, v0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$1;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    # getter for: Lde/telekom/epub/ui/manga/AniListQrDialog;->sessionGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$300(Lde/telekom/epub/ui/manga/AniListQrDialog;)I

    move-result v1

    if-eq v0, v1, :cond_19

    goto :goto_4a

    .line 120
    :cond_19
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$1;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    # getter for: Lde/telekom/epub/ui/manga/AniListQrDialog;->statusView:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$400(Lde/telekom/epub/ui/manga/AniListQrDialog;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_30

    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$1;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    # getter for: Lde/telekom/epub/ui/manga/AniListQrDialog;->statusView:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$400(Lde/telekom/epub/ui/manga/AniListQrDialog;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "Waiting for your phone..."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 121
    :cond_30
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$1;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$1;->val$url:Ljava/lang/String;

    # invokes: Lde/telekom/epub/ui/manga/AniListQrDialog;->showQr(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$500(Lde/telekom/epub/ui/manga/AniListQrDialog;Ljava/lang/String;)V

    .line 122
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$1;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    const-string v1, "Scan the QR code, or open the address on a phone or PC on the same Wi-Fi. It works for 5 minutes."

    # invokes: Lde/telekom/epub/ui/manga/AniListQrDialog;->setHint(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$600(Lde/telekom/epub/ui/manga/AniListQrDialog;Ljava/lang/String;)V

    .line 123
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$1;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    # invokes: Lde/telekom/epub/ui/manga/AniListQrDialog;->refreshScreen()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$700(Lde/telekom/epub/ui/manga/AniListQrDialog;)V

    .line 124
    return-void

    .line 119
    :cond_4a
    :goto_4a
    return-void
.end method
