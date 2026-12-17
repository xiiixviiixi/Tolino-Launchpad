.class Lde/telekom/epub/reader/ReaderPresenter$1;
.super Ljava/lang/Object;
.source "ReaderPresenter.java"

# interfaces
.implements Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/ReaderPresenter;->initLightGestureHandling()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/ReaderPresenter;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/ReaderPresenter;)V
    .locals 0

    .line 152
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$1;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public showLightSettings()V
    .locals 1

    .line 160
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$1;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {v0}, Lde/telekom/epub/reader/ReaderPresenter;->access$100(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/IContentLayerHandler;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/reader/IContentLayerHandler;->showLightSettings()V

    return-void
.end method

.method public toggleLight()V
    .locals 1

    .line 155
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$1;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {v0}, Lde/telekom/epub/reader/ReaderPresenter;->access$000(Lde/telekom/epub/reader/ReaderPresenter;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->toggleLightState(Landroid/content/Context;)Z

    return-void
.end method
