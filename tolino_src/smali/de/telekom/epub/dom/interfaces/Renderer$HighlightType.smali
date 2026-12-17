.class public final enum Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;
.super Ljava/lang/Enum;
.source "Renderer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/dom/interfaces/Renderer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "HighlightType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;

.field public static final enum HT_ACTIVE:Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;

.field public static final enum HT_ANNOTATION:Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;

.field public static final enum HT_NONE:Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;

.field public static final enum HT_SELECTION:Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;


# instance fields
.field private final type:I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 28
    new-instance v0, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;

    const-string v1, "HT_NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;->HT_NONE:Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;

    .line 32
    new-instance v0, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;

    const-string v1, "HT_SELECTION"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3, v3}, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;->HT_SELECTION:Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;

    .line 36
    new-instance v0, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;

    const-string v1, "HT_ACTIVE"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4, v4}, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;->HT_ACTIVE:Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;

    .line 40
    new-instance v0, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;

    const-string v1, "HT_ANNOTATION"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5, v5}, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;->HT_ANNOTATION:Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;

    const/4 v1, 0x4

    new-array v1, v1, [Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;

    .line 23
    sget-object v6, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;->HT_NONE:Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;

    aput-object v6, v1, v2

    sget-object v2, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;->HT_SELECTION:Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;

    aput-object v2, v1, v3

    sget-object v2, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;->HT_ACTIVE:Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;

    aput-object v2, v1, v4

    aput-object v0, v1, v5

    sput-object v1, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;->$VALUES:[Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 51
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 52
    iput p3, p0, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;->type:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;
    .locals 1

    .line 23
    const-class v0, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;
    .locals 1

    .line 23
    sget-object v0, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;->$VALUES:[Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;

    invoke-virtual {v0}, [Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;

    return-object v0
.end method


# virtual methods
.method public final getType()I
    .locals 1

    .line 62
    iget v0, p0, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;->type:I

    return v0
.end method
