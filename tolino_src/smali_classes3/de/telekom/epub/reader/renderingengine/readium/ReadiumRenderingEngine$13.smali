.class synthetic Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$13;
.super Ljava/lang/Object;
.source "ReadiumRenderingEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$de$telekom$epub$reader$renderingengine$readium$ReadiumRenderingEngine$PageDirection:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 856
    invoke-static {}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;->values()[Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$13;->$SwitchMap$de$telekom$epub$reader$renderingengine$readium$ReadiumRenderingEngine$PageDirection:[I

    :try_start_0
    sget-object v1, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;->FORWARDS:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;

    invoke-virtual {v1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$13;->$SwitchMap$de$telekom$epub$reader$renderingengine$readium$ReadiumRenderingEngine$PageDirection:[I

    sget-object v1, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;->BACKWARDS:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;

    invoke-virtual {v1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$13;->$SwitchMap$de$telekom$epub$reader$renderingengine$readium$ReadiumRenderingEngine$PageDirection:[I

    sget-object v1, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;->NONE:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;

    invoke-virtual {v1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    return-void
.end method
