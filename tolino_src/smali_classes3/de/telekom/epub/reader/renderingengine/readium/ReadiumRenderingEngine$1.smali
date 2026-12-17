.class Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$1;
.super Ljava/lang/Object;
.source "ReadiumRenderingEngine.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/IRenderingEngine$ViewingSettingsHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->getViewingSettingsHandler()Lde/telekom/epub/reader/renderingengine/IRenderingEngine$ViewingSettingsHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)V
    .locals 0

    .line 172
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$1;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getViewingConfig()Lde/telekom/epub/reader/model/ViewingConfig;
    .locals 1

    .line 187
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$1;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$100(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v0

    return-object v0
.end method

.method public updateViewerSettings(Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V
    .locals 1

    .line 175
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$1;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v0, p1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$000(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;Lde/telekom/epub/reader/model/ViewingConfig;)V

    .line 176
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$1;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v0, p1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$102(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;Lde/telekom/epub/reader/model/ViewingConfig;)Lde/telekom/epub/reader/model/ViewingConfig;

    .line 177
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$1;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$200(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;

    move-result-object p1

    invoke-virtual {p1, p2}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->setOnPageRendered(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    .line 178
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$1;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$300(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)V

    .line 179
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$1;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$100(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getTextAlign()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    iget-object p2, p2, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->value:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 180
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$1;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$400(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)V

    .line 182
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$1;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$600(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    move-result-object p1

    iget-object p2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$1;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-virtual {p0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$1;->getViewingConfig()Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v0

    invoke-static {p2, v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$500(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;Lde/telekom/epub/reader/model/ViewingConfig;)Lorg/readium/sdk/android/launcher/model/ViewerSettings;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;->updateSettings(Lorg/readium/sdk/android/launcher/model/ViewerSettings;)V

    return-void
.end method
