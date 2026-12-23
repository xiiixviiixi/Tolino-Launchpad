.class Lde/telekom/epub/ui/activities/NativeReaderActivity$15$1;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity$15;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$15;

.field final synthetic val$translated:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity$15;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1265
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$15$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$15;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$15$1;->val$translated:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1267
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$15$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$15;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$15;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1300(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Z

    move-result v0

    if-nez v0, :cond_71

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$15$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$15;

    iget v0, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$15;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$15$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$15;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$15;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupSession:I
    invoke-static {v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$4500(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v1

    if-ne v0, v1, :cond_71

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$15$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$15;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$15;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupBodyView:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$4600(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-nez v0, :cond_23

    goto :goto_71

    .line 1268
    :cond_23
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$15$1;->val$translated:Ljava/lang/String;

    if-eqz v0, :cond_52

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_52

    .line 1269
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$15$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$15;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$15;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$15$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$15;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/NativeReaderActivity$15;->val$text:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$15$1;->val$translated:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->setPopupBody(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$4700(Lde/telekom/epub/ui/activities/NativeReaderActivity;Ljava/lang/String;)V

    goto :goto_70

    .line 1271
    :cond_52
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$15$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$15;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$15;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$15$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$15;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/NativeReaderActivity$15;->val$text:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\nTranslation failed. Check the internet connection."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->setPopupBody(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$4700(Lde/telekom/epub/ui/activities/NativeReaderActivity;Ljava/lang/String;)V

    .line 1273
    :goto_70
    return-void

    .line 1267
    :cond_71
    :goto_71
    return-void
.end method
