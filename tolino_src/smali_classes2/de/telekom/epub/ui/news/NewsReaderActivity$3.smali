.class Lde/telekom/epub/ui/news/NewsReaderActivity$3;
.super Ljava/lang/Object;
.source "NewsReaderActivity.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/news/NewsReaderActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/news/NewsReaderActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/news/NewsReaderActivity;)V
    .registers 2

    .line 186
    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity$3;->this$0:Lde/telekom/epub/ui/news/NewsReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 7

    .line 189
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    .line 190
    const/4 v0, 0x0

    if-nez p1, :cond_20

    .line 191
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity$3;->this$0:Lde/telekom/epub/ui/news/NewsReaderActivity;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    # setter for: Lde/telekom/epub/ui/news/NewsReaderActivity;->downX:F
    invoke-static {p1, v1}, Lde/telekom/epub/ui/news/NewsReaderActivity;->access$302(Lde/telekom/epub/ui/news/NewsReaderActivity;F)F

    .line 192
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity$3;->this$0:Lde/telekom/epub/ui/news/NewsReaderActivity;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    # setter for: Lde/telekom/epub/ui/news/NewsReaderActivity;->downY:F
    invoke-static {p1, p2}, Lde/telekom/epub/ui/news/NewsReaderActivity;->access$402(Lde/telekom/epub/ui/news/NewsReaderActivity;F)F

    .line 193
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity$3;->this$0:Lde/telekom/epub/ui/news/NewsReaderActivity;

    # setter for: Lde/telekom/epub/ui/news/NewsReaderActivity;->dragged:Z
    invoke-static {p1, v0}, Lde/telekom/epub/ui/news/NewsReaderActivity;->access$502(Lde/telekom/epub/ui/news/NewsReaderActivity;Z)Z

    goto/16 :goto_9c

    .line 194
    :cond_20
    const/4 v1, 0x2

    const/4 v2, 0x1

    if-ne p1, v1, :cond_5e

    .line 195
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity$3;->this$0:Lde/telekom/epub/ui/news/NewsReaderActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsReaderActivity;->downX:F
    invoke-static {v1}, Lde/telekom/epub/ui/news/NewsReaderActivity;->access$300(Lde/telekom/epub/ui/news/NewsReaderActivity;)F

    move-result v1

    sub-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity$3;->this$0:Lde/telekom/epub/ui/news/NewsReaderActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsReaderActivity;->touchSlop:I
    invoke-static {v1}, Lde/telekom/epub/ui/news/NewsReaderActivity;->access$600(Lde/telekom/epub/ui/news/NewsReaderActivity;)I

    move-result v1

    int-to-float v1, v1

    cmpl-float p1, p1, v1

    if-gtz p1, :cond_58

    .line 196
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget-object p2, p0, Lde/telekom/epub/ui/news/NewsReaderActivity$3;->this$0:Lde/telekom/epub/ui/news/NewsReaderActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsReaderActivity;->downY:F
    invoke-static {p2}, Lde/telekom/epub/ui/news/NewsReaderActivity;->access$400(Lde/telekom/epub/ui/news/NewsReaderActivity;)F

    move-result p2

    sub-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget-object p2, p0, Lde/telekom/epub/ui/news/NewsReaderActivity$3;->this$0:Lde/telekom/epub/ui/news/NewsReaderActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsReaderActivity;->touchSlop:I
    invoke-static {p2}, Lde/telekom/epub/ui/news/NewsReaderActivity;->access$600(Lde/telekom/epub/ui/news/NewsReaderActivity;)I

    move-result p2

    int-to-float p2, p2

    cmpl-float p1, p1, p2

    if-lez p1, :cond_9c

    .line 197
    :cond_58
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity$3;->this$0:Lde/telekom/epub/ui/news/NewsReaderActivity;

    # setter for: Lde/telekom/epub/ui/news/NewsReaderActivity;->dragged:Z
    invoke-static {p1, v2}, Lde/telekom/epub/ui/news/NewsReaderActivity;->access$502(Lde/telekom/epub/ui/news/NewsReaderActivity;Z)Z

    goto :goto_9c

    .line 199
    :cond_5e
    if-ne p1, v2, :cond_9c

    .line 200
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity$3;->this$0:Lde/telekom/epub/ui/news/NewsReaderActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsReaderActivity;->dragged:Z
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsReaderActivity;->access$500(Lde/telekom/epub/ui/news/NewsReaderActivity;)Z

    move-result p1

    if-nez p1, :cond_9c

    .line 201
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity$3;->this$0:Lde/telekom/epub/ui/news/NewsReaderActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsReaderActivity;->scroll:Landroid/widget/ScrollView;
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsReaderActivity;->access$700(Lde/telekom/epub/ui/news/NewsReaderActivity;)Landroid/widget/ScrollView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/ScrollView;->getWidth()I

    move-result p1

    .line 202
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p2

    .line 203
    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity$3;->this$0:Lde/telekom/epub/ui/news/NewsReaderActivity;

    const/high16 v3, 0x42800000    # 64.0f

    invoke-static {v1, v3}, Lde/telekom/epub/ui/news/NewsUi;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 204
    if-lez p1, :cond_91

    sub-int/2addr p1, v1

    int-to-float p1, p1

    cmpl-float p1, p2, p1

    if-ltz p1, :cond_91

    int-to-float p1, v1

    cmpl-float p1, p2, p1

    if-ltz p1, :cond_91

    .line 205
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity$3;->this$0:Lde/telekom/epub/ui/news/NewsReaderActivity;

    # invokes: Lde/telekom/epub/ui/news/NewsReaderActivity;->turnReaderPage(I)V
    invoke-static {p1, v2}, Lde/telekom/epub/ui/news/NewsReaderActivity;->access$800(Lde/telekom/epub/ui/news/NewsReaderActivity;I)V

    goto :goto_9c

    .line 206
    :cond_91
    int-to-float p1, v1

    cmpg-float p1, p2, p1

    if-gtz p1, :cond_9c

    .line 207
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity$3;->this$0:Lde/telekom/epub/ui/news/NewsReaderActivity;

    const/4 p2, -0x1

    # invokes: Lde/telekom/epub/ui/news/NewsReaderActivity;->turnReaderPage(I)V
    invoke-static {p1, p2}, Lde/telekom/epub/ui/news/NewsReaderActivity;->access$800(Lde/telekom/epub/ui/news/NewsReaderActivity;I)V

    .line 211
    :cond_9c
    :goto_9c
    return v0
.end method
