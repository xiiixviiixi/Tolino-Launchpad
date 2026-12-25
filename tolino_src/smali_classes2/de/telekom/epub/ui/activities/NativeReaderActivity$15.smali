.class Lde/telekom/epub/ui/activities/NativeReaderActivity$15;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity;->requestTranslation(ILjava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

.field final synthetic val$gen:I

.field final synthetic val$target:Ljava/lang/String;

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1290
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$15;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$15;->val$text:Ljava/lang/String;

    iput-object p3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$15;->val$target:Ljava/lang/String;

    iput p4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$15;->val$gen:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1292
    nop

    .line 1294
    :try_start_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$15;->val$text:Ljava/lang/String;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$15;->val$target:Ljava/lang/String;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/TranslateClient;->translate(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_a

    .line 1297
    goto :goto_24

    .line 1295
    :catchall_a
    move-exception v0

    .line 1296
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "translate failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_NATIVE"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 1298
    :goto_24
    nop

    .line 1299
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$15;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->main:Landroid/os/Handler;
    invoke-static {v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$4100(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/activities/NativeReaderActivity$15$1;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity$15$1;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity$15;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1309
    return-void
.end method
