.class final enum Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;
.super Ljava/lang/Enum;
.source "ReadiumRenderingEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "PageDirection"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;

.field public static final enum BACKWARDS:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;

.field public static final enum FORWARDS:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;

.field public static final enum NONE:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 106
    new-instance v0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;

    const-string v1, "FORWARDS"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;->FORWARDS:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;

    new-instance v0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;

    const-string v1, "BACKWARDS"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;->BACKWARDS:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;

    new-instance v0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;

    const-string v1, "NONE"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;->NONE:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;

    const/4 v1, 0x3

    new-array v1, v1, [Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;

    sget-object v5, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;->FORWARDS:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;

    aput-object v5, v1, v2

    sget-object v2, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;->BACKWARDS:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;

    aput-object v2, v1, v3

    aput-object v0, v1, v4

    sput-object v1, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;->$VALUES:[Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 106
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;
    .locals 1

    .line 106
    const-class v0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;
    .locals 1

    .line 106
    sget-object v0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;->$VALUES:[Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;

    invoke-virtual {v0}, [Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;

    return-object v0
.end method
