.class Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$4;
.super Ljava/lang/Object;
.source "ReadiumRenderingEngine.java"

# interfaces
.implements Lorg/readium/sdk/android/SdkErrorHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->initEncryptionHandling(Lde/telekom/epub/reader/model/EncryptionType;)V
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

    .line 259
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$4;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleSdkError(Ljava/lang/String;Z)Z
    .locals 0

    const-string p2, "ReadiumSdkError1"

    .line 262
    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 263
    iget-object p2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$4;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {p2}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$1300(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;

    move-result-object p2

    invoke-interface {p2, p1}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;->onFailedContentOpening(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method
