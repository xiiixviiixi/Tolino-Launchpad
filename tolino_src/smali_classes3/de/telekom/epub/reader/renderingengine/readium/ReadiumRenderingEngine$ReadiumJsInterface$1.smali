.class Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface$1;
.super Ljava/lang/Object;
.source "ReadiumRenderingEngine.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->handleReadiumToBitmap()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;)V
    .locals 0

    .line 925
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface$1;->this$1:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 928
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface$1;->this$1:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;

    invoke-virtual {v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->handleReadiumToBitmap()V

    return-void
.end method
