.class Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;
.super Landroid/view/View;
.source "MenuSliderInfoBubble.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/views/MenuSliderInfoBubble;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "VerySimpleBitmapView"
.end annotation


# instance fields
.field private coverDrawable:Landroid/graphics/drawable/BitmapDrawable;

.field private destRect:Landroid/graphics/Rect;

.field final synthetic this$0:Lde/telekom/epub/ui/views/MenuSliderInfoBubble;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/views/MenuSliderInfoBubble;Landroid/content/Context;)V
    .locals 0

    .line 135
    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;->this$0:Lde/telekom/epub/ui/views/MenuSliderInfoBubble;

    .line 136
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private determineDestinationRect(II)Landroid/graphics/Rect;
    .locals 4

    .line 141
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;->this$0:Lde/telekom/epub/ui/views/MenuSliderInfoBubble;

    invoke-static {v0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->access$000(Lde/telekom/epub/ui/views/MenuSliderInfoBubble;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 142
    new-instance p1, Landroid/graphics/Rect;

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;->getWidth()I

    move-result p2

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;->getHeight()I

    move-result v0

    invoke-direct {p1, v1, v1, p2, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p1

    .line 144
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;->getWidth()I

    move-result v0

    .line 145
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;->getHeight()I

    move-result v2

    iget-object v3, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;->this$0:Lde/telekom/epub/ui/views/MenuSliderInfoBubble;

    invoke-static {v3}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->access$100(Lde/telekom/epub/ui/views/MenuSliderInfoBubble;)I

    move-result v3

    sub-int/2addr v2, v3

    iget-object v3, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;->this$0:Lde/telekom/epub/ui/views/MenuSliderInfoBubble;

    invoke-static {v3}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->access$200(Lde/telekom/epub/ui/views/MenuSliderInfoBubble;)I

    move-result v3

    sub-int/2addr v2, v3

    if-le p1, p2, :cond_1

    add-int/lit8 v3, v0, 0x0

    mul-int v0, v0, p2

    .line 155
    div-int/2addr v0, p1

    sub-int/2addr v2, v0

    .line 156
    div-int/lit8 v2, v2, 0x2

    add-int/2addr v0, v2

    goto :goto_0

    .line 159
    :cond_1
    iget-object v3, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;->this$0:Lde/telekom/epub/ui/views/MenuSliderInfoBubble;

    invoke-static {v3}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->access$200(Lde/telekom/epub/ui/views/MenuSliderInfoBubble;)I

    move-result v3

    add-int/2addr v1, v3

    add-int v3, v1, v2

    mul-int v2, v2, p1

    .line 162
    div-int/2addr v2, p2

    sub-int/2addr v0, v2

    .line 163
    div-int/lit8 p1, v0, 0x2

    add-int p2, p1, v2

    move v2, v1

    move v0, v3

    move v1, p1

    move v3, p2

    .line 167
    :goto_0
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1, v1, v2, v3, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p1
.end method


# virtual methods
.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 3

    .line 173
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;->coverDrawable:Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v0, :cond_0

    .line 174
    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;->destRect:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/BitmapDrawable;->setBounds(Landroid/graphics/Rect;)V

    .line 175
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;->coverDrawable:Landroid/graphics/drawable/BitmapDrawable;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/BitmapDrawable;->setDither(Z)V

    .line 176
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;->coverDrawable:Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/BitmapDrawable;->draw(Landroid/graphics/Canvas;)V

    .line 177
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;->this$0:Lde/telekom/epub/ui/views/MenuSliderInfoBubble;

    invoke-static {v0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->access$300(Lde/telekom/epub/ui/views/MenuSliderInfoBubble;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 178
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;->this$0:Lde/telekom/epub/ui/views/MenuSliderInfoBubble;

    invoke-static {v0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->access$300(Lde/telekom/epub/ui/views/MenuSliderInfoBubble;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iget-object v2, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;->destRect:Landroid/graphics/Rect;

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 179
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;->this$0:Lde/telekom/epub/ui/views/MenuSliderInfoBubble;

    invoke-static {v0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->access$300(Lde/telekom/epub/ui/views/MenuSliderInfoBubble;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setDither(Z)V

    .line 180
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;->this$0:Lde/telekom/epub/ui/views/MenuSliderInfoBubble;

    invoke-static {v0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble;->access$300(Lde/telekom/epub/ui/views/MenuSliderInfoBubble;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_0
    return-void
.end method

.method public setBitmap(Landroid/graphics/Bitmap;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 187
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 188
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;->determineDestinationRect(II)Landroid/graphics/Rect;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;->destRect:Landroid/graphics/Rect;

    .line 189
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    iput-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;->coverDrawable:Landroid/graphics/drawable/BitmapDrawable;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 191
    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderInfoBubble$VerySimpleBitmapView;->coverDrawable:Landroid/graphics/drawable/BitmapDrawable;

    :goto_0
    return-void
.end method
