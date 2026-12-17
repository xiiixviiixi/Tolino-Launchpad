.class Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;
.super Landroid/webkit/WebView;
.source "ReadiumViewerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ReadiumWebView"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/content/Context;Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebViewSelectionJSInterface;)V
    .locals 0

    .line 3232
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    .line 3233
    invoke-direct {p0, p2}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .line 3234
    invoke-direct {p0, p3}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->addGetSelectedTextFunctionality(Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebViewSelectionJSInterface;)V

    return-void
.end method

.method private addGetSelectedTextFunctionality(Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebViewSelectionJSInterface;)V
    .locals 1

    const-string v0, "ReadiumWebViewSelectionJSInterface"

    .line 3256
    invoke-virtual {p0, p1, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public startActionMode(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;
    .locals 3

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "startActionMode()"

    .line 3240
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3241
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3243
    invoke-super {p0, p1}, Landroid/webkit/WebView;->startActionMode(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;

    move-result-object p1

    return-object p1

    .line 3246
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_1

    return-object v0

    .line 3251
    :cond_1
    new-instance v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$SelectionHandleAdapterCallback;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-direct {v1, v2, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$SelectionHandleAdapterCallback;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Lde/telekom/epub/ui/activities/ReadiumViewerActivity$1;)V

    .line 3252
    invoke-interface {p1, p0, v1}, Landroid/view/ViewParent;->startActionModeForChild(Landroid/view/View;Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;

    move-result-object p1

    return-object p1
.end method
