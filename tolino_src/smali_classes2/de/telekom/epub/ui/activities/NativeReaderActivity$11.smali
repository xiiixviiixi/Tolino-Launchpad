.class Lde/telekom/epub/ui/activities/NativeReaderActivity$11;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity;->updateHandleDrag(FF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

.field final synthetic val$ax:I

.field final synthetic val$ay:I

.field final synthetic val$gen:I

.field final synthetic val$px:I

.field final synthetic val$py:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;IIIII)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1127
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$11;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iput p2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$11;->val$ax:I

    iput p3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$11;->val$ay:I

    iput p4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$11;->val$px:I

    iput p5, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$11;->val$py:I

    iput p6, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$11;->val$gen:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 1130
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$11;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$200(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeEpubEngine;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 1131
    :cond_9
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$11;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$200(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Lde/telekom/epub/ui/activities/NativeEpubEngine;

    move-result-object v0

    iget v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$11;->val$ax:I

    iget v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$11;->val$ay:I

    iget v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$11;->val$px:I

    iget v4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$11;->val$py:I

    invoke-virtual {v0, v1, v2, v3, v4}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->selectRange(IIII)Lde/telekom/epub/ui/activities/NativeEpubEngine$Selection;

    move-result-object v0

    .line 1132
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$11;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->main:Landroid/os/Handler;
    invoke-static {v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$4000(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/activities/NativeReaderActivity$11$1;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity$11$1;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity$11;Lde/telekom/epub/ui/activities/NativeEpubEngine$Selection;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_29
    .catchall {:try_start_0 .. :try_end_29} :catchall_2a

    .line 1141
    goto :goto_32

    .line 1139
    :catchall_2a
    move-exception v0

    .line 1140
    const-string v1, "TOLINO_NATIVE"

    const-string v2, "selection drag failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1142
    :goto_32
    return-void
.end method
