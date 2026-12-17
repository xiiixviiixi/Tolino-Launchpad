.class public final Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt$DefaultImpls;
.super Ljava/lang/Object;
.source "TolinoEngineServer.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DefaultImpls"
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# direct methods
.method public static synthetic decrypt$default(Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt;[BLjava/lang/String;ILjava/lang/Object;)[B
    .locals 0

    if-nez p4, :cond_1

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 408
    :cond_0
    invoke-interface {p0, p1, p2}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt;->decrypt([BLjava/lang/String;)[B

    move-result-object p0

    return-object p0

    :cond_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: decrypt"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
