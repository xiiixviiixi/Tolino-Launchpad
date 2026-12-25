.class Lde/telekom/epub/ui/news/NewsFeedActivity$4;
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
    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$4;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 217
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$4;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # invokes: Lde/telekom/epub/ui/news/NewsFeedActivity;->openSettings()V
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$700(Lde/telekom/epub/ui/news/NewsFeedActivity;)V

    .line 218
    return-void
.end method
