.class public Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;
.super Ljava/lang/Object;
.source "ContextMenuControllerHighlight.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight$GetSelectedTextAsyncListener;
    }
.end annotation


# instance fields
.field private final documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

.field private final touchSelControl:Lde/telekom/epub/ui/controller/EpubTouchSelectionController;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/controller/EpubTouchSelectionController;Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->touchSelControl:Lde/telekom/epub/ui/controller/EpubTouchSelectionController;

    .line 31
    iput-object p2, p0, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    return-void
.end method


# virtual methods
.method public changeHighlightColor(I)V
    .locals 2

    .line 42
    iget-object v0, p0, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    iget-object v1, p0, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->touchSelControl:Lde/telekom/epub/ui/controller/EpubTouchSelectionController;

    invoke-virtual {v1}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->getCurrentMarkIndex()I

    move-result v1

    .line 43
    invoke-static {p1}, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->getById(I)Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->getHexColor()Ljava/lang/String;

    move-result-object p1

    .line 42
    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->changeHighlightColor(ILjava/lang/String;)V

    .line 44
    iget-object p1, p0, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {p1}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->computeTiles()V

    return-void
.end method

.method public final changeStateToEdit(Lde/telekom/epub/business/beans/BeanComment;)V
    .locals 1

    .line 55
    iget-object v0, p0, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->touchSelControl:Lde/telekom/epub/ui/controller/EpubTouchSelectionController;

    if-eqz v0, :cond_0

    .line 56
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->editState(Lde/telekom/epub/business/beans/BeanComment;)V

    :cond_0
    return-void
.end method

.method public deleteCurrentSelection()V
    .locals 0

    return-void
.end method

.method public deleteHighlight(Z)V
    .locals 3

    .line 62
    iget-object v0, p0, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->touchSelControl:Lde/telekom/epub/ui/controller/EpubTouchSelectionController;

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->getCurrentMarkIndex()I

    move-result v0

    if-eqz p1, :cond_0

    .line 64
    iget-object p1, p0, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->getHighlight(I)Lde/telekom/epub/business/beans/BeanComment;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 66
    iget-object v1, p0, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v2}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->updateHighlight(Lde/telekom/epub/business/beans/BeanComment;Z)V

    .line 69
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->removeHighlightRenderingOnly(I)V

    .line 71
    iget-object p1, p0, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {p1}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->computeTiles()V

    .line 73
    iget-object p1, p0, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->touchSelControl:Lde/telekom/epub/ui/controller/EpubTouchSelectionController;

    invoke-virtual {p1}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->releaseSelection()V

    return-void
.end method

.method public finishSelection()V
    .locals 1

    .line 85
    iget-object v0, p0, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->touchSelControl:Lde/telekom/epub/ui/controller/EpubTouchSelectionController;

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->hideSelectionIndicator()V

    return-void
.end method

.method public getHighlightedText(Z)Ljava/lang/String;
    .locals 3

    .line 90
    iget-object v0, p0, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    iget-object v1, p0, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->touchSelControl:Lde/telekom/epub/ui/controller/EpubTouchSelectionController;

    invoke-virtual {v1}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->getStartLoc()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->touchSelControl:Lde/telekom/epub/ui/controller/EpubTouchSelectionController;

    invoke-virtual {v2}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->getEndLoc()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->getHighlightedText(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)Ljava/lang/String;

    move-result-object v0

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 92
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->deleteHighlight(Z)V

    goto :goto_0

    .line 94
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->touchSelControl:Lde/telekom/epub/ui/controller/EpubTouchSelectionController;

    invoke-virtual {p1}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->releaseSelection()V

    :goto_0
    return-object v0
.end method

.method public getHighlightedText(Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight$GetSelectedTextAsyncListener;)V
    .locals 3

    .line 100
    iget-object v0, p0, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    iget-object v1, p0, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->touchSelControl:Lde/telekom/epub/ui/controller/EpubTouchSelectionController;

    invoke-virtual {v1}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->getStartLoc()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->touchSelControl:Lde/telekom/epub/ui/controller/EpubTouchSelectionController;

    invoke-virtual {v2}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->getEndLoc()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->getHighlightedText(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)Ljava/lang/String;

    move-result-object v0

    .line 101
    invoke-interface {p1, v0}, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight$GetSelectedTextAsyncListener;->onText(Ljava/lang/String;)V

    return-void
.end method

.method public saveCurrentSelection()V
    .locals 0

    return-void
.end method

.method public saveHighlight(Ljava/lang/String;I)V
    .locals 3

    .line 118
    iget-object v0, p0, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->touchSelControl:Lde/telekom/epub/ui/controller/EpubTouchSelectionController;

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->getState()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    .line 122
    iget-object v0, p0, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->touchSelControl:Lde/telekom/epub/ui/controller/EpubTouchSelectionController;

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->removeSelectionMarkerByNative()V

    .line 125
    iget-object v0, p0, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    iget-object v1, p0, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->touchSelControl:Lde/telekom/epub/ui/controller/EpubTouchSelectionController;

    invoke-virtual {v1}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->getStartLoc()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->touchSelControl:Lde/telekom/epub/ui/controller/EpubTouchSelectionController;

    invoke-virtual {v2}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->getEndLoc()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v2

    invoke-virtual {v0, v1, v2, p1, p2}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->addPersistentHighlight(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Ljava/lang/String;I)I

    .line 129
    iget-object p1, p0, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {p1}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->computeTiles()V

    goto :goto_0

    :cond_0
    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    .line 132
    iget-object v0, p0, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    iget-object v1, p0, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->touchSelControl:Lde/telekom/epub/ui/controller/EpubTouchSelectionController;

    invoke-virtual {v1}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->getCurrentMarkIndex()I

    move-result v1

    invoke-virtual {v0, v1, p1, p2}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->changePersistentHighlight(ILjava/lang/String;I)V

    .line 135
    iget-object p1, p0, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {p1}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->computeTiles()V

    .line 139
    :cond_1
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->touchSelControl:Lde/telekom/epub/ui/controller/EpubTouchSelectionController;

    invoke-virtual {p1}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->releaseSelection()V

    return-void
.end method
