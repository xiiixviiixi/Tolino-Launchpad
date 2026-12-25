.class Lde/telekom/epub/ui/manga/AniListQrDialog$3;
.super Ljava/lang/Object;
.source "AniListQrDialog.java"

# interfaces
.implements Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/AniListQrDialog;->startLogin()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

.field final synthetic val$gen:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/AniListQrDialog;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 113
    iput-object p1, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    iput p2, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->val$gen:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChecking()V
    .registers 3

    .line 130
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    # getter for: Lde/telekom/epub/ui/manga/AniListQrDialog;->handler:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$800(Lde/telekom/epub/ui/manga/AniListQrDialog;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/manga/AniListQrDialog$3$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/AniListQrDialog$3$2;-><init>(Lde/telekom/epub/ui/manga/AniListQrDialog$3;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 139
    return-void
.end method

.method public onConnected(Ljava/lang/String;)V
    .registers 4

    .line 158
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    # getter for: Lde/telekom/epub/ui/manga/AniListQrDialog;->handler:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$800(Lde/telekom/epub/ui/manga/AniListQrDialog;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/manga/AniListQrDialog$3$4;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/manga/AniListQrDialog$3$4;-><init>(Lde/telekom/epub/ui/manga/AniListQrDialog$3;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 172
    return-void
.end method

.method public onError(Ljava/lang/String;)V
    .registers 4

    .line 191
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    # getter for: Lde/telekom/epub/ui/manga/AniListQrDialog;->handler:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$800(Lde/telekom/epub/ui/manga/AniListQrDialog;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/manga/AniListQrDialog$3$6;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/manga/AniListQrDialog$3$6;-><init>(Lde/telekom/epub/ui/manga/AniListQrDialog$3;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 199
    return-void
.end method

.method public onExpired()V
    .registers 3

    .line 176
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    # getter for: Lde/telekom/epub/ui/manga/AniListQrDialog;->handler:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$800(Lde/telekom/epub/ui/manga/AniListQrDialog;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/manga/AniListQrDialog$3$5;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/AniListQrDialog$3$5;-><init>(Lde/telekom/epub/ui/manga/AniListQrDialog$3;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 187
    return-void
.end method

.method public onRejected(Ljava/lang/String;)V
    .registers 4

    .line 143
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    # getter for: Lde/telekom/epub/ui/manga/AniListQrDialog;->handler:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$800(Lde/telekom/epub/ui/manga/AniListQrDialog;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/manga/AniListQrDialog$3$3;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/manga/AniListQrDialog$3$3;-><init>(Lde/telekom/epub/ui/manga/AniListQrDialog$3;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 154
    return-void
.end method

.method public onStarted(Ljava/lang/String;)V
    .registers 4

    .line 116
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$3;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    # getter for: Lde/telekom/epub/ui/manga/AniListQrDialog;->handler:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$800(Lde/telekom/epub/ui/manga/AniListQrDialog;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/manga/AniListQrDialog$3$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/manga/AniListQrDialog$3$1;-><init>(Lde/telekom/epub/ui/manga/AniListQrDialog$3;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 126
    return-void
.end method
