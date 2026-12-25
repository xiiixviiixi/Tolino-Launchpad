.class Lde/telekom/epub/ui/manga/RakuDetailActivity$11$1;
.super Ljava/lang/Object;
.source "RakuDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuDetailActivity$11;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$11;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuDetailActivity$11;)V
    .registers 2

    .line 250
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$11$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$11;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 253
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$11$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$11;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$11;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1300(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Z

    move-result v0

    if-eqz v0, :cond_b

    return-void

    .line 254
    :cond_b
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$11$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$11;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$11;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->inLibrary:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1400(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Z

    move-result v0

    if-nez v0, :cond_34

    .line 255
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$11$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$11;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$11;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    const/4 v1, 0x1

    # setter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->inLibrary:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1402(Lde/telekom/epub/ui/manga/RakuDetailActivity;Z)Z

    .line 256
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$11$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$11;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$11;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->libraryButton:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1500(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_34

    .line 257
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$11$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$11;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$11;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->libraryButton:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1500(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "REMOVE FROM LIBRARY"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 260
    :cond_34
    return-void
.end method
