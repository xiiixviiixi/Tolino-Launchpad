.class public abstract enum Lde/telekom/epub/ui/types/TextAlignType;
.super Ljava/lang/Enum;
.source "TextAlignType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/ui/types/TextAlignType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/ui/types/TextAlignType;

.field public static final enum CENTER:Lde/telekom/epub/ui/types/TextAlignType;

.field public static final enum JUSTIFY:Lde/telekom/epub/ui/types/TextAlignType;

.field public static final enum LEFT:Lde/telekom/epub/ui/types/TextAlignType;

.field public static final enum NONE:Lde/telekom/epub/ui/types/TextAlignType;

.field public static final enum RIGHT:Lde/telekom/epub/ui/types/TextAlignType;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 16
    new-instance v0, Lde/telekom/epub/ui/types/TextAlignType$1;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/ui/types/TextAlignType$1;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/types/TextAlignType;->NONE:Lde/telekom/epub/ui/types/TextAlignType;

    .line 33
    new-instance v0, Lde/telekom/epub/ui/types/TextAlignType$2;

    const-string v1, "JUSTIFY"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lde/telekom/epub/ui/types/TextAlignType$2;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/types/TextAlignType;->JUSTIFY:Lde/telekom/epub/ui/types/TextAlignType;

    .line 49
    new-instance v0, Lde/telekom/epub/ui/types/TextAlignType$3;

    const-string v1, "LEFT"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lde/telekom/epub/ui/types/TextAlignType$3;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/types/TextAlignType;->LEFT:Lde/telekom/epub/ui/types/TextAlignType;

    .line 65
    new-instance v0, Lde/telekom/epub/ui/types/TextAlignType$4;

    const-string v1, "RIGHT"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lde/telekom/epub/ui/types/TextAlignType$4;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/types/TextAlignType;->RIGHT:Lde/telekom/epub/ui/types/TextAlignType;

    .line 81
    new-instance v0, Lde/telekom/epub/ui/types/TextAlignType$5;

    const-string v1, "CENTER"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6}, Lde/telekom/epub/ui/types/TextAlignType$5;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/types/TextAlignType;->CENTER:Lde/telekom/epub/ui/types/TextAlignType;

    const/4 v1, 0x5

    new-array v1, v1, [Lde/telekom/epub/ui/types/TextAlignType;

    .line 10
    sget-object v7, Lde/telekom/epub/ui/types/TextAlignType;->NONE:Lde/telekom/epub/ui/types/TextAlignType;

    aput-object v7, v1, v2

    sget-object v2, Lde/telekom/epub/ui/types/TextAlignType;->JUSTIFY:Lde/telekom/epub/ui/types/TextAlignType;

    aput-object v2, v1, v3

    sget-object v2, Lde/telekom/epub/ui/types/TextAlignType;->LEFT:Lde/telekom/epub/ui/types/TextAlignType;

    aput-object v2, v1, v4

    sget-object v2, Lde/telekom/epub/ui/types/TextAlignType;->RIGHT:Lde/telekom/epub/ui/types/TextAlignType;

    aput-object v2, v1, v5

    aput-object v0, v1, v6

    sput-object v1, Lde/telekom/epub/ui/types/TextAlignType;->$VALUES:[Lde/telekom/epub/ui/types/TextAlignType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 10
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;ILde/telekom/epub/ui/types/TextAlignType$1;)V
    .locals 0

    .line 10
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/types/TextAlignType;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static fromString(Ljava/lang/String;)Lde/telekom/epub/ui/types/TextAlignType;
    .locals 1

    .line 95
    sget-object v0, Lde/telekom/epub/ui/types/TextAlignType;->CENTER:Lde/telekom/epub/ui/types/TextAlignType;

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/TextAlignType;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 96
    sget-object p0, Lde/telekom/epub/ui/types/TextAlignType;->CENTER:Lde/telekom/epub/ui/types/TextAlignType;

    return-object p0

    .line 97
    :cond_0
    sget-object v0, Lde/telekom/epub/ui/types/TextAlignType;->RIGHT:Lde/telekom/epub/ui/types/TextAlignType;

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/TextAlignType;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 98
    sget-object p0, Lde/telekom/epub/ui/types/TextAlignType;->RIGHT:Lde/telekom/epub/ui/types/TextAlignType;

    return-object p0

    .line 99
    :cond_1
    sget-object v0, Lde/telekom/epub/ui/types/TextAlignType;->JUSTIFY:Lde/telekom/epub/ui/types/TextAlignType;

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/TextAlignType;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 100
    sget-object p0, Lde/telekom/epub/ui/types/TextAlignType;->JUSTIFY:Lde/telekom/epub/ui/types/TextAlignType;

    return-object p0

    .line 101
    :cond_2
    sget-object v0, Lde/telekom/epub/ui/types/TextAlignType;->LEFT:Lde/telekom/epub/ui/types/TextAlignType;

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/TextAlignType;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 102
    sget-object p0, Lde/telekom/epub/ui/types/TextAlignType;->LEFT:Lde/telekom/epub/ui/types/TextAlignType;

    return-object p0

    .line 105
    :cond_3
    sget-object p0, Lde/telekom/epub/ui/types/TextAlignType;->NONE:Lde/telekom/epub/ui/types/TextAlignType;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/ui/types/TextAlignType;
    .locals 1

    .line 10
    const-class v0, Lde/telekom/epub/ui/types/TextAlignType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/ui/types/TextAlignType;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/ui/types/TextAlignType;
    .locals 1

    .line 10
    sget-object v0, Lde/telekom/epub/ui/types/TextAlignType;->$VALUES:[Lde/telekom/epub/ui/types/TextAlignType;

    invoke-virtual {v0}, [Lde/telekom/epub/ui/types/TextAlignType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/ui/types/TextAlignType;

    return-object v0
.end method


# virtual methods
.method public abstract getType()Ljava/lang/String;
.end method

.method public abstract toCss()Ljava/lang/String;
.end method
