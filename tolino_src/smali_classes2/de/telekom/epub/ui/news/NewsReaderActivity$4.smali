.class Lde/telekom/epub/ui/news/NewsReaderActivity$4;
.super Landroid/content/BroadcastReceiver;
.source "NewsReaderActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/news/NewsReaderActivity;->registerStatus()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/news/NewsReaderActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/news/NewsReaderActivity;)V
    .registers 2

    .line 266
    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity$4;->this$0:Lde/telekom/epub/ui/news/NewsReaderActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 269
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity$4;->this$0:Lde/telekom/epub/ui/news/NewsReaderActivity;

    # invokes: Lde/telekom/epub/ui/news/NewsReaderActivity;->updateStatusIcons()V
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsReaderActivity;->access$900(Lde/telekom/epub/ui/news/NewsReaderActivity;)V

    .line 270
    return-void
.end method
