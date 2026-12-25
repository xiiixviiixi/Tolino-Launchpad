.class Lde/telekom/epub/ui/manga/AniListQrDialog$3$6;
.super Ljava/lang/Object;
.source "AniListQrDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/AniListQrDialog$3;->onError(Ljava/lang/String;)V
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

    .line 191
    iput-object p1, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$6;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$6;->val$message:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 194
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$6;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    # getter for: Lde/telekom/epub/ui/manga/AniListQrDialog;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$200(Lde/telekom/epub/ui/manga/AniListQrDialog;)Z

    move-result v0

    if-nez v0, :cond_2b

    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$6;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget v0, v0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$6;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    # getter for: Lde/telekom/epub/ui/manga/AniListQrDialog;->sessionGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$300(Lde/telekom/epub/ui/manga/AniListQrDialog;)I

    move-result v1

    if-eq v0, v1, :cond_19

    goto :goto_2b

    .line 195
    :cond_19
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$6;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/AniListQrDialog;->session:Lde/telekom/epub/ui/manga/AniListAuth$Session;
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$902(Lde/telekom/epub/ui/manga/AniListQrDialog;Lde/telekom/epub/ui/manga/AniListAuth$Session;)Lde/telekom/epub/ui/manga/AniListAuth$Session;

    .line 196
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$6;->this$1:Lde/telekom/epub/ui/manga/AniListQrDialog$3;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3$6;->val$message:Ljava/lang/String;

    # invokes: Lde/telekom/epub/ui/manga/AniListQrDialog;->showMessage(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$1100(Lde/telekom/epub/ui/manga/AniListQrDialog;Ljava/lang/String;)V

    .line 197
    return-void

    .line 194
    :cond_2b
    :goto_2b
    return-void
.end method
