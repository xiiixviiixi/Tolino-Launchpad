.class Lde/telekom/epub/ui/activities/ReadiumViewerActivity$10$1;
.super Ljava/lang/Object;
.source "ReadiumViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity$10;->loadJS(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$10;

.field final synthetic val$javascript:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity$10;Ljava/lang/String;)V
    .locals 0

    .line 766
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$10$1;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$10;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$10$1;->val$javascript:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 769
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$10$1;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$10;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$10;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1100(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 770
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$10$1;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$10;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$10;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1100(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$10$1;->val$javascript:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_0
    return-void
.end method
