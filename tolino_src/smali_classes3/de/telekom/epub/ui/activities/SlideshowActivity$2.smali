.class Lde/telekom/epub/ui/activities/SlideshowActivity$2;
.super Ljava/lang/Object;
.source "SlideshowActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/PosMode/ISlideShow$SlideShowViewHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/SlideshowActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/SlideshowActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/SlideshowActivity;)V
    .locals 0

    .line 78
    iput-object p1, p0, Lde/telekom/epub/ui/activities/SlideshowActivity$2;->this$0:Lde/telekom/epub/ui/activities/SlideshowActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNewSlideShowFrame(Landroid/graphics/Bitmap;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 82
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SlideshowActivity$2;->this$0:Lde/telekom/epub/ui/activities/SlideshowActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/SlideshowActivity;->imageView:Lde/telekom/epub/ui/views/POSImageView;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/POSImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_0
    return-void
.end method
