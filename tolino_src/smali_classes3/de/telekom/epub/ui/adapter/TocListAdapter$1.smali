.class Lde/telekom/epub/ui/adapter/TocListAdapter$1;
.super Ljava/lang/Object;
.source "TocListAdapter.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/adapter/TocListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/adapter/TocListAdapter;

.field final synthetic val$tocEntry:Lde/telekom/epub/business/beans/BeanTocEntry;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/adapter/TocListAdapter;Lde/telekom/epub/business/beans/BeanTocEntry;)V
    .locals 0

    .line 148
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/TocListAdapter$1;->this$0:Lde/telekom/epub/ui/adapter/TocListAdapter;

    iput-object p2, p0, Lde/telekom/epub/ui/adapter/TocListAdapter$1;->val$tocEntry:Lde/telekom/epub/business/beans/BeanTocEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 152
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/TocListAdapter$1;->this$0:Lde/telekom/epub/ui/adapter/TocListAdapter;

    invoke-static {v0}, Lde/telekom/epub/ui/adapter/TocListAdapter;->access$100(Lde/telekom/epub/ui/adapter/TocListAdapter;)Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V

    .line 153
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/TocListAdapter$1;->this$0:Lde/telekom/epub/ui/adapter/TocListAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/TocListAdapter;->access$100(Lde/telekom/epub/ui/adapter/TocListAdapter;)Landroid/graphics/Rect;

    move-result-object p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Rect;->contains(II)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 154
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    .line 155
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/TocListAdapter$1;->this$0:Lde/telekom/epub/ui/adapter/TocListAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/TocListAdapter;->access$200(Lde/telekom/epub/ui/adapter/TocListAdapter;)Lde/telekom/epub/ui/adapter/TocListAdapter$OnTocItemClickListener;

    move-result-object p1

    iget-object p2, p0, Lde/telekom/epub/ui/adapter/TocListAdapter$1;->val$tocEntry:Lde/telekom/epub/business/beans/BeanTocEntry;

    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocUrl()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lde/telekom/epub/ui/adapter/TocListAdapter$OnTocItemClickListener;->onItemClick(Ljava/lang/String;)V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
