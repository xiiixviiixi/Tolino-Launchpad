.class public final enum Lde/telekom/epub/utils/OrderBy;
.super Ljava/lang/Enum;
.source "OrderBy.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/utils/OrderBy;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/utils/OrderBy;

.field public static final enum AMOUNT_OF_ITEMS:Lde/telekom/epub/utils/OrderBy;

.field public static final enum AUTHOR:Lde/telekom/epub/utils/OrderBy;

.field public static final enum PUBLISHING_DATE:Lde/telekom/epub/utils/OrderBy;

.field public static final enum PURCHASE_DATE:Lde/telekom/epub/utils/OrderBy;

.field public static final enum READING_DATE:Lde/telekom/epub/utils/OrderBy;

.field public static final enum RECENT:Lde/telekom/epub/utils/OrderBy;

.field public static final enum TITLE:Lde/telekom/epub/utils/OrderBy;


# instance fields
.field private final id:I

.field private final nameResId:I


# direct methods
.method static constructor <clinit>()V
    .locals 11

    .line 12
    new-instance v0, Lde/telekom/epub/utils/OrderBy;

    const-string v1, "TITLE"

    const/4 v2, 0x0

    const/4 v3, 0x1

    const v4, 0x7f0e00b8

    invoke-direct {v0, v1, v2, v3, v4}, Lde/telekom/epub/utils/OrderBy;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lde/telekom/epub/utils/OrderBy;->TITLE:Lde/telekom/epub/utils/OrderBy;

    .line 14
    new-instance v0, Lde/telekom/epub/utils/OrderBy;

    const-string v1, "AUTHOR"

    const/4 v5, 0x2

    const v6, 0x7f0e00b4

    invoke-direct {v0, v1, v3, v5, v6}, Lde/telekom/epub/utils/OrderBy;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lde/telekom/epub/utils/OrderBy;->AUTHOR:Lde/telekom/epub/utils/OrderBy;

    .line 20
    new-instance v0, Lde/telekom/epub/utils/OrderBy;

    const-string v1, "PURCHASE_DATE"

    const/4 v6, 0x3

    const v7, 0x7f0e00b6

    invoke-direct {v0, v1, v5, v6, v7}, Lde/telekom/epub/utils/OrderBy;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lde/telekom/epub/utils/OrderBy;->PURCHASE_DATE:Lde/telekom/epub/utils/OrderBy;

    .line 24
    new-instance v0, Lde/telekom/epub/utils/OrderBy;

    const-string v1, "READING_DATE"

    const/4 v7, 0x4

    invoke-direct {v0, v1, v6, v7, v4}, Lde/telekom/epub/utils/OrderBy;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lde/telekom/epub/utils/OrderBy;->READING_DATE:Lde/telekom/epub/utils/OrderBy;

    .line 29
    new-instance v0, Lde/telekom/epub/utils/OrderBy;

    const-string v1, "PUBLISHING_DATE"

    const/4 v4, 0x5

    const v8, 0x7f0e00b5

    invoke-direct {v0, v1, v7, v4, v8}, Lde/telekom/epub/utils/OrderBy;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lde/telekom/epub/utils/OrderBy;->PUBLISHING_DATE:Lde/telekom/epub/utils/OrderBy;

    .line 33
    new-instance v0, Lde/telekom/epub/utils/OrderBy;

    const-string v1, "RECENT"

    const/4 v8, 0x6

    const v9, 0x7f0e00b7

    invoke-direct {v0, v1, v4, v8, v9}, Lde/telekom/epub/utils/OrderBy;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lde/telekom/epub/utils/OrderBy;->RECENT:Lde/telekom/epub/utils/OrderBy;

    .line 37
    new-instance v0, Lde/telekom/epub/utils/OrderBy;

    const-string v1, "AMOUNT_OF_ITEMS"

    const/4 v9, 0x7

    const v10, 0x7f0e00b3

    invoke-direct {v0, v1, v8, v9, v10}, Lde/telekom/epub/utils/OrderBy;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lde/telekom/epub/utils/OrderBy;->AMOUNT_OF_ITEMS:Lde/telekom/epub/utils/OrderBy;

    new-array v1, v9, [Lde/telekom/epub/utils/OrderBy;

    .line 10
    sget-object v9, Lde/telekom/epub/utils/OrderBy;->TITLE:Lde/telekom/epub/utils/OrderBy;

    aput-object v9, v1, v2

    sget-object v2, Lde/telekom/epub/utils/OrderBy;->AUTHOR:Lde/telekom/epub/utils/OrderBy;

    aput-object v2, v1, v3

    sget-object v2, Lde/telekom/epub/utils/OrderBy;->PURCHASE_DATE:Lde/telekom/epub/utils/OrderBy;

    aput-object v2, v1, v5

    sget-object v2, Lde/telekom/epub/utils/OrderBy;->READING_DATE:Lde/telekom/epub/utils/OrderBy;

    aput-object v2, v1, v6

    sget-object v2, Lde/telekom/epub/utils/OrderBy;->PUBLISHING_DATE:Lde/telekom/epub/utils/OrderBy;

    aput-object v2, v1, v7

    sget-object v2, Lde/telekom/epub/utils/OrderBy;->RECENT:Lde/telekom/epub/utils/OrderBy;

    aput-object v2, v1, v4

    aput-object v0, v1, v8

    sput-object v1, Lde/telekom/epub/utils/OrderBy;->$VALUES:[Lde/telekom/epub/utils/OrderBy;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;III)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)V"
        }
    .end annotation

    .line 67
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 68
    iput p3, p0, Lde/telekom/epub/utils/OrderBy;->id:I

    .line 69
    iput p4, p0, Lde/telekom/epub/utils/OrderBy;->nameResId:I

    return-void
.end method

.method public static getById(I)Lde/telekom/epub/utils/OrderBy;
    .locals 1

    .line 46
    sget-object v0, Lde/telekom/epub/utils/OrderBy;->TITLE:Lde/telekom/epub/utils/OrderBy;

    invoke-virtual {v0}, Lde/telekom/epub/utils/OrderBy;->getId()I

    move-result v0

    if-ne p0, v0, :cond_0

    .line 47
    sget-object p0, Lde/telekom/epub/utils/OrderBy;->TITLE:Lde/telekom/epub/utils/OrderBy;

    return-object p0

    .line 48
    :cond_0
    sget-object v0, Lde/telekom/epub/utils/OrderBy;->AUTHOR:Lde/telekom/epub/utils/OrderBy;

    invoke-virtual {v0}, Lde/telekom/epub/utils/OrderBy;->getId()I

    move-result v0

    if-ne p0, v0, :cond_1

    .line 49
    sget-object p0, Lde/telekom/epub/utils/OrderBy;->AUTHOR:Lde/telekom/epub/utils/OrderBy;

    return-object p0

    .line 50
    :cond_1
    sget-object v0, Lde/telekom/epub/utils/OrderBy;->PURCHASE_DATE:Lde/telekom/epub/utils/OrderBy;

    invoke-virtual {v0}, Lde/telekom/epub/utils/OrderBy;->getId()I

    move-result v0

    if-ne p0, v0, :cond_2

    .line 51
    sget-object p0, Lde/telekom/epub/utils/OrderBy;->PURCHASE_DATE:Lde/telekom/epub/utils/OrderBy;

    return-object p0

    .line 52
    :cond_2
    sget-object v0, Lde/telekom/epub/utils/OrderBy;->PUBLISHING_DATE:Lde/telekom/epub/utils/OrderBy;

    invoke-virtual {v0}, Lde/telekom/epub/utils/OrderBy;->getId()I

    move-result v0

    if-ne p0, v0, :cond_3

    .line 53
    sget-object p0, Lde/telekom/epub/utils/OrderBy;->PUBLISHING_DATE:Lde/telekom/epub/utils/OrderBy;

    return-object p0

    .line 54
    :cond_3
    sget-object v0, Lde/telekom/epub/utils/OrderBy;->RECENT:Lde/telekom/epub/utils/OrderBy;

    invoke-virtual {v0}, Lde/telekom/epub/utils/OrderBy;->getId()I

    move-result v0

    if-ne p0, v0, :cond_4

    .line 55
    sget-object p0, Lde/telekom/epub/utils/OrderBy;->RECENT:Lde/telekom/epub/utils/OrderBy;

    return-object p0

    .line 56
    :cond_4
    sget-object v0, Lde/telekom/epub/utils/OrderBy;->AMOUNT_OF_ITEMS:Lde/telekom/epub/utils/OrderBy;

    invoke-virtual {v0}, Lde/telekom/epub/utils/OrderBy;->getId()I

    move-result v0

    if-ne p0, v0, :cond_5

    .line 57
    sget-object p0, Lde/telekom/epub/utils/OrderBy;->AMOUNT_OF_ITEMS:Lde/telekom/epub/utils/OrderBy;

    return-object p0

    .line 59
    :cond_5
    sget-object p0, Lde/telekom/epub/utils/OrderBy;->READING_DATE:Lde/telekom/epub/utils/OrderBy;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/utils/OrderBy;
    .locals 1

    .line 10
    const-class v0, Lde/telekom/epub/utils/OrderBy;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/utils/OrderBy;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/utils/OrderBy;
    .locals 1

    .line 10
    sget-object v0, Lde/telekom/epub/utils/OrderBy;->$VALUES:[Lde/telekom/epub/utils/OrderBy;

    invoke-virtual {v0}, [Lde/telekom/epub/utils/OrderBy;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/utils/OrderBy;

    return-object v0
.end method


# virtual methods
.method public getId()I
    .locals 1

    .line 77
    iget v0, p0, Lde/telekom/epub/utils/OrderBy;->id:I

    return v0
.end method

.method public getNameResId()I
    .locals 1

    .line 82
    iget v0, p0, Lde/telekom/epub/utils/OrderBy;->nameResId:I

    return v0
.end method
