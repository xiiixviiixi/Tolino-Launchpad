.class Lde/telekom/epub/ui/activities/ReadiumViewerActivity$29;
.super Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;
.source "ReadiumViewerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->initContextMenuFunctionality()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Lde/telekom/epub/ui/controller/EpubTouchSelectionController;Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;)V
    .locals 0

    .line 2871
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-direct {p0, p2, p3}, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;-><init>(Lde/telekom/epub/ui/controller/EpubTouchSelectionController;Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;)V

    return-void
.end method


# virtual methods
.method public deleteCurrentSelection()V
    .locals 1

    const/4 v0, 0x1

    .line 2891
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$29;->deleteHighlight(Z)V

    return-void
.end method

.method public deleteHighlight(Z)V
    .locals 2

    .line 2918
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v0, p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentBeanComment:Lde/telekom/epub/business/beans/BeanComment;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->removeHighlight(Lde/telekom/epub/business/beans/BeanComment;Z)V

    return-void
.end method

.method public finishSelection()V
    .locals 3

    .line 2896
    invoke-static {}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2200()Ljava/lang/String;

    move-result-object v0

    const-string v1, "finishSelection()"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2897
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1100(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    move-result-object v0

    const-string v1, "javascript:window.frames[0].getSelection().collapse(window.frames[0].document.getElementsByTagName(\'body\')[0],0)"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method public getHighlightedText(Z)Ljava/lang/String;
    .locals 0

    .line 2874
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$6400(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getHighlightedText(Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight$GetSelectedTextAsyncListener;)V
    .locals 1

    .line 2879
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$6602(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight$GetSelectedTextAsyncListener;)Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight$GetSelectedTextAsyncListener;

    .line 2880
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getSelectedText()V

    return-void
.end method

.method public saveCurrentSelection()V
    .locals 2

    .line 2885
    sget-object v0, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->YELLOW:Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->getId()I

    move-result v0

    const/4 v1, 0x0

    .line 2886
    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$29;->saveHighlight(Ljava/lang/String;I)V

    return-void
.end method

.method public saveHighlight(Ljava/lang/String;I)V
    .locals 1

    .line 2902
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iput-object p1, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->lastComment:Ljava/lang/String;

    if-eqz p1, :cond_0

    .line 2907
    iget-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentBeanComment:Lde/telekom/epub/business/beans/BeanComment;

    if-eqz p2, :cond_1

    .line 2908
    iget-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentBeanComment:Lde/telekom/epub/business/beans/BeanComment;

    invoke-virtual {p2, p1}, Lde/telekom/epub/business/beans/BeanComment;->setMarkerComment(Ljava/lang/String;)V

    .line 2909
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object p2, p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentBeanComment:Lde/telekom/epub/business/beans/BeanComment;

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$6700(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Lde/telekom/epub/business/beans/BeanComment;Z)V

    goto :goto_0

    .line 2912
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1500(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    move-result-object p1

    invoke-virtual {p1, p2}, Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;->addSelectionHighlight(I)V

    :cond_1
    :goto_0
    return-void
.end method
