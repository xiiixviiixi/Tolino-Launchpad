.class Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$10;

.field final synthetic val$px:I

.field final synthetic val$py:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity$10;II)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1046
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$10;

    iput p2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1;->val$px:I

    iput p3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1;->val$py:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1049
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$10;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$200(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeEpubEngine;

    move-result-object v0

    if-nez v0, :cond_b

    return-void

    .line 1050
    :cond_b
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$10;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$200(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeEpubEngine;

    move-result-object v0

    iget v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1;->val$px:I

    iget v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1;->val$py:I

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->wordAt(II)Lde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;

    move-result-object v0

    .line 1051
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$10;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$10;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->main:Landroid/os/Handler;
    invoke-static {v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$4000(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1$1;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1$1;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1;Lde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_2b
    .catchall {:try_start_0 .. :try_end_2b} :catchall_2c

    .line 1061
    goto :goto_34

    .line 1059
    :catchall_2c
    move-exception v0

    .line 1060
    const-string v1, "TOLINO_NATIVE"

    const-string v2, "wordAt failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1062
    :goto_34
    return-void
.end method
