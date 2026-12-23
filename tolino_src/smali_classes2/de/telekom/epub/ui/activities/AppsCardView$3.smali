.class Lde/telekom/epub/ui/activities/AppsCardView$3;
.super Ljava/lang/Object;
.source "AppsCardView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/AppsCardView;->build(Landroid/content/Context;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$state:Lde/telekom/epub/ui/activities/AppsCardView$PageState;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/AppsCardView$PageState;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 228
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AppsCardView$3;->val$state:Lde/telekom/epub/ui/activities/AppsCardView$PageState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 231
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AppsCardView$3;->val$state:Lde/telekom/epub/ui/activities/AppsCardView$PageState;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->pageCount()I

    move-result p1

    const/4 v0, 0x1

    if-le p1, v0, :cond_26

    .line 232
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AppsCardView$3;->val$state:Lde/telekom/epub/ui/activities/AppsCardView$PageState;

    iget v1, p1, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->page:I

    add-int/2addr v1, v0

    iput v1, p1, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->page:I

    .line 233
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AppsCardView$3;->val$state:Lde/telekom/epub/ui/activities/AppsCardView$PageState;

    iget p1, p1, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->page:I

    iget-object v0, p0, Lde/telekom/epub/ui/activities/AppsCardView$3;->val$state:Lde/telekom/epub/ui/activities/AppsCardView$PageState;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->pageCount()I

    move-result v0

    if-lt p1, v0, :cond_21

    iget-object p1, p0, Lde/telekom/epub/ui/activities/AppsCardView$3;->val$state:Lde/telekom/epub/ui/activities/AppsCardView$PageState;

    const/4 v0, 0x0

    iput v0, p1, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->page:I

    .line 234
    :cond_21
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AppsCardView$3;->val$state:Lde/telekom/epub/ui/activities/AppsCardView$PageState;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->showPage()V

    .line 236
    :cond_26
    return-void
.end method
