.class Lde/telekom/epub/ui/news/NewsFeedActivity$11;
.super Ljava/lang/Object;
.source "NewsFeedActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/news/NewsFeedActivity;->makePill(Ljava/lang/String;)Landroid/widget/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

.field final synthetic val$label:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/news/NewsFeedActivity;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 333
    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$11;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$11;->val$label:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 336
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$11;->val$label:Ljava/lang/String;

    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$11;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->category:Ljava/lang/String;
    invoke-static {v1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$1200(Lde/telekom/epub/ui/news/NewsFeedActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    return-void

    .line 337
    :cond_f
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$11;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$11;->val$label:Ljava/lang/String;

    # setter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->category:Ljava/lang/String;
    invoke-static {v0, v1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$1202(Lde/telekom/epub/ui/news/NewsFeedActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 338
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$11;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->page:I
    invoke-static {v0, v1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$902(Lde/telekom/epub/ui/news/NewsFeedActivity;I)I

    .line 339
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$11;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # invokes: Lde/telekom/epub/ui/news/NewsFeedActivity;->updatePillSelection()V
    invoke-static {v0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$1300(Lde/telekom/epub/ui/news/NewsFeedActivity;)V

    .line 340
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$11;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # invokes: Lde/telekom/epub/ui/news/NewsFeedActivity;->scrollPillIntoView(Landroid/view/View;)V
    invoke-static {v0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$1400(Lde/telekom/epub/ui/news/NewsFeedActivity;Landroid/view/View;)V

    .line 341
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "category "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$11;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->category:Ljava/lang/String;
    invoke-static {v0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$1200(Lde/telekom/epub/ui/news/NewsFeedActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TOLINO_NEWS"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 342
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$11;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # invokes: Lde/telekom/epub/ui/news/NewsFeedActivity;->startLoad()V
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$600(Lde/telekom/epub/ui/news/NewsFeedActivity;)V

    .line 343
    return-void
.end method
