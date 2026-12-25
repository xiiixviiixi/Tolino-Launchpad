.class Lde/telekom/epub/ui/zlib/ZlibActivity$10;
.super Ljava/lang/Object;
.source "ZlibActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/zlib/ZlibActivity;->doLogin()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$email:Ljava/lang/String;

.field final synthetic val$password:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/zlib/ZlibActivity;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 281
    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10;->val$app:Landroid/content/Context;

    iput-object p3, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10;->val$email:Ljava/lang/String;

    iput-object p4, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10;->val$password:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 286
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10;->val$app:Landroid/content/Context;

    iget-object v1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10;->val$email:Ljava/lang/String;

    iget-object v2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10;->val$password:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/zlib/ZlibClient;->login(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;

    move-result-object v0
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    .line 291
    goto :goto_4e

    .line 287
    :catchall_b
    move-exception v0

    .line 288
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "login failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TOLINO_ZLIB"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 289
    new-instance v1, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;

    invoke-direct {v1}, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;-><init>()V

    .line 290
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Login failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_3f

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_43

    :cond_3f
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    :goto_43
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->error:Ljava/lang/String;

    move-object v0, v1

    .line 292
    :goto_4e
    nop

    .line 293
    iget-object v1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$10;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->handler:Landroid/os/Handler;
    invoke-static {v1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$1600(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/zlib/ZlibActivity$10$1;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/zlib/ZlibActivity$10$1;-><init>(Lde/telekom/epub/ui/zlib/ZlibActivity$10;Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 318
    return-void
.end method
