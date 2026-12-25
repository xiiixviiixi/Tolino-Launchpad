.class Lde/telekom/epub/ui/news/NewsFeedActivity$16;
.super Landroid/content/BroadcastReceiver;
.source "NewsFeedActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/news/NewsFeedActivity;->registerStatus()V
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

    .line 995
    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$16;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 998
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$16;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # invokes: Lde/telekom/epub/ui/news/NewsFeedActivity;->updateStatusIcons()V
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$2800(Lde/telekom/epub/ui/news/NewsFeedActivity;)V

    .line 999
    return-void
.end method
