.class Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener$2;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener;->onCallFinished(Landroid/graphics/Bitmap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener;

.field final synthetic val$result:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 514
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener$2;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener$2;->val$result:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 518
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener$2;->val$result:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 519
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener$2;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener;->access$600(Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener;)Landroid/widget/ImageView;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener$2;->val$result:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 520
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener$2;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener;->access$600(Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener;)Landroid/widget/ImageView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 522
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener$2;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener;->access$600(Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener;)Landroid/widget/ImageView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_0
    return-void
.end method
