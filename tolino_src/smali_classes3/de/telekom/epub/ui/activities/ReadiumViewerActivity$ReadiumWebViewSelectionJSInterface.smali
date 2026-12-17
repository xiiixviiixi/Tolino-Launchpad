.class Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebViewSelectionJSInterface;
.super Ljava/lang/Object;
.source "ReadiumViewerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ReadiumWebViewSelectionJSInterface"
.end annotation


# static fields
.field public static final interfaceId:Ljava/lang/String; = "ReadiumWebViewSelectionJSInterface"


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 0

    .line 3260
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebViewSelectionJSInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Lde/telekom/epub/ui/activities/ReadiumViewerActivity$1;)V
    .locals 0

    .line 3260
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebViewSelectionJSInterface;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    return-void
.end method


# virtual methods
.method public getText(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    if-eqz p1, :cond_0

    .line 3267
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebViewSelectionJSInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    const-string v1, "-"

    const-string v2, ""

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$6402(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 3268
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebViewSelectionJSInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$6600(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight$GetSelectedTextAsyncListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 3269
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebViewSelectionJSInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$6600(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight$GetSelectedTextAsyncListener;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebViewSelectionJSInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$6400(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight$GetSelectedTextAsyncListener;->onText(Ljava/lang/String;)V

    .line 3270
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebViewSelectionJSInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$6602(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight$GetSelectedTextAsyncListener;)Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight$GetSelectedTextAsyncListener;

    :cond_0
    return-void
.end method
