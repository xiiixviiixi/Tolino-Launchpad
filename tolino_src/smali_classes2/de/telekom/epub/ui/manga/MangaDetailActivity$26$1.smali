.class Lde/telekom/epub/ui/manga/MangaDetailActivity$26$1;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity$26;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$26;

.field final synthetic val$bmp:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaDetailActivity$26;Landroid/graphics/Bitmap;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1165
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$26$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$26;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$26$1;->val$bmp:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1168
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$26$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$26;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$26;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1800(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Z

    move-result v0

    if-nez v0, :cond_59

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$26$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$26;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$26;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_59

    .line 1169
    :cond_15
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$26$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$26;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$26;->val$s:Lde/telekom/epub/ui/manga/MangaStore$Series;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$26$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$26;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaDetailActivity$26;->val$view:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2a

    return-void

    .line 1170
    :cond_2a
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$26$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$26;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$26;->val$view:Landroid/widget/ImageView;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$26$1;->val$bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 1171
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$26$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$26;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$26;->val$ph:Landroid/widget/TextView;

    if-eqz v0, :cond_42

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$26$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$26;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$26;->val$ph:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1172
    :cond_42
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$26$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$26;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$26;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_58

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$26$1;->this$1:Lde/telekom/epub/ui/manga/MangaDetailActivity$26;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaDetailActivity$26;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 1173
    :cond_58
    return-void

    .line 1168
    :cond_59
    :goto_59
    return-void
.end method
