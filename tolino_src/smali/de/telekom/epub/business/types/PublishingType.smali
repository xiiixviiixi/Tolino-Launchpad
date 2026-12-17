.class public final enum Lde/telekom/epub/business/types/PublishingType;
.super Ljava/lang/Enum;
.source "PublishingType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/business/types/PublishingType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/business/types/PublishingType;

.field public static final enum BOOK:Lde/telekom/epub/business/types/PublishingType;

.field public static final enum EDATA:Lde/telekom/epub/business/types/PublishingType;

.field public static final enum EXTRACT:Lde/telekom/epub/business/types/PublishingType;

.field public static final enum MAGAZINE:Lde/telekom/epub/business/types/PublishingType;

.field public static final enum NEWSPAPER:Lde/telekom/epub/business/types/PublishingType;


# instance fields
.field private final intValue:I


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 5
    new-instance v0, Lde/telekom/epub/business/types/PublishingType;

    const-string v1, "EDATA"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lde/telekom/epub/business/types/PublishingType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/business/types/PublishingType;->EDATA:Lde/telekom/epub/business/types/PublishingType;

    new-instance v0, Lde/telekom/epub/business/types/PublishingType;

    const-string v1, "NEWSPAPER"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3, v3}, Lde/telekom/epub/business/types/PublishingType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/business/types/PublishingType;->NEWSPAPER:Lde/telekom/epub/business/types/PublishingType;

    new-instance v0, Lde/telekom/epub/business/types/PublishingType;

    const-string v1, "MAGAZINE"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4, v4}, Lde/telekom/epub/business/types/PublishingType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/business/types/PublishingType;->MAGAZINE:Lde/telekom/epub/business/types/PublishingType;

    new-instance v0, Lde/telekom/epub/business/types/PublishingType;

    const-string v1, "BOOK"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5, v5}, Lde/telekom/epub/business/types/PublishingType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/business/types/PublishingType;->BOOK:Lde/telekom/epub/business/types/PublishingType;

    new-instance v0, Lde/telekom/epub/business/types/PublishingType;

    const-string v1, "EXTRACT"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6, v6}, Lde/telekom/epub/business/types/PublishingType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/business/types/PublishingType;->EXTRACT:Lde/telekom/epub/business/types/PublishingType;

    const/4 v1, 0x5

    new-array v1, v1, [Lde/telekom/epub/business/types/PublishingType;

    .line 3
    sget-object v7, Lde/telekom/epub/business/types/PublishingType;->EDATA:Lde/telekom/epub/business/types/PublishingType;

    aput-object v7, v1, v2

    sget-object v2, Lde/telekom/epub/business/types/PublishingType;->NEWSPAPER:Lde/telekom/epub/business/types/PublishingType;

    aput-object v2, v1, v3

    sget-object v2, Lde/telekom/epub/business/types/PublishingType;->MAGAZINE:Lde/telekom/epub/business/types/PublishingType;

    aput-object v2, v1, v4

    sget-object v2, Lde/telekom/epub/business/types/PublishingType;->BOOK:Lde/telekom/epub/business/types/PublishingType;

    aput-object v2, v1, v5

    aput-object v0, v1, v6

    sput-object v1, Lde/telekom/epub/business/types/PublishingType;->$VALUES:[Lde/telekom/epub/business/types/PublishingType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 27
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 28
    iput p3, p0, Lde/telekom/epub/business/types/PublishingType;->intValue:I

    return-void
.end method

.method public static fromInt(I)Lde/telekom/epub/business/types/PublishingType;
    .locals 2

    .line 9
    sget-object v0, Lde/telekom/epub/business/types/PublishingType;->EDATA:Lde/telekom/epub/business/types/PublishingType;

    iget v1, v0, Lde/telekom/epub/business/types/PublishingType;->intValue:I

    if-ne p0, v1, :cond_0

    goto :goto_0

    .line 11
    :cond_0
    sget-object v0, Lde/telekom/epub/business/types/PublishingType;->NEWSPAPER:Lde/telekom/epub/business/types/PublishingType;

    iget v1, v0, Lde/telekom/epub/business/types/PublishingType;->intValue:I

    if-ne p0, v1, :cond_1

    goto :goto_0

    .line 13
    :cond_1
    sget-object v0, Lde/telekom/epub/business/types/PublishingType;->MAGAZINE:Lde/telekom/epub/business/types/PublishingType;

    iget v1, v0, Lde/telekom/epub/business/types/PublishingType;->intValue:I

    if-ne p0, v1, :cond_2

    goto :goto_0

    .line 15
    :cond_2
    sget-object v0, Lde/telekom/epub/business/types/PublishingType;->BOOK:Lde/telekom/epub/business/types/PublishingType;

    iget v1, v0, Lde/telekom/epub/business/types/PublishingType;->intValue:I

    if-ne p0, v1, :cond_3

    goto :goto_0

    .line 17
    :cond_3
    sget-object v0, Lde/telekom/epub/business/types/PublishingType;->EXTRACT:Lde/telekom/epub/business/types/PublishingType;

    iget v1, v0, Lde/telekom/epub/business/types/PublishingType;->intValue:I

    if-ne p0, v1, :cond_4

    :goto_0
    return-object v0

    .line 20
    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Enum type does not exist"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/business/types/PublishingType;
    .locals 1

    .line 3
    const-class v0, Lde/telekom/epub/business/types/PublishingType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/business/types/PublishingType;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/business/types/PublishingType;
    .locals 1

    .line 3
    sget-object v0, Lde/telekom/epub/business/types/PublishingType;->$VALUES:[Lde/telekom/epub/business/types/PublishingType;

    invoke-virtual {v0}, [Lde/telekom/epub/business/types/PublishingType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/business/types/PublishingType;

    return-object v0
.end method


# virtual methods
.method public getIntValue()I
    .locals 1

    .line 32
    iget v0, p0, Lde/telekom/epub/business/types/PublishingType;->intValue:I

    return v0
.end method
