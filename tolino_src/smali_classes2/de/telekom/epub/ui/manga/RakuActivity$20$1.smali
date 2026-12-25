.class Lde/telekom/epub/ui/manga/RakuActivity$20$1;
.super Ljava/lang/Object;
.source "RakuActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuActivity$20;->onBitmap(Landroid/graphics/Bitmap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/RakuActivity$20;

.field final synthetic val$bmp:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuActivity$20;Landroid/graphics/Bitmap;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 819
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity$20$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$20;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/RakuActivity$20$1;->val$bmp:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 822
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$20$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$20;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$20;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$000(Lde/telekom/epub/ui/manga/RakuActivity;)Z

    move-result v0

    if-nez v0, :cond_69

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$20$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$20;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$20;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_69

    .line 823
    :cond_15
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$20$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$20;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$20;->val$key:Ljava/lang/String;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity$20$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$20;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/RakuActivity$20;->val$cv:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_28

    return-void

    .line 824
    :cond_28
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$20$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$20;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$20;->val$cv:Landroid/widget/ImageView;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity$20$1;->val$bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 825
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$20$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$20;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$20;->val$ph:Landroid/widget/TextView;

    if-eqz v0, :cond_40

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$20$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$20;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$20;->val$ph:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 826
    :cond_40
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$20$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$20;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$20;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->handler:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$900(Lde/telekom/epub/ui/manga/RakuActivity;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity$20$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$20;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/RakuActivity$20;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->coverRefresh:Ljava/lang/Runnable;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuActivity;->access$2500(Lde/telekom/epub/ui/manga/RakuActivity;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 827
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$20$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$20;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$20;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->handler:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$900(Lde/telekom/epub/ui/manga/RakuActivity;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity$20$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$20;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/RakuActivity$20;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->coverRefresh:Ljava/lang/Runnable;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuActivity;->access$2500(Lde/telekom/epub/ui/manga/RakuActivity;)Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0x96

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 828
    return-void

    .line 822
    :cond_69
    :goto_69
    return-void
.end method
