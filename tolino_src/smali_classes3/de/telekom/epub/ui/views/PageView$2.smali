.class Lde/telekom/epub/ui/views/PageView$2;
.super Ljava/lang/Object;
.source "PageView.java"

# interfaces
.implements Lde/telekom/epub/ui/views/PageView$PageDrawableFunction;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/views/PageView;->drawPages(Landroid/graphics/Canvas;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/views/PageView;

.field final synthetic val$canvas:Landroid/graphics/Canvas;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/views/PageView;Landroid/graphics/Canvas;)V
    .locals 0

    .line 472
    iput-object p1, p0, Lde/telekom/epub/ui/views/PageView$2;->this$0:Lde/telekom/epub/ui/views/PageView;

    iput-object p2, p0, Lde/telekom/epub/ui/views/PageView$2;->val$canvas:Landroid/graphics/Canvas;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(Lde/telekom/epub/ui/drawable/PageDrawable;)V
    .locals 1

    .line 476
    iget-object v0, p0, Lde/telekom/epub/ui/views/PageView$2;->val$canvas:Landroid/graphics/Canvas;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/drawable/PageDrawable;->intersects(Landroid/graphics/Canvas;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 477
    iget-object v0, p0, Lde/telekom/epub/ui/views/PageView$2;->val$canvas:Landroid/graphics/Canvas;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/drawable/PageDrawable;->draw(Landroid/graphics/Canvas;)V

    :cond_0
    return-void
.end method
