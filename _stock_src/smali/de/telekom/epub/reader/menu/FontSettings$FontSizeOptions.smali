.class public final enum Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;
.super Ljava/lang/Enum;
.source "FontSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/menu/FontSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "FontSizeOptions"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

.field public static final enum B:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

.field public static final enum D:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

.field public static final enum F:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

.field private static final FONT_SIZE_CATEGORY_ARRAY:[Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

.field private static final FONT_SIZE_CATEGORY_ARRAY_LARGE_DEVICE:[Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

.field private static final FONT_SIZE_CATEGORY_ARRAY_SMALL_DEVICE:[Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

.field public static final enum G:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

.field public static final enum H:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

.field public static final enum I:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

.field public static final enum K:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

.field public static final enum L:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

.field public static final enum M:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

.field public static MAX_FONT_ARRAY_INDEX:I

.field public static final enum O:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

.field public static final enum Q:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;


# instance fields
.field public final value:F


# direct methods
.method static constructor <clinit>()V
    .locals 24

    .line 40
    new-instance v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    const-string v1, "B"

    const/4 v2, 0x0

    const/high16 v3, 0x41700000    # 15.0f

    invoke-direct {v0, v1, v2, v3}, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;-><init>(Ljava/lang/String;IF)V

    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->B:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    .line 41
    new-instance v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    const-string v1, "D"

    const/4 v3, 0x1

    const/high16 v4, 0x41900000    # 18.0f

    invoke-direct {v0, v1, v3, v4}, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;-><init>(Ljava/lang/String;IF)V

    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->D:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    .line 42
    new-instance v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    const-string v1, "F"

    const/4 v4, 0x2

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-direct {v0, v1, v4, v5}, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;-><init>(Ljava/lang/String;IF)V

    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->F:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    .line 43
    new-instance v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    const-string v1, "G"

    const/4 v5, 0x3

    const/high16 v6, 0x41b00000    # 22.0f

    invoke-direct {v0, v1, v5, v6}, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;-><init>(Ljava/lang/String;IF)V

    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->G:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    .line 44
    new-instance v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    const-string v1, "H"

    const/4 v6, 0x4

    const/high16 v7, 0x41d00000    # 26.0f

    invoke-direct {v0, v1, v6, v7}, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;-><init>(Ljava/lang/String;IF)V

    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->H:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    .line 45
    new-instance v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    const-string v1, "I"

    const/4 v7, 0x5

    const/high16 v8, 0x42000000    # 32.0f

    invoke-direct {v0, v1, v7, v8}, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;-><init>(Ljava/lang/String;IF)V

    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->I:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    .line 46
    new-instance v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    const-string v1, "K"

    const/4 v8, 0x6

    const/high16 v9, 0x42280000    # 42.0f

    invoke-direct {v0, v1, v8, v9}, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;-><init>(Ljava/lang/String;IF)V

    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->K:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    .line 47
    new-instance v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    const-string v1, "L"

    const/4 v9, 0x7

    const/high16 v10, 0x42500000    # 52.0f

    invoke-direct {v0, v1, v9, v10}, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;-><init>(Ljava/lang/String;IF)V

    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->L:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    .line 48
    new-instance v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    const-string v1, "M"

    const/16 v10, 0x8

    const/high16 v11, 0x42800000    # 64.0f

    invoke-direct {v0, v1, v10, v11}, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;-><init>(Ljava/lang/String;IF)V

    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->M:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    .line 49
    new-instance v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    const-string v1, "O"

    const/16 v11, 0x9

    const/high16 v12, 0x42a80000    # 84.0f

    invoke-direct {v0, v1, v11, v12}, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;-><init>(Ljava/lang/String;IF)V

    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->O:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    .line 50
    new-instance v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    const-string v1, "Q"

    const/16 v12, 0xa

    const/high16 v13, 0x42cc0000    # 102.0f

    invoke-direct {v0, v1, v12, v13}, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;-><init>(Ljava/lang/String;IF)V

    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->Q:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    const/16 v1, 0xb

    new-array v13, v1, [Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    .line 39
    sget-object v14, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->B:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    aput-object v14, v13, v2

    sget-object v15, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->D:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    aput-object v15, v13, v3

    sget-object v16, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->F:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    aput-object v16, v13, v4

    sget-object v17, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->G:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    aput-object v17, v13, v5

    sget-object v18, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->H:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    aput-object v18, v13, v6

    sget-object v19, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->I:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    aput-object v19, v13, v7

    sget-object v20, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->K:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    aput-object v20, v13, v8

    sget-object v21, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->L:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    aput-object v21, v13, v9

    sget-object v22, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->M:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    aput-object v22, v13, v10

    sget-object v23, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->O:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    aput-object v23, v13, v11

    aput-object v0, v13, v12

    sput-object v13, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->$VALUES:[Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    new-array v1, v1, [Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    aput-object v14, v1, v2

    aput-object v15, v1, v3

    aput-object v16, v1, v4

    aput-object v17, v1, v5

    aput-object v18, v1, v6

    aput-object v19, v1, v7

    aput-object v20, v1, v8

    aput-object v21, v1, v9

    aput-object v22, v1, v10

    aput-object v23, v1, v11

    aput-object v0, v1, v12

    .line 53
    sput-object v1, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->FONT_SIZE_CATEGORY_ARRAY_LARGE_DEVICE:[Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    new-array v0, v11, [Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    aput-object v14, v0, v2

    aput-object v15, v0, v3

    aput-object v16, v0, v4

    aput-object v17, v0, v5

    aput-object v18, v0, v6

    aput-object v19, v0, v7

    aput-object v20, v0, v8

    aput-object v21, v0, v9

    aput-object v22, v0, v10

    .line 54
    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->FONT_SIZE_CATEGORY_ARRAY_SMALL_DEVICE:[Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    .line 55
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_EXTRA_LARGE_FONT()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->FONT_SIZE_CATEGORY_ARRAY_LARGE_DEVICE:[Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    goto :goto_0

    :cond_0
    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->FONT_SIZE_CATEGORY_ARRAY_SMALL_DEVICE:[Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    :goto_0
    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->FONT_SIZE_CATEGORY_ARRAY:[Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    .line 56
    array-length v0, v0

    sub-int/2addr v0, v3

    sput v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->MAX_FONT_ARRAY_INDEX:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IF)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F)V"
        }
    .end annotation

    .line 58
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 59
    iput p3, p0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->value:F

    return-void
.end method

.method public static getIndexFromOption(Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;)I
    .locals 1

    .line 117
    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->FONT_SIZE_CATEGORY_ARRAY:[Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 118
    invoke-interface {v0, p0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public static getIndexFromSize(F)I
    .locals 1

    .line 122
    invoke-static {p0}, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->getOptionFromFloat(F)Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    move-result-object p0

    .line 123
    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->FONT_SIZE_CATEGORY_ARRAY:[Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 124
    invoke-interface {v0, p0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public static getNextNextSizeOption(ZF)Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;
    .locals 2

    .line 86
    invoke-static {p1}, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->getOptionFromFloat(F)Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    move-result-object p1

    .line 87
    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->FONT_SIZE_CATEGORY_ARRAY:[Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 88
    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    if-eqz p0, :cond_0

    .line 89
    sget v1, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->MAX_FONT_ARRAY_INDEX:I

    if-ge p1, v1, :cond_0

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    if-nez p0, :cond_1

    if-lez p1, :cond_1

    add-int/lit8 p1, p1, -0x1

    .line 96
    :cond_1
    :goto_0
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    return-object p0
.end method

.method public static getNextNextSizeOptionAsFloat(ZF)F
    .locals 0

    .line 100
    invoke-static {p0, p1}, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->getNextNextSizeOption(ZF)Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    move-result-object p0

    iget p0, p0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->value:F

    return p0
.end method

.method public static getOptionAtIndex(I)Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;
    .locals 1

    .line 108
    invoke-static {p0}, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->isValidIndex(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 109
    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->FONT_SIZE_CATEGORY_ARRAY:[Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    aget-object p0, v0, p0

    return-object p0

    .line 112
    :cond_0
    sget-object p0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->G:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    return-object p0
.end method

.method public static getOptionFromFloat(F)Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;
    .locals 3

    const/4 v0, 0x0

    .line 69
    :goto_0
    sget v1, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->MAX_FONT_ARRAY_INDEX:I

    if-gt v0, v1, :cond_1

    .line 70
    sget-object v1, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->FONT_SIZE_CATEGORY_ARRAY:[Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    aget-object v2, v1, v0

    iget v2, v2, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->value:F

    cmpg-float v2, p0, v2

    if-gtz v2, :cond_0

    .line 72
    aget-object p0, v1, v0

    return-object p0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 76
    :cond_1
    sget-object p0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->FONT_SIZE_CATEGORY_ARRAY:[Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    aget-object p0, p0, v1

    return-object p0
.end method

.method private static isValidIndex(I)Z
    .locals 1

    if-ltz p0, :cond_0

    .line 104
    sget v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->MAX_FONT_ARRAY_INDEX:I

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;
    .locals 1

    .line 39
    const-class v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;
    .locals 1

    .line 39
    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->$VALUES:[Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    invoke-virtual {v0}, [Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    return-object v0
.end method
