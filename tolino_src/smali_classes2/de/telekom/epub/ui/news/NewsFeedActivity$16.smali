.class Lde/telekom/epub/ui/news/NewsFeedActivity$16;
.super Ljava/lang/Object;
.source "NewsFeedActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/news/NewsFeedActivity;->timelineRow(Lde/telekom/epub/ui/news/NewsItem;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

.field final synthetic val$rail:Lde/telekom/epub/ui/news/TimelineRail;

.field final synthetic val$rowView:Landroid/view/View;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/news/NewsFeedActivity;Landroid/view/View;Lde/telekom/epub/ui/news/TimelineRail;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 715
    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$16;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$16;->val$rowView:Landroid/view/View;

    iput-object p3, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$16;->val$rail:Lde/telekom/epub/ui/news/TimelineRail;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 718
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$16;->val$rowView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    .line 719
    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$16;->val$rail:Lde/telekom/epub/ui/news/TimelineRail;

    invoke-virtual {v1}, Lde/telekom/epub/ui/news/TimelineRail;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 720
    if-lez v0, :cond_1b

    if-eqz v1, :cond_1b

    iget v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v2, v0, :cond_1b

    .line 721
    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 722
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$16;->val$rail:Lde/telekom/epub/ui/news/TimelineRail;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/news/TimelineRail;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 724
    :cond_1b
    return-void
.end method
