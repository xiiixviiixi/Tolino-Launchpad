.class Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$1;
.super Ljava/lang/Object;
.source "TolinoRenderingEngine.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEncryptionKeyAcquired;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->initialize(IILjava/lang/String;Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$LcpDecryptionHandler;Lde/telekom/epub/reader/model/Crypto;Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;Ljava/util/List;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$DogearHandler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)V
    .locals 0

    .line 181
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$1;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "got key: %s"

    .line 184
    invoke-static {p1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 185
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$1;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$000(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)V

    return-void
.end method

.method public failed()V
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "failed to accquire key"

    .line 190
    invoke-static {v1, v0}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method
