.class Lde/telekom/epub/ui/manga/RakuDetailActivity$25$1;
.super Ljava/lang/Object;
.source "RakuDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuDetailActivity$25;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$25;

.field final synthetic val$ok:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuDetailActivity$25;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1257
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$25;

    iput-boolean p2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25$1;->val$ok:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1260
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$25;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->actionBusy:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$5202(Lde/telekom/epub/ui/manga/RakuDetailActivity;Z)Z

    .line 1261
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$25;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1300(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Z

    move-result v0

    if-eqz v0, :cond_13

    return-void

    .line 1262
    :cond_13
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25$1;->val$ok:Z

    if-eqz v0, :cond_5d

    .line 1263
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$25;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$25;

    iget-boolean v1, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$25;->val$adding:Z

    # setter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->inLibrary:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1402(Lde/telekom/epub/ui/manga/RakuDetailActivity;Z)Z

    .line 1264
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$25;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->libraryButton:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1500(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_46

    .line 1265
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$25;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->libraryButton:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1500(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$25;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$25;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->inLibrary:Z
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1400(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Z

    move-result v1

    if-eqz v1, :cond_41

    .line 1266
    const-string v1, "REMOVE FROM LIBRARY"

    goto :goto_43

    :cond_41
    const-string v1, "ADD TO LIBRARY"

    .line 1265
    :goto_43
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1268
    :cond_46
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$25;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$25;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$25;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->inLibrary:Z
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1400(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Z

    move-result v1

    if-eqz v1, :cond_57

    const-string v1, "Added to library."

    goto :goto_59

    :cond_57
    const-string v1, "Removed from library."

    :goto_59
    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->setStatus(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$2100(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)V

    goto :goto_66

    .line 1270
    :cond_5d
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$25;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$25;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    const-string v1, "Cannot remove from library while chapters are downloaded."

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->setStatus(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$2100(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)V

    .line 1272
    :goto_66
    return-void
.end method
