.class Lde/telekom/epub/ui/manga/RakuActivity$21$1$1;
.super Ljava/lang/Object;
.source "RakuActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuActivity$21$1;->onResult(Ljava/util/ArrayList;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lde/telekom/epub/ui/manga/RakuActivity$21$1;

.field final synthetic val$titles:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuActivity$21$1;Ljava/util/ArrayList;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 855
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity$21$1$1;->this$2:Lde/telekom/epub/ui/manga/RakuActivity$21$1;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/RakuActivity$21$1$1;->val$titles:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 858
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$21$1$1;->this$2:Lde/telekom/epub/ui/manga/RakuActivity$21$1;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$21$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$21;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$000(Lde/telekom/epub/ui/manga/RakuActivity;)Z

    move-result v0

    if-nez v0, :cond_73

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$21$1$1;->this$2:Lde/telekom/epub/ui/manga/RakuActivity$21$1;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$21$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$21;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_73

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$21$1$1;->this$2:Lde/telekom/epub/ui/manga/RakuActivity$21$1;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$21$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$21;

    iget v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$21;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity$21$1$1;->this$2:Lde/telekom/epub/ui/manga/RakuActivity$21$1;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/RakuActivity$21$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$21;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/RakuActivity$21;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->suggestionsGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuActivity;->access$2700(Lde/telekom/epub/ui/manga/RakuActivity;)I

    move-result v1

    if-eq v0, v1, :cond_2b

    goto :goto_73

    .line 859
    :cond_2b
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$21$1$1;->this$2:Lde/telekom/epub/ui/manga/RakuActivity$21$1;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$21$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$21;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->searchInput:Landroid/widget/EditText;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$2800(Lde/telekom/epub/ui/manga/RakuActivity;)Landroid/widget/EditText;

    move-result-object v0

    if-nez v0, :cond_38

    return-void

    .line 860
    :cond_38
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$21$1$1;->this$2:Lde/telekom/epub/ui/manga/RakuActivity$21$1;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$21$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$21;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->searchInput:Landroid/widget/EditText;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$2800(Lde/telekom/epub/ui/manga/RakuActivity;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 861
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity$21$1$1;->this$2:Lde/telekom/epub/ui/manga/RakuActivity$21$1;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/RakuActivity$21$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$21;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/RakuActivity$21;->val$q:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5b

    return-void

    .line 862
    :cond_5b
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$21$1$1;->val$titles:Ljava/util/ArrayList;

    if-eqz v0, :cond_72

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_66

    goto :goto_72

    .line 863
    :cond_66
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$21$1$1;->this$2:Lde/telekom/epub/ui/manga/RakuActivity$21$1;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$21$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$21;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity$21$1$1;->val$titles:Ljava/util/ArrayList;

    # invokes: Lde/telekom/epub/ui/manga/RakuActivity;->showSuggestions(Ljava/util/ArrayList;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuActivity;->access$2900(Lde/telekom/epub/ui/manga/RakuActivity;Ljava/util/ArrayList;)V

    .line 864
    return-void

    .line 862
    :cond_72
    :goto_72
    return-void

    .line 858
    :cond_73
    :goto_73
    return-void
.end method
