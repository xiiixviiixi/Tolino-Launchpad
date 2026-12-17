.class Lde/telekom/epub/ui/views/PageView$7;
.super Ljava/lang/Object;
.source "PageView.java"

# interfaces
.implements Lde/telekom/epub/ui/views/PageView$PageDrawableFunction;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/views/PageView;->showDogear(D)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/views/PageView;

.field final synthetic val$pageNum:D


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/views/PageView;D)V
    .locals 0

    .line 1405
    iput-object p1, p0, Lde/telekom/epub/ui/views/PageView$7;->this$0:Lde/telekom/epub/ui/views/PageView;

    iput-wide p2, p0, Lde/telekom/epub/ui/views/PageView$7;->val$pageNum:D

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(Lde/telekom/epub/ui/drawable/PageDrawable;)V
    .locals 5

    .line 1409
    invoke-virtual {p1}, Lde/telekom/epub/ui/drawable/PageDrawable;->getPageNumber()D

    move-result-wide v0

    iget-wide v2, p0, Lde/telekom/epub/ui/views/PageView$7;->val$pageNum:D

    cmpl-double v4, v0, v2

    if-nez v4, :cond_0

    .line 1410
    invoke-virtual {p1}, Lde/telekom/epub/ui/drawable/PageDrawable;->showDogear()V

    :cond_0
    return-void
.end method
