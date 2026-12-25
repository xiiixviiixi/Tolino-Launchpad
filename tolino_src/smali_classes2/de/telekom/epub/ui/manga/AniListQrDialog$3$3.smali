.class Lde/telekom/epub/ui/manga/AniListQrDialog$3$3;
.super Ljava/lang/Object;
.source "AniListQrDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/AniListQrDialog$3;->onRejected(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

.field final synthetic val$message:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/AniListQrDialog$3;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 143
    iput-object p1, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$3;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$3;->val$message:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 146
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$3;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    # getter for: Lde/telekom/epub/ui/manga/AniListQrDialog;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$200(Lde/telekom/epub/ui/manga/AniListQrDialog;)Z

    move-result v0

    if-nez v0, :cond_75

    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$3;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget v0, v0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$3;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    # getter for: Lde/telekom/epub/ui/manga/AniListQrDialog;->sessionGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$300(Lde/telekom/epub/ui/manga/AniListQrDialog;)I

    move-result v1

    if-eq v0, v1, :cond_19

    goto :goto_75

    .line 147
    :cond_19
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$3;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    # getter for: Lde/telekom/epub/ui/manga/AniListQrDialog;->statusView:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$400(Lde/telekom/epub/ui/manga/AniListQrDialog;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_30

    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$3;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    # getter for: Lde/telekom/epub/ui/manga/AniListQrDialog;->statusView:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$400(Lde/telekom/epub/ui/manga/AniListQrDialog;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "Try again on your phone"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 148
    :cond_30
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$3;->val$message:Ljava/lang/String;

    if-eqz v0, :cond_51

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_3b

    goto :goto_51

    .line 149
    :cond_3b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$3;->val$message:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_53

    :cond_51
    :goto_51
    const-string v0, ""

    .line 150
    :goto_53
    iget-object v1, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$3;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "Check the token and try again on the phone page."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lde/telekom/epub/ui/manga/AniListQrDialog;->setHint(Ljava/lang/String;)V
    invoke-static {v1, v0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$600(Lde/telekom/epub/ui/manga/AniListQrDialog;Ljava/lang/String;)V

    .line 151
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$3;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    # invokes: Lde/telekom/epub/ui/manga/AniListQrDialog;->refreshScreen()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$700(Lde/telekom/epub/ui/manga/AniListQrDialog;)V

    .line 152
    return-void

    .line 146
    :cond_75
    :goto_75
    return-void
.end method
