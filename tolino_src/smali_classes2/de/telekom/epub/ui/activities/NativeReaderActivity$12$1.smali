.class Lde/telekom/epub/ui/activities/NativeReaderActivity$12$1;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity$12;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$12;

.field final synthetic val$dictCount:I

.field final synthetic val$entries:Ljava/util/List;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity$12;Ljava/util/List;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1212
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$12$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$12;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$12$1;->val$entries:Ljava/util/List;

    iput p3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$12$1;->val$dictCount:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1214
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$12$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$12;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$12;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1400(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Z

    move-result v0

    if-nez v0, :cond_9a

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$12$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$12;

    iget v0, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$12;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$12$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$12;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$12;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupSession:I
    invoke-static {v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$4600(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v1

    if-ne v0, v1, :cond_9a

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$12$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$12;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$12;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupBodyView:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$4700(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-nez v0, :cond_24

    goto/16 :goto_9a

    .line 1215
    :cond_24
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1216
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$12$1;->val$entries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5a

    .line 1217
    const-string v1, "No entry for \u201c"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$12$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$12;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/NativeReaderActivity$12;->val$word:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u201d."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1218
    iget v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$12$1;->val$dictCount:I

    if-nez v1, :cond_8e

    .line 1219
    const-string v1, "\n\nNo dictionaries are installed.\nCopy StarDict files (.ifo, .idx, .dict or .dict.dz) to:\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1220
    invoke-static {}, Lde/telekom/epub/ui/activities/DictionaryStore;->dictDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_8e

    .line 1223
    :cond_5a
    const/4 v1, 0x0

    :goto_5b
    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$12$1;->val$entries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_8e

    .line 1224
    if-lez v1, :cond_6a

    const-string v2, "\n\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1225
    :cond_6a
    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$12$1;->val$entries:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/activities/DictionaryStore$Entry;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/DictionaryStore$Entry;->bookName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$12$1;->val$entries:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/activities/DictionaryStore$Entry;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/DictionaryStore$Entry;->text:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1223
    add-int/lit8 v1, v1, 0x1

    goto :goto_5b

    .line 1228
    :cond_8e
    :goto_8e
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$12$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$12;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$12;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->setPopupBody(Ljava/lang/String;)V
    invoke-static {v1, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$4800(Lde/telekom/epub/ui/activities/NativeReaderActivity;Ljava/lang/String;)V

    .line 1229
    return-void

    .line 1214
    :cond_9a
    :goto_9a
    return-void
.end method
