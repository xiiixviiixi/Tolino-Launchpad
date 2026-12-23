.class Lde/telekom/epub/ui/news/FeedSettingsDialog$2;
.super Ljava/lang/Object;
.source "FeedSettingsDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/news/FeedSettingsDialog;-><init>(Landroid/content/Context;Lde/telekom/epub/ui/news/FeedSettingsDialog$Listener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/news/FeedSettingsDialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/news/FeedSettingsDialog;)V
    .registers 2

    .line 74
    iput-object p1, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog$2;->this$0:Lde/telekom/epub/ui/news/FeedSettingsDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 77
    iget-object p1, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog$2;->this$0:Lde/telekom/epub/ui/news/FeedSettingsDialog;

    # invokes: Lde/telekom/epub/ui/news/FeedSettingsDialog;->saveFeed()V
    invoke-static {p1}, Lde/telekom/epub/ui/news/FeedSettingsDialog;->access$100(Lde/telekom/epub/ui/news/FeedSettingsDialog;)V

    .line 78
    return-void
.end method
