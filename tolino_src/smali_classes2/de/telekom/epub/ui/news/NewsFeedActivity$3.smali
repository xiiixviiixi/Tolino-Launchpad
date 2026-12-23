.class Lde/telekom/epub/ui/news/NewsFeedActivity$3;
.super Ljava/lang/Object;
.source "NewsFeedActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/news/NewsFeedActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/news/NewsFeedActivity;)V
    .registers 2

    .line 214
    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$3;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 217
    const-string p1, "TOLINO_NEWS"

    const-string v0, "refresh"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$3;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # invokes: Lde/telekom/epub/ui/news/NewsFeedActivity;->startLoad()V
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$600(Lde/telekom/epub/ui/news/NewsFeedActivity;)V

    .line 219
    return-void
.end method
