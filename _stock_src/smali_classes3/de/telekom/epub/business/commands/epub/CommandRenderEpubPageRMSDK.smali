.class public Lde/telekom/epub/business/commands/epub/CommandRenderEpubPageRMSDK;
.super Ljava/lang/Object;
.source "CommandRenderEpubPageRMSDK.java"

# interfaces
.implements Lde/telekom/epub/business/commands/Command;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lde/telekom/epub/business/commands/Command<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final document:Lde/telekom/epub/dom/interfaces/Document;

.field private final renderer:Lde/telekom/epub/dom/interfaces/Renderer;

.field private target:[I

.field private final tile:Lde/telekom/epub/dom/Tile;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 21
    const-class v0, Lde/telekom/epub/business/commands/epub/CommandRenderEpubPageRMSDK;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/commands/epub/CommandRenderEpubPageRMSDK;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>([ILde/telekom/epub/dom/interfaces/Renderer;Lde/telekom/epub/dom/interfaces/Document;Lde/telekom/epub/dom/Tile;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p2, :cond_2

    if-eqz p4, :cond_2

    if-nez p1, :cond_0

    .line 51
    sget-object p1, Lde/telekom/epub/business/commands/epub/CommandRenderEpubPageRMSDK;->LOG_TAG:Ljava/lang/String;

    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "rendertarget is null... allocating new one"

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Lde/telekom/epub/dom/Tile;->getWidth()I

    move-result v0

    invoke-virtual {p4}, Lde/telekom/epub/dom/Tile;->getHeight()I

    move-result v1

    mul-int v0, v0, v1

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    invoke-static {p1, p5}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 52
    invoke-virtual {p4}, Lde/telekom/epub/dom/Tile;->getWidth()I

    move-result p1

    invoke-virtual {p4}, Lde/telekom/epub/dom/Tile;->getHeight()I

    move-result p5

    mul-int p1, p1, p5

    new-array p1, p1, [I

    goto :goto_0

    .line 53
    :cond_0
    array-length p5, p1

    invoke-virtual {p4}, Lde/telekom/epub/dom/Tile;->getWidth()I

    move-result v0

    invoke-virtual {p4}, Lde/telekom/epub/dom/Tile;->getHeight()I

    move-result v1

    mul-int v0, v0, v1

    if-gt p5, v0, :cond_1

    .line 54
    sget-object p5, Lde/telekom/epub/business/commands/epub/CommandRenderEpubPageRMSDK;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "rendertarget has wrong dimension ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "), allocating new one: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    invoke-virtual {p4}, Lde/telekom/epub/dom/Tile;->getWidth()I

    move-result p1

    invoke-virtual {p4}, Lde/telekom/epub/dom/Tile;->getHeight()I

    move-result v1

    mul-int p1, p1, v1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 54
    invoke-static {p5, p1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 56
    invoke-virtual {p4}, Lde/telekom/epub/dom/Tile;->getWidth()I

    move-result p1

    invoke-virtual {p4}, Lde/telekom/epub/dom/Tile;->getHeight()I

    move-result p5

    mul-int p1, p1, p5

    new-array p1, p1, [I

    .line 58
    :cond_1
    :goto_0
    iput-object p1, p0, Lde/telekom/epub/business/commands/epub/CommandRenderEpubPageRMSDK;->target:[I

    .line 59
    iput-object p2, p0, Lde/telekom/epub/business/commands/epub/CommandRenderEpubPageRMSDK;->renderer:Lde/telekom/epub/dom/interfaces/Renderer;

    .line 60
    iput-object p3, p0, Lde/telekom/epub/business/commands/epub/CommandRenderEpubPageRMSDK;->document:Lde/telekom/epub/dom/interfaces/Document;

    .line 61
    iput-object p4, p0, Lde/telekom/epub/business/commands/epub/CommandRenderEpubPageRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    return-void

    .line 48
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Renderer and tile must not be null!"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public bridge synthetic executeCommand()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    .line 19
    invoke-virtual {p0}, Lde/telekom/epub/business/commands/epub/CommandRenderEpubPageRMSDK;->executeCommand()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method public executeCommand()Ljava/lang/Void;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    .line 81
    iget-object v0, p0, Lde/telekom/epub/business/commands/epub/CommandRenderEpubPageRMSDK;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->isOpen()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 88
    :cond_0
    iget-object v2, p0, Lde/telekom/epub/business/commands/epub/CommandRenderEpubPageRMSDK;->renderer:Lde/telekom/epub/dom/interfaces/Renderer;

    iget-object v3, p0, Lde/telekom/epub/business/commands/epub/CommandRenderEpubPageRMSDK;->target:[I

    iget-object v0, p0, Lde/telekom/epub/business/commands/epub/CommandRenderEpubPageRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v0}, Lde/telekom/epub/dom/Tile;->getZoom()I

    move-result v4

    iget-object v0, p0, Lde/telekom/epub/business/commands/epub/CommandRenderEpubPageRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v0}, Lde/telekom/epub/dom/Tile;->getX()I

    move-result v5

    iget-object v0, p0, Lde/telekom/epub/business/commands/epub/CommandRenderEpubPageRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v0}, Lde/telekom/epub/dom/Tile;->getY()I

    move-result v6

    iget-object v0, p0, Lde/telekom/epub/business/commands/epub/CommandRenderEpubPageRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v0}, Lde/telekom/epub/dom/Tile;->getWidth()I

    move-result v7

    iget-object v0, p0, Lde/telekom/epub/business/commands/epub/CommandRenderEpubPageRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v0}, Lde/telekom/epub/dom/Tile;->getHeight()I

    move-result v8

    iget-object v0, p0, Lde/telekom/epub/business/commands/epub/CommandRenderEpubPageRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    .line 89
    invoke-virtual {v0}, Lde/telekom/epub/dom/Tile;->isGrayScale()Z

    move-result v9

    .line 88
    invoke-interface/range {v2 .. v9}, Lde/telekom/epub/dom/interfaces/Renderer;->renderTarget([IIIIIIZ)[I

    .line 95
    iget-object v0, p0, Lde/telekom/epub/business/commands/epub/CommandRenderEpubPageRMSDK;->target:[I

    if-eqz v0, :cond_1

    return-object v1

    .line 96
    :cond_1
    new-instance v0, Lde/telekom/epub/business/exceptions/BackendException;

    new-instance v1, Lde/telekom/epub/dom/RenderException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Couldn\'t render page "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lde/telekom/epub/business/commands/epub/CommandRenderEpubPageRMSDK;->tile:Lde/telekom/epub/dom/Tile;

    invoke-virtual {v3}, Lde/telekom/epub/dom/Tile;->getPage()D

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lde/telekom/epub/dom/RenderException;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method
