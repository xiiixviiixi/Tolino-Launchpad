.class Lde/telekom/epub/ui/activities/NativeReaderActivity$11$1;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity$11;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$11;

.field final synthetic val$sel:Lde/telekom/epub/ui/activities/NativeEpubEngine$Selection;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity$11;Lde/telekom/epub/ui/activities/NativeEpubEngine$Selection;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1166
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$11$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$11;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$11$1;->val$sel:Lde/telekom/epub/ui/activities/NativeEpubEngine$Selection;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1168
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$11$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$11;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$11;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1400(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Z

    move-result v0

    if-nez v0, :cond_5f

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$11$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$11;

    iget v0, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$11;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$11$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$11;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$11;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->selectionGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$4300(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v1

    if-ne v0, v1, :cond_5f

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$11$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$11;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$11;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->selecting:Z
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$4400(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Z

    move-result v0

    if-eqz v0, :cond_5f

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$11$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$11;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$11;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->dragMode:I
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$4500(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v0

    if-nez v0, :cond_2d

    goto :goto_5f

    .line 1169
    :cond_2d
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$11$1;->val$sel:Lde/telekom/epub/ui/activities/NativeEpubEngine$Selection;

    if-eqz v0, :cond_5e

    iget-object v0, v0, Lde/telekom/epub/ui/activities/NativeEpubEngine$Selection;->text:Ljava/lang/String;

    if-eqz v0, :cond_5e

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$11$1;->val$sel:Lde/telekom/epub/ui/activities/NativeEpubEngine$Selection;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/NativeEpubEngine$Selection;->text:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5e

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$11$1;->val$sel:Lde/telekom/epub/ui/activities/NativeEpubEngine$Selection;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/NativeEpubEngine$Selection;->boxes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4e

    goto :goto_5e

    .line 1170
    :cond_4e
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$11$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$11;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$11;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$11$1;->val$sel:Lde/telekom/epub/ui/activities/NativeEpubEngine$Selection;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/NativeEpubEngine$Selection;->text:Ljava/lang/String;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$11$1;->val$sel:Lde/telekom/epub/ui/activities/NativeEpubEngine$Selection;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/NativeEpubEngine$Selection;->boxes:Ljava/util/List;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->applySelection(Ljava/lang/String;Ljava/util/List;)V
    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$4000(Lde/telekom/epub/ui/activities/NativeReaderActivity;Ljava/lang/String;Ljava/util/List;)V

    .line 1171
    return-void

    .line 1169
    :cond_5e
    :goto_5e
    return-void

    .line 1168
    :cond_5f
    :goto_5f
    return-void
.end method
