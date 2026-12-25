.class Lde/telekom/epub/ui/manga/RakuDetailActivity$24$1;
.super Ljava/lang/Object;
.source "RakuDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuDetailActivity$24;->onBitmap(Landroid/graphics/Bitmap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$24;

.field final synthetic val$bmp:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuDetailActivity$24;Landroid/graphics/Bitmap;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1187
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$24;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$24$1;->val$bmp:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1190
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$24;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$24;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1300(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Z

    move-result v0

    if-nez v0, :cond_52

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$24;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$24;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_52

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$24;

    iget v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$24;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$24;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$24;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->coverGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$5000(Lde/telekom/epub/ui/manga/RakuDetailActivity;)I

    move-result v1

    if-eq v0, v1, :cond_23

    goto :goto_52

    .line 1191
    :cond_23
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$24;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$24;->val$view:Landroid/widget/ImageView;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$24$1;->val$bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 1192
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$24;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$24;->val$ph:Landroid/widget/TextView;

    if-eqz v0, :cond_3b

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$24;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$24;->val$ph:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1193
    :cond_3b
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$24;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$24;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1000(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_51

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$24$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$24;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$24;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1000(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 1194
    :cond_51
    return-void

    .line 1190
    :cond_52
    :goto_52
    return-void
.end method
