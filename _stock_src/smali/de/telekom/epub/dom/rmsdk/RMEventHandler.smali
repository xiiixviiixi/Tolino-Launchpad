.class public Lde/telekom/epub/dom/rmsdk/RMEventHandler;
.super Ljava/lang/Object;
.source "RMEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMRenderEventListener;,
        Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMMouseLocationInfo;,
        Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMErrorEventListener;,
        Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMDRMWorkflowListener;,
        Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMDocumentEventListener;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final mDRMWorkflowListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMDRMWorkflowListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mDocumentEventListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMDocumentEventListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mErrorEventListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMErrorEventListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mRenderEventListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMRenderEventListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 163
    const-class v0, Lde/telekom/epub/dom/rmsdk/RMEventHandler;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/dom/rmsdk/RMEventHandler;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 164
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMEventHandler;->mErrorEventListeners:Ljava/util/ArrayList;

    .line 165
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMEventHandler;->mRenderEventListeners:Ljava/util/ArrayList;

    .line 166
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMEventHandler;->mDocumentEventListeners:Ljava/util/ArrayList;

    .line 167
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMEventHandler;->mDRMWorkflowListeners:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public addDRMWorkflowListener(Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMDRMWorkflowListener;)V
    .locals 1

    .line 176
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMEventHandler;->mDRMWorkflowListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addDocumentEventListener(Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMDocumentEventListener;)V
    .locals 1

    .line 171
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMEventHandler;->mDocumentEventListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addErrorEventListener(Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMErrorEventListener;)V
    .locals 1

    .line 181
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMEventHandler;->mErrorEventListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addRenderEventListener(Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMRenderEventListener;)V
    .locals 1

    .line 186
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMEventHandler;->mRenderEventListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public dispatchDocumentWrittenWithLicense(Ljava/lang/String;)V
    .locals 2

    .line 191
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMEventHandler;->mDRMWorkflowListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMDRMWorkflowListener;

    if-eqz v1, :cond_0

    .line 193
    invoke-interface {v1, p1}, Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMDRMWorkflowListener;->onWorkflowDocumentWritten(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public dispatchErrorEvent(Ljava/lang/String;)V
    .locals 2

    .line 206
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMEventHandler;->mErrorEventListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMErrorEventListener;

    if-eqz v1, :cond_0

    .line 208
    invoke-interface {v1, p1}, Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMErrorEventListener;->onErrorOccured(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public dispatchInternalNav()V
    .locals 2

    .line 218
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMEventHandler;->mRenderEventListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMRenderEventListener;

    if-eqz v1, :cond_0

    .line 220
    invoke-interface {v1}, Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMRenderEventListener;->onInternalNavigation()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public dispatchLoadingState(I)V
    .locals 2

    .line 232
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMEventHandler;->mDocumentEventListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMDocumentEventListener;

    if-eqz v1, :cond_0

    .line 234
    invoke-interface {v1, p1}, Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMDocumentEventListener;->onLoadingStateChanged(I)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public dispatchMouseLocationInfo(ILjava/lang/String;Ljava/lang/String;II)V
    .locals 1

    .line 258
    new-instance v0, Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMMouseLocationInfo;

    invoke-direct {v0}, Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMMouseLocationInfo;-><init>()V

    .line 259
    iput p1, v0, Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMMouseLocationInfo;->pointerType:I

    .line 260
    iput-object p2, v0, Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMMouseLocationInfo;->url:Ljava/lang/String;

    .line 261
    iput-object p3, v0, Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMMouseLocationInfo;->target:Ljava/lang/String;

    .line 262
    iput p4, v0, Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMMouseLocationInfo;->highlightType:I

    .line 263
    iput p5, v0, Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMMouseLocationInfo;->highlightIndex:I

    .line 265
    iget-object p1, p0, Lde/telekom/epub/dom/rmsdk/RMEventHandler;->mRenderEventListeners:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMRenderEventListener;

    if-eqz p2, :cond_0

    .line 267
    invoke-interface {p2, v0}, Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMRenderEventListener;->onMouseLocationInfo(Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMMouseLocationInfo;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public dispatchNavToUrl(Ljava/lang/String;)V
    .locals 2

    .line 274
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMEventHandler;->mRenderEventListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMRenderEventListener;

    if-eqz v1, :cond_0

    .line 276
    invoke-interface {v1, p1}, Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMRenderEventListener;->onNavigateToUrl(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public dispatchRepaint()V
    .locals 2

    .line 283
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMEventHandler;->mRenderEventListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMRenderEventListener;

    if-eqz v1, :cond_0

    .line 285
    invoke-interface {v1}, Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMRenderEventListener;->onRequestRepaint()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public dispatchWorkflowDone(Ljava/lang/String;Z)V
    .locals 2

    .line 292
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMEventHandler;->mDRMWorkflowListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMDRMWorkflowListener;

    if-eqz v1, :cond_0

    .line 294
    invoke-interface {v1, p1, p2}, Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMDRMWorkflowListener;->onWorkflowDone(Ljava/lang/String;Z)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public dispatchWorkflowError(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 301
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMEventHandler;->mDRMWorkflowListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMDRMWorkflowListener;

    if-eqz v1, :cond_0

    .line 303
    invoke-interface {v1, p1, p2}, Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMDRMWorkflowListener;->onWorkflowError(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public dispatchWorkflowFollowUpURL(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 310
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMEventHandler;->mDRMWorkflowListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMDRMWorkflowListener;

    if-eqz v1, :cond_0

    .line 312
    invoke-interface {v1, p1, p2}, Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMDRMWorkflowListener;->onWorkflowFollowUpURL(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public dispatchWorkflowProgress(Ljava/lang/String;Ljava/lang/String;D)V
    .locals 2

    .line 319
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMEventHandler;->mDRMWorkflowListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMDRMWorkflowListener;

    if-eqz v1, :cond_0

    .line 321
    invoke-interface {v1, p1, p2, p3, p4}, Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMDRMWorkflowListener;->onWorkflowProgress(Ljava/lang/String;Ljava/lang/String;D)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public removeDRMWorkflowListener(Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMDRMWorkflowListener;)V
    .locals 1

    .line 333
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMEventHandler;->mDRMWorkflowListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public removeDocumentEventListener(Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMDocumentEventListener;)V
    .locals 1

    .line 328
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMEventHandler;->mDocumentEventListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public removeErrorEventListener(Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMErrorEventListener;)V
    .locals 1

    .line 338
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMEventHandler;->mErrorEventListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public removeRenderEventListener(Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMRenderEventListener;)V
    .locals 1

    .line 343
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMEventHandler;->mRenderEventListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method
