.class public Lde/telekom/epub/ui/views/DrawingView$IntegerPointTuple;
.super Ljava/lang/Object;
.source "DrawingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/views/DrawingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "IntegerPointTuple"
.end annotation


# instance fields
.field private index:I

.field final synthetic this$0:Lde/telekom/epub/ui/views/DrawingView;

.field private touchPoint:Landroid/graphics/Point;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/views/DrawingView;ILandroid/graphics/Point;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lde/telekom/epub/ui/views/DrawingView$IntegerPointTuple;->this$0:Lde/telekom/epub/ui/views/DrawingView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iput p2, p0, Lde/telekom/epub/ui/views/DrawingView$IntegerPointTuple;->index:I

    .line 51
    iput-object p3, p0, Lde/telekom/epub/ui/views/DrawingView$IntegerPointTuple;->touchPoint:Landroid/graphics/Point;

    return-void
.end method


# virtual methods
.method public getIndex()I
    .locals 1

    .line 55
    iget v0, p0, Lde/telekom/epub/ui/views/DrawingView$IntegerPointTuple;->index:I

    return v0
.end method

.method public getTouchPoint()Landroid/graphics/Point;
    .locals 1

    .line 59
    iget-object v0, p0, Lde/telekom/epub/ui/views/DrawingView$IntegerPointTuple;->touchPoint:Landroid/graphics/Point;

    return-object v0
.end method

.method public setIndex(I)V
    .locals 0

    .line 63
    iput p1, p0, Lde/telekom/epub/ui/views/DrawingView$IntegerPointTuple;->index:I

    return-void
.end method

.method public setTouchPoint(Landroid/graphics/Point;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lde/telekom/epub/ui/views/DrawingView$IntegerPointTuple;->touchPoint:Landroid/graphics/Point;

    return-void
.end method
