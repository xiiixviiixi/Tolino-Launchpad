.class Lde/telekom/epub/ui/PosMode/Slide$4;
.super Ljava/lang/Object;
.source "Slide.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/PosMode/Slide;->handleTextArrival(Lde/telekom/epub/ui/PosMode/ISlideShow$SlideShowViewHandler;Landroid/graphics/Bitmap;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/PosMode/Slide;

.field final synthetic val$ssvh:Lde/telekom/epub/ui/PosMode/ISlideShow$SlideShowViewHandler;

.field final synthetic val$updatedFrame:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/PosMode/Slide;Lde/telekom/epub/ui/PosMode/ISlideShow$SlideShowViewHandler;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 162
    iput-object p1, p0, Lde/telekom/epub/ui/PosMode/Slide$4;->this$0:Lde/telekom/epub/ui/PosMode/Slide;

    iput-object p2, p0, Lde/telekom/epub/ui/PosMode/Slide$4;->val$ssvh:Lde/telekom/epub/ui/PosMode/ISlideShow$SlideShowViewHandler;

    iput-object p3, p0, Lde/telekom/epub/ui/PosMode/Slide$4;->val$updatedFrame:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 165
    iget-object v0, p0, Lde/telekom/epub/ui/PosMode/Slide$4;->val$ssvh:Lde/telekom/epub/ui/PosMode/ISlideShow$SlideShowViewHandler;

    iget-object v1, p0, Lde/telekom/epub/ui/PosMode/Slide$4;->val$updatedFrame:Landroid/graphics/Bitmap;

    invoke-interface {v0, v1}, Lde/telekom/epub/ui/PosMode/ISlideShow$SlideShowViewHandler;->onNewSlideShowFrame(Landroid/graphics/Bitmap;)V

    return-void
.end method
