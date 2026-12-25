.class Lde/telekom/epub/ui/manga/RakuDetailActivity$24;
.super Ljava/lang/Object;
.source "RakuDetailActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/manga/AniListDiscover$CoverCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuDetailActivity;->bindDetailCover()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

.field final synthetic val$gen:I

.field final synthetic val$ph:Landroid/widget/TextView;

.field final synthetic val$view:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;ILandroid/widget/ImageView;Landroid/widget/TextView;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1183
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$24;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iput p2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$24;->val$gen:I

    iput-object p3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$24;->val$view:Landroid/widget/ImageView;

    iput-object p4, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$24;->val$ph:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBitmap(Landroid/graphics/Bitmap;)V
    .registers 4

    .line 1186
    if-nez p1, :cond_3

    return-void

    .line 1187
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$24;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->handler:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1600(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$24$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity$24$1;-><init>(Lde/telekom/epub/ui/manga/RakuDetailActivity$24;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1196
    return-void
.end method
