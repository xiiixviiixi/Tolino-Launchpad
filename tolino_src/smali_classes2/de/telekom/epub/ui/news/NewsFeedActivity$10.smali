.class Lde/telekom/epub/ui/news/NewsFeedActivity$10;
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

    .line 272
    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$10;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 275
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$10;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    const/4 v0, 0x2

    # invokes: Lde/telekom/epub/ui/news/NewsFeedActivity;->openCompact(I)V
    invoke-static {p1, v0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$1100(Lde/telekom/epub/ui/news/NewsFeedActivity;I)V

    .line 276
    return-void
.end method
