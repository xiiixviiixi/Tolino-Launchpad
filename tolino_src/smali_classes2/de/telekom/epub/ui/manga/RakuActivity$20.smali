.class Lde/telekom/epub/ui/manga/RakuActivity$20;
.super Ljava/lang/Object;
.source "RakuActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/manga/AniListDiscover$CoverCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuActivity;->bindDiscoverRow(Landroid/view/View;Lorg/json/JSONObject;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/RakuActivity;

.field final synthetic val$cv:Landroid/widget/ImageView;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$ph:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuActivity;Ljava/lang/String;Landroid/widget/ImageView;Landroid/widget/TextView;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 815
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity$20;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/RakuActivity$20;->val$key:Ljava/lang/String;

    iput-object p3, p0, Lde/telekom/epub/ui/manga/RakuActivity$20;->val$cv:Landroid/widget/ImageView;

    iput-object p4, p0, Lde/telekom/epub/ui/manga/RakuActivity$20;->val$ph:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBitmap(Landroid/graphics/Bitmap;)V
    .registers 4

    .line 818
    if-nez p1, :cond_3

    return-void

    .line 819
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$20;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->handler:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$900(Lde/telekom/epub/ui/manga/RakuActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/manga/RakuActivity$20$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/manga/RakuActivity$20$1;-><init>(Lde/telekom/epub/ui/manga/RakuActivity$20;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 830
    return-void
.end method
