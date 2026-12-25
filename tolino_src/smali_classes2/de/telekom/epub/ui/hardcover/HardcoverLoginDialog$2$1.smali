.class Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;
.super Ljava/lang/Object;
.source "HardcoverLoginDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;

.field final synthetic val$token:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 90
    iput-object p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;->this$1:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;

    iput-object p2, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;->val$token:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 93
    nop

    .line 94
    nop

    .line 96
    const/4 v0, 0x0

    :try_start_3
    iget-object v1, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;->val$token:Ljava/lang/String;

    invoke-static {v1}, Lde/telekom/epub/ui/hardcover/HardcoverClient;->me(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_d

    .line 99
    move-object v4, v1

    move-object v1, v0

    move-object v0, v4

    goto :goto_1d

    .line 97
    :catchall_d
    move-exception v1

    .line 98
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_19

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1d

    :cond_19
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    .line 100
    :goto_1d
    nop

    .line 101
    nop

    .line 102
    iget-object v2, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;->this$1:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;

    iget-object v2, v2, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;

    # getter for: Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->handler:Landroid/os/Handler;
    invoke-static {v2}, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->access$600(Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1$1;

    invoke-direct {v3, p0, v0, v1}, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1$1;-><init>(Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$2$1;Lorg/json/JSONObject;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 126
    return-void
.end method
