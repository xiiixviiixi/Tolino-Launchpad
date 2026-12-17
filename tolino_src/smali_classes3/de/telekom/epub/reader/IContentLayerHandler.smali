.class public interface abstract Lde/telekom/epub/reader/IContentLayerHandler;
.super Ljava/lang/Object;
.source "IContentLayerHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/reader/IContentLayerHandler$RotatableView;
    }
.end annotation


# virtual methods
.method public abstract endActivity()V
.end method

.method public abstract finishWithError(Ljava/lang/String;)V
.end method

.method public abstract getContentView()Landroid/view/View;
.end method

.method public abstract hideRecommendations()V
.end method

.method public abstract initAutomaticRotation()V
.end method

.method public abstract initContentArea()V
.end method

.method public abstract initMenuView(Lde/telekom/epub/reader/model/DocumentInfo;Ljava/util/List;Lde/telekom/epub/reader/menu/IMenuPresenter;Z)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/reader/model/DocumentInfo;",
            "Ljava/util/List<",
            "Lde/telekom/epub/reader/menu/ChapterItem;",
            ">;",
            "Lde/telekom/epub/reader/menu/IMenuPresenter;",
            "Z)V"
        }
    .end annotation
.end method

.method public abstract initTouchArea()V
.end method

.method public abstract onToggleMenu(ILde/telekom/epub/reader/model/ViewingConfig;)V
.end method

.method public abstract onUpdateContentLayer(Landroid/graphics/Bitmap;Ljava/lang/String;)V
.end method

.method public abstract recosShown()Z
.end method

.method public abstract showDialog(Landroid/app/Dialog;)V
.end method

.method public abstract showLightSettings()V
.end method

.method public abstract showRecommendations(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/reader/model/Recommendation;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation
.end method

.method public abstract unInitAutomaticRotation()V
.end method

.method public abstract updateMenuUI(Ljava/util/List;I)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/reader/menu/ChapterItem;",
            ">;I)V"
        }
    .end annotation
.end method

.method public abstract updateMenuViewingConfig(Lde/telekom/epub/reader/model/ViewingConfig;)V
.end method
