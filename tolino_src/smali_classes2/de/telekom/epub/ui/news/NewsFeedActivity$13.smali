.class Lde/telekom/epub/ui/news/NewsFeedActivity$13;
.super Ljava/lang/Object;
.source "NewsFeedActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/news/NewsFeedActivity;->buildGrid()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

.field final synthetic val$slot:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/news/NewsFeedActivity;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 511
    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$13;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    iput p2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$13;->val$slot:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 514
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$13;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    iget v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$13;->val$slot:I

    # invokes: Lde/telekom/epub/ui/news/NewsFeedActivity;->openGrid(I)V
    invoke-static {p1, v0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$2700(Lde/telekom/epub/ui/news/NewsFeedActivity;I)V

    .line 515
    return-void
.end method
