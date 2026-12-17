.class Lde/telekom/epub/ui/PosMode/Slide$2;
.super Ljava/lang/Object;
.source "Slide.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/PosMode/Slide;->handleBrightness(Landroid/content/Context;F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/PosMode/Slide;

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$newIncrement:F


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/PosMode/Slide;FLandroid/content/Context;)V
    .locals 0

    .line 120
    iput-object p1, p0, Lde/telekom/epub/ui/PosMode/Slide$2;->this$0:Lde/telekom/epub/ui/PosMode/Slide;

    iput p2, p0, Lde/telekom/epub/ui/PosMode/Slide$2;->val$newIncrement:F

    iput-object p3, p0, Lde/telekom/epub/ui/PosMode/Slide$2;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 123
    iget-object v0, p0, Lde/telekom/epub/ui/PosMode/Slide$2;->this$0:Lde/telekom/epub/ui/PosMode/Slide;

    invoke-static {v0}, Lde/telekom/epub/ui/PosMode/Slide;->access$000(Lde/telekom/epub/ui/PosMode/Slide;)Lde/telekom/epub/ui/PosMode/Config;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/PosMode/Config;->getBrightnessStart()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lde/telekom/epub/ui/PosMode/Slide$2;->val$newIncrement:F

    add-float/2addr v0, v1

    const/4 v2, 0x0

    cmpg-float v0, v2, v0

    if-gez v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/PosMode/Slide$2;->this$0:Lde/telekom/epub/ui/PosMode/Slide;

    invoke-static {v0}, Lde/telekom/epub/ui/PosMode/Slide;->access$000(Lde/telekom/epub/ui/PosMode/Slide;)Lde/telekom/epub/ui/PosMode/Config;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/PosMode/Config;->getBrightnessEnd()I

    move-result v0

    int-to-float v0, v0

    cmpg-float v0, v1, v0

    if-gtz v0, :cond_0

    .line 124
    iget-object v0, p0, Lde/telekom/epub/ui/PosMode/Slide$2;->this$0:Lde/telekom/epub/ui/PosMode/Slide;

    iget-object v1, p0, Lde/telekom/epub/ui/PosMode/Slide$2;->val$context:Landroid/content/Context;

    iget v2, p0, Lde/telekom/epub/ui/PosMode/Slide$2;->val$newIncrement:F

    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/PosMode/Slide;->access$200(Lde/telekom/epub/ui/PosMode/Slide;Landroid/content/Context;F)V

    :cond_0
    return-void
.end method
