.class public abstract enum Lde/telekom/epub/ui/types/FrameSizeType;
.super Ljava/lang/Enum;
.source "FrameSizeType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/ui/types/FrameSizeType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/ui/types/FrameSizeType;

.field public static final enum L:Lde/telekom/epub/ui/types/FrameSizeType;

.field public static final enum M:Lde/telekom/epub/ui/types/FrameSizeType;

.field public static final enum NONE:Lde/telekom/epub/ui/types/FrameSizeType;

.field public static final enum S:Lde/telekom/epub/ui/types/FrameSizeType;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 19
    new-instance v0, Lde/telekom/epub/ui/types/FrameSizeType$1;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/ui/types/FrameSizeType$1;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/types/FrameSizeType;->NONE:Lde/telekom/epub/ui/types/FrameSizeType;

    .line 42
    new-instance v0, Lde/telekom/epub/ui/types/FrameSizeType$2;

    const-string v1, "S"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lde/telekom/epub/ui/types/FrameSizeType$2;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/types/FrameSizeType;->S:Lde/telekom/epub/ui/types/FrameSizeType;

    .line 65
    new-instance v0, Lde/telekom/epub/ui/types/FrameSizeType$3;

    const-string v1, "M"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lde/telekom/epub/ui/types/FrameSizeType$3;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/types/FrameSizeType;->M:Lde/telekom/epub/ui/types/FrameSizeType;

    .line 100
    new-instance v0, Lde/telekom/epub/ui/types/FrameSizeType$4;

    const-string v1, "L"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lde/telekom/epub/ui/types/FrameSizeType$4;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/types/FrameSizeType;->L:Lde/telekom/epub/ui/types/FrameSizeType;

    const/4 v1, 0x4

    new-array v1, v1, [Lde/telekom/epub/ui/types/FrameSizeType;

    .line 14
    sget-object v6, Lde/telekom/epub/ui/types/FrameSizeType;->NONE:Lde/telekom/epub/ui/types/FrameSizeType;

    aput-object v6, v1, v2

    sget-object v2, Lde/telekom/epub/ui/types/FrameSizeType;->S:Lde/telekom/epub/ui/types/FrameSizeType;

    aput-object v2, v1, v3

    sget-object v2, Lde/telekom/epub/ui/types/FrameSizeType;->M:Lde/telekom/epub/ui/types/FrameSizeType;

    aput-object v2, v1, v4

    aput-object v0, v1, v5

    sput-object v1, Lde/telekom/epub/ui/types/FrameSizeType;->$VALUES:[Lde/telekom/epub/ui/types/FrameSizeType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 14
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;ILde/telekom/epub/ui/types/FrameSizeType$1;)V
    .locals 0

    .line 14
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/types/FrameSizeType;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static fromDp(I)Lde/telekom/epub/ui/types/FrameSizeType;
    .locals 1

    .line 133
    sget-object v0, Lde/telekom/epub/ui/types/FrameSizeType;->S:Lde/telekom/epub/ui/types/FrameSizeType;

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FrameSizeType;->toDp()I

    move-result v0

    if-ne p0, v0, :cond_0

    .line 134
    sget-object p0, Lde/telekom/epub/ui/types/FrameSizeType;->S:Lde/telekom/epub/ui/types/FrameSizeType;

    return-object p0

    .line 135
    :cond_0
    sget-object v0, Lde/telekom/epub/ui/types/FrameSizeType;->M:Lde/telekom/epub/ui/types/FrameSizeType;

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FrameSizeType;->toDp()I

    move-result v0

    if-ne p0, v0, :cond_1

    .line 136
    sget-object p0, Lde/telekom/epub/ui/types/FrameSizeType;->M:Lde/telekom/epub/ui/types/FrameSizeType;

    return-object p0

    .line 137
    :cond_1
    sget-object v0, Lde/telekom/epub/ui/types/FrameSizeType;->L:Lde/telekom/epub/ui/types/FrameSizeType;

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FrameSizeType;->toDp()I

    move-result v0

    if-ne p0, v0, :cond_2

    .line 138
    sget-object p0, Lde/telekom/epub/ui/types/FrameSizeType;->L:Lde/telekom/epub/ui/types/FrameSizeType;

    return-object p0

    .line 140
    :cond_2
    sget-object p0, Lde/telekom/epub/ui/types/FrameSizeType;->NONE:Lde/telekom/epub/ui/types/FrameSizeType;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/ui/types/FrameSizeType;
    .locals 1

    .line 14
    const-class v0, Lde/telekom/epub/ui/types/FrameSizeType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/ui/types/FrameSizeType;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/ui/types/FrameSizeType;
    .locals 1

    .line 14
    sget-object v0, Lde/telekom/epub/ui/types/FrameSizeType;->$VALUES:[Lde/telekom/epub/ui/types/FrameSizeType;

    invoke-virtual {v0}, [Lde/telekom/epub/ui/types/FrameSizeType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/ui/types/FrameSizeType;

    return-object v0
.end method


# virtual methods
.method public abstract toCss()Ljava/lang/String;
.end method

.method public abstract toDp()I
.end method

.method public abstract toPixel()I
.end method
