.class Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$4;
.super Ljava/lang/Object;
.source "TolinoRenderingEngine.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->getDecryptor()Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt;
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

    .line 334
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$4;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public decrypt([BLjava/lang/String;)[B
    .locals 3

    .line 338
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$4;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    iget-object v0, v0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->koboDrmDecryptionHandler:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$KoboDrmDecryptionHandler;

    invoke-interface {v0, p2}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine$KoboDrmDecryptionHandler;->getEncryptionKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 340
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p2, v0, v1

    const-string p2, "No key found for %s"

    .line 341
    invoke-static {p2, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p1

    .line 344
    :cond_0
    iget-object p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$4;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    iget-object p2, p2, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->koboDrmDecryptionHandler:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$KoboDrmDecryptionHandler;

    invoke-interface {p2, p1, v0}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine$KoboDrmDecryptionHandler;->getDecryptedFile([BLjava/lang/String;)[B

    move-result-object p1

    return-object p1

    :cond_1
    new-array p2, v1, [Ljava/lang/Object;

    const-string v0, "No keys found to decrypt kobo drm content, something went wrong."

    .line 347
    invoke-static {v0, p2}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p1
.end method
