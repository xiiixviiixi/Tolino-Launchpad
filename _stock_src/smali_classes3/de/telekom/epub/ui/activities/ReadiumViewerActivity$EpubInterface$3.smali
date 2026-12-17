.class Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$3;
.super Ljava/lang/Object;
.source "ReadiumViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->onHighlightClicked(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

.field final synthetic val$highlight:Lde/telekom/epub/business/beans/BeanComment;

.field final synthetic val$tempRect:Landroid/graphics/Rect;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;Landroid/graphics/Rect;Lde/telekom/epub/business/beans/BeanComment;)V
    .locals 0

    .line 2477
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$3;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$3;->val$tempRect:Landroid/graphics/Rect;

    iput-object p3, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$3;->val$highlight:Lde/telekom/epub/business/beans/BeanComment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 2482
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$3;->val$tempRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$3;->val$tempRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->right:I

    if-ge v0, v1, :cond_0

    .line 2483
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$3;->val$tempRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result v0

    goto :goto_0

    .line 2485
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$3;->val$tempRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    .line 2487
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$3;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$3;->val$tempRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    iget-object v3, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$3;->val$tempRect:Landroid/graphics/Rect;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$3;->val$highlight:Lde/telekom/epub/business/beans/BeanComment;

    invoke-virtual {v1, v0, v2, v3, v4}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->showContextMenuForEdit(IILandroid/graphics/Rect;Lde/telekom/epub/business/beans/BeanComment;)V

    .line 2488
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$3;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$4802(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Z)Z

    return-void
.end method
