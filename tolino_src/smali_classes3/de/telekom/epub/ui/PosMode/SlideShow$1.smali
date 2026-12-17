.class Lde/telekom/epub/ui/PosMode/SlideShow$1;
.super Ljava/lang/Object;
.source "SlideShow.java"

# interfaces
.implements Lde/telekom/epub/ui/PosMode/ISlide$OnSlideFinishedHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/PosMode/SlideShow;->play(Lde/telekom/epub/ui/PosMode/ISlideShow$SlideShowViewHandler;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/PosMode/SlideShow;

.field final synthetic val$ssvh:Lde/telekom/epub/ui/PosMode/ISlideShow$SlideShowViewHandler;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/PosMode/SlideShow;Lde/telekom/epub/ui/PosMode/ISlideShow$SlideShowViewHandler;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lde/telekom/epub/ui/PosMode/SlideShow$1;->this$0:Lde/telekom/epub/ui/PosMode/SlideShow;

    iput-object p2, p0, Lde/telekom/epub/ui/PosMode/SlideShow$1;->val$ssvh:Lde/telekom/epub/ui/PosMode/ISlideShow$SlideShowViewHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSlideFinished()V
    .locals 2

    .line 39
    iget-object v0, p0, Lde/telekom/epub/ui/PosMode/SlideShow$1;->this$0:Lde/telekom/epub/ui/PosMode/SlideShow;

    invoke-static {v0}, Lde/telekom/epub/ui/PosMode/SlideShow;->access$100(Lde/telekom/epub/ui/PosMode/SlideShow;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/PosMode/SlideShow$1;->this$0:Lde/telekom/epub/ui/PosMode/SlideShow;

    invoke-static {v1}, Lde/telekom/epub/ui/PosMode/SlideShow;->access$000(Lde/telekom/epub/ui/PosMode/SlideShow;)I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/PosMode/ISlide;

    invoke-interface {v0}, Lde/telekom/epub/ui/PosMode/ISlide;->kill()V

    .line 40
    iget-object v0, p0, Lde/telekom/epub/ui/PosMode/SlideShow$1;->this$0:Lde/telekom/epub/ui/PosMode/SlideShow;

    invoke-static {v0}, Lde/telekom/epub/ui/PosMode/SlideShow;->access$008(Lde/telekom/epub/ui/PosMode/SlideShow;)I

    .line 41
    iget-object v0, p0, Lde/telekom/epub/ui/PosMode/SlideShow$1;->this$0:Lde/telekom/epub/ui/PosMode/SlideShow;

    iget-object v1, p0, Lde/telekom/epub/ui/PosMode/SlideShow$1;->val$ssvh:Lde/telekom/epub/ui/PosMode/ISlideShow$SlideShowViewHandler;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/PosMode/SlideShow;->play(Lde/telekom/epub/ui/PosMode/ISlideShow$SlideShowViewHandler;)Z

    return-void
.end method
