.class public Lde/telekom/epub/reader/ReaderPresenter$MenuInterface;
.super Ljava/lang/Object;
.source "ReaderPresenter.java"

# interfaces
.implements Lde/telekom/epub/reader/menu/IMenuPresenter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/ReaderPresenter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MenuInterface"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/ReaderPresenter;


# direct methods
.method public constructor <init>(Lde/telekom/epub/reader/ReaderPresenter;)V
    .locals 0

    .line 1141
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$MenuInterface;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public closeReader()V
    .locals 2

    .line 1164
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$MenuInterface;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/reader/ReaderPresenter;->access$1702(Lde/telekom/epub/reader/ReaderPresenter;Z)Z

    .line 1165
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$MenuInterface;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-virtual {v0}, Lde/telekom/epub/reader/ReaderPresenter;->handleFinish()V

    return-void
.end method

.method public onFontSizeChanged(F)V
    .locals 1

    .line 1157
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$MenuInterface;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {v0}, Lde/telekom/epub/reader/ReaderPresenter;->access$600(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->getViewingSettingsHandler()Lde/telekom/epub/reader/renderingengine/IRenderingEngine$ViewingSettingsHandler;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine$ViewingSettingsHandler;->getViewingConfig()Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v0

    .line 1158
    invoke-virtual {v0, p1}, Lde/telekom/epub/reader/model/ViewingConfig;->setFontSize(F)V

    .line 1159
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$MenuInterface;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/ReaderPresenter;->handleOnNewRenderingConfig(Lde/telekom/epub/reader/model/ViewingConfig;)V

    return-void
.end method

.method public onJumpToPage(I)V
    .locals 1

    .line 1145
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$MenuInterface;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {v0}, Lde/telekom/epub/reader/ReaderPresenter;->access$700(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1146
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$MenuInterface;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {v0}, Lde/telekom/epub/reader/ReaderPresenter;->access$700(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->requestJumpToPage(I)V

    :cond_0
    return-void
.end method

.method public onViewingConfigChanged(Lde/telekom/epub/reader/model/ViewingConfig;)V
    .locals 1

    .line 1152
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$MenuInterface;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-virtual {v0, p1}, Lde/telekom/epub/reader/ReaderPresenter;->handleOnNewRenderingConfig(Lde/telekom/epub/reader/model/ViewingConfig;)V

    return-void
.end method

.method public showLightDialog()V
    .locals 1

    .line 1170
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$MenuInterface;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-virtual {v0}, Lde/telekom/epub/reader/ReaderPresenter;->showInBookLightDialog()V

    return-void
.end method
