.class public abstract enum Lde/telekom/epub/ui/types/LineHeightMultiplier;
.super Ljava/lang/Enum;
.source "LineHeightMultiplier.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/ui/types/LineHeightMultiplier;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/ui/types/LineHeightMultiplier;

.field public static final enum L:Lde/telekom/epub/ui/types/LineHeightMultiplier;

.field public static final enum M:Lde/telekom/epub/ui/types/LineHeightMultiplier;

.field public static final enum NONE:Lde/telekom/epub/ui/types/LineHeightMultiplier;

.field public static final enum S:Lde/telekom/epub/ui/types/LineHeightMultiplier;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 14
    new-instance v0, Lde/telekom/epub/ui/types/LineHeightMultiplier$1;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/ui/types/LineHeightMultiplier$1;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/types/LineHeightMultiplier;->NONE:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    .line 26
    new-instance v0, Lde/telekom/epub/ui/types/LineHeightMultiplier$2;

    const-string v1, "S"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lde/telekom/epub/ui/types/LineHeightMultiplier$2;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/types/LineHeightMultiplier;->S:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    .line 37
    new-instance v0, Lde/telekom/epub/ui/types/LineHeightMultiplier$3;

    const-string v1, "M"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lde/telekom/epub/ui/types/LineHeightMultiplier$3;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/types/LineHeightMultiplier;->M:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    .line 48
    new-instance v0, Lde/telekom/epub/ui/types/LineHeightMultiplier$4;

    const-string v1, "L"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lde/telekom/epub/ui/types/LineHeightMultiplier$4;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/types/LineHeightMultiplier;->L:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    const/4 v1, 0x4

    new-array v1, v1, [Lde/telekom/epub/ui/types/LineHeightMultiplier;

    .line 9
    sget-object v6, Lde/telekom/epub/ui/types/LineHeightMultiplier;->NONE:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    aput-object v6, v1, v2

    sget-object v2, Lde/telekom/epub/ui/types/LineHeightMultiplier;->S:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    aput-object v2, v1, v3

    sget-object v2, Lde/telekom/epub/ui/types/LineHeightMultiplier;->M:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    aput-object v2, v1, v4

    aput-object v0, v1, v5

    sput-object v1, Lde/telekom/epub/ui/types/LineHeightMultiplier;->$VALUES:[Lde/telekom/epub/ui/types/LineHeightMultiplier;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 9
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;ILde/telekom/epub/ui/types/LineHeightMultiplier$1;)V
    .locals 0

    .line 9
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/types/LineHeightMultiplier;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static fromValue(F)Lde/telekom/epub/ui/types/LineHeightMultiplier;
    .locals 1

    .line 57
    sget-object v0, Lde/telekom/epub/ui/types/LineHeightMultiplier;->S:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/LineHeightMultiplier;->toValue()F

    move-result v0

    cmpl-float v0, p0, v0

    if-nez v0, :cond_0

    .line 58
    sget-object p0, Lde/telekom/epub/ui/types/LineHeightMultiplier;->S:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    return-object p0

    .line 59
    :cond_0
    sget-object v0, Lde/telekom/epub/ui/types/LineHeightMultiplier;->M:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/LineHeightMultiplier;->toValue()F

    move-result v0

    cmpl-float v0, p0, v0

    if-nez v0, :cond_1

    .line 60
    sget-object p0, Lde/telekom/epub/ui/types/LineHeightMultiplier;->M:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    return-object p0

    .line 61
    :cond_1
    sget-object v0, Lde/telekom/epub/ui/types/LineHeightMultiplier;->L:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/LineHeightMultiplier;->toValue()F

    move-result v0

    cmpl-float p0, p0, v0

    if-nez p0, :cond_2

    .line 62
    sget-object p0, Lde/telekom/epub/ui/types/LineHeightMultiplier;->L:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    return-object p0

    .line 64
    :cond_2
    sget-object p0, Lde/telekom/epub/ui/types/LineHeightMultiplier;->NONE:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/ui/types/LineHeightMultiplier;
    .locals 1

    .line 9
    const-class v0, Lde/telekom/epub/ui/types/LineHeightMultiplier;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/ui/types/LineHeightMultiplier;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/ui/types/LineHeightMultiplier;
    .locals 1

    .line 9
    sget-object v0, Lde/telekom/epub/ui/types/LineHeightMultiplier;->$VALUES:[Lde/telekom/epub/ui/types/LineHeightMultiplier;

    invoke-virtual {v0}, [Lde/telekom/epub/ui/types/LineHeightMultiplier;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/ui/types/LineHeightMultiplier;

    return-object v0
.end method


# virtual methods
.method public abstract toValue()F
.end method
