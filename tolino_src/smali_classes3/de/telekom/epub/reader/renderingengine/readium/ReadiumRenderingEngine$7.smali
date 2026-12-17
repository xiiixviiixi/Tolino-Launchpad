.class Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$7;
.super Ljava/lang/Object;
.source "ReadiumRenderingEngine.java"

# interfaces
.implements Lorg/readium/sdk/android/SdkErrorHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->initPackage(Ljava/lang/String;)Z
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

    .line 457
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$7;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleSdkError(Ljava/lang/String;Z)Z
    .locals 0

    const-string p2, "ReadiumSdkError"

    .line 460
    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x1

    return p1
.end method
