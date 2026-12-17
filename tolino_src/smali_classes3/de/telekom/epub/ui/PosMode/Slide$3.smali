.class Lde/telekom/epub/ui/PosMode/Slide$3;
.super Ljava/lang/Object;
.source "Slide.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/PosMode/Slide;->endSlide(Lde/telekom/epub/ui/PosMode/ISlide$OnSlideFinishedHandler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/PosMode/Slide;

.field final synthetic val$osfh:Lde/telekom/epub/ui/PosMode/ISlide$OnSlideFinishedHandler;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/PosMode/Slide;Lde/telekom/epub/ui/PosMode/ISlide$OnSlideFinishedHandler;)V
    .locals 0

    .line 131
    iput-object p1, p0, Lde/telekom/epub/ui/PosMode/Slide$3;->this$0:Lde/telekom/epub/ui/PosMode/Slide;

    iput-object p2, p0, Lde/telekom/epub/ui/PosMode/Slide$3;->val$osfh:Lde/telekom/epub/ui/PosMode/ISlide$OnSlideFinishedHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 134
    iget-object v0, p0, Lde/telekom/epub/ui/PosMode/Slide$3;->val$osfh:Lde/telekom/epub/ui/PosMode/ISlide$OnSlideFinishedHandler;

    invoke-interface {v0}, Lde/telekom/epub/ui/PosMode/ISlide$OnSlideFinishedHandler;->onSlideFinished()V

    return-void
.end method
