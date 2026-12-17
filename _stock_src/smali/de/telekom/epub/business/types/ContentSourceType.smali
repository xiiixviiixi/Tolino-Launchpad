.class public final enum Lde/telekom/epub/business/types/ContentSourceType;
.super Ljava/lang/Enum;
.source "ContentSourceType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/business/types/ContentSourceType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/business/types/ContentSourceType;

.field public static final enum FAMILY_SHARED:Lde/telekom/epub/business/types/ContentSourceType;

.field public static final enum HANDSHAKE:Lde/telekom/epub/business/types/ContentSourceType;

.field public static final enum LOANED:Lde/telekom/epub/business/types/ContentSourceType;

.field public static final enum PREVIEW:Lde/telekom/epub/business/types/ContentSourceType;

.field public static final enum PURCHASED:Lde/telekom/epub/business/types/ContentSourceType;

.field public static final enum SKOOBE_BORROWED:Lde/telekom/epub/business/types/ContentSourceType;

.field public static final enum USER_UPLOAD:Lde/telekom/epub/business/types/ContentSourceType;


# instance fields
.field private type:I


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 7
    new-instance v0, Lde/telekom/epub/business/types/ContentSourceType;

    const-string v1, "PURCHASED"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lde/telekom/epub/business/types/ContentSourceType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/business/types/ContentSourceType;->PURCHASED:Lde/telekom/epub/business/types/ContentSourceType;

    .line 8
    new-instance v0, Lde/telekom/epub/business/types/ContentSourceType;

    const-string v1, "USER_UPLOAD"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v3, v4}, Lde/telekom/epub/business/types/ContentSourceType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/business/types/ContentSourceType;->USER_UPLOAD:Lde/telekom/epub/business/types/ContentSourceType;

    .line 9
    new-instance v0, Lde/telekom/epub/business/types/ContentSourceType;

    const-string v1, "FAMILY_SHARED"

    const/4 v5, 0x4

    invoke-direct {v0, v1, v4, v5}, Lde/telekom/epub/business/types/ContentSourceType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/business/types/ContentSourceType;->FAMILY_SHARED:Lde/telekom/epub/business/types/ContentSourceType;

    .line 10
    new-instance v0, Lde/telekom/epub/business/types/ContentSourceType;

    const-string v1, "HANDSHAKE"

    const/4 v6, 0x3

    const/16 v7, 0x8

    invoke-direct {v0, v1, v6, v7}, Lde/telekom/epub/business/types/ContentSourceType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/business/types/ContentSourceType;->HANDSHAKE:Lde/telekom/epub/business/types/ContentSourceType;

    .line 11
    new-instance v0, Lde/telekom/epub/business/types/ContentSourceType;

    const-string v1, "LOANED"

    const/16 v7, 0x10

    invoke-direct {v0, v1, v5, v7}, Lde/telekom/epub/business/types/ContentSourceType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/business/types/ContentSourceType;->LOANED:Lde/telekom/epub/business/types/ContentSourceType;

    .line 12
    new-instance v0, Lde/telekom/epub/business/types/ContentSourceType;

    const-string v1, "SKOOBE_BORROWED"

    const/4 v7, 0x5

    const/16 v8, 0x20

    invoke-direct {v0, v1, v7, v8}, Lde/telekom/epub/business/types/ContentSourceType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/business/types/ContentSourceType;->SKOOBE_BORROWED:Lde/telekom/epub/business/types/ContentSourceType;

    .line 13
    new-instance v0, Lde/telekom/epub/business/types/ContentSourceType;

    const-string v1, "PREVIEW"

    const/4 v8, 0x6

    const/16 v9, 0x40

    invoke-direct {v0, v1, v8, v9}, Lde/telekom/epub/business/types/ContentSourceType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/business/types/ContentSourceType;->PREVIEW:Lde/telekom/epub/business/types/ContentSourceType;

    const/4 v1, 0x7

    new-array v1, v1, [Lde/telekom/epub/business/types/ContentSourceType;

    .line 5
    sget-object v9, Lde/telekom/epub/business/types/ContentSourceType;->PURCHASED:Lde/telekom/epub/business/types/ContentSourceType;

    aput-object v9, v1, v2

    sget-object v2, Lde/telekom/epub/business/types/ContentSourceType;->USER_UPLOAD:Lde/telekom/epub/business/types/ContentSourceType;

    aput-object v2, v1, v3

    sget-object v2, Lde/telekom/epub/business/types/ContentSourceType;->FAMILY_SHARED:Lde/telekom/epub/business/types/ContentSourceType;

    aput-object v2, v1, v4

    sget-object v2, Lde/telekom/epub/business/types/ContentSourceType;->HANDSHAKE:Lde/telekom/epub/business/types/ContentSourceType;

    aput-object v2, v1, v6

    sget-object v2, Lde/telekom/epub/business/types/ContentSourceType;->LOANED:Lde/telekom/epub/business/types/ContentSourceType;

    aput-object v2, v1, v5

    sget-object v2, Lde/telekom/epub/business/types/ContentSourceType;->SKOOBE_BORROWED:Lde/telekom/epub/business/types/ContentSourceType;

    aput-object v2, v1, v7

    aput-object v0, v1, v8

    sput-object v1, Lde/telekom/epub/business/types/ContentSourceType;->$VALUES:[Lde/telekom/epub/business/types/ContentSourceType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 17
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 18
    iput p3, p0, Lde/telekom/epub/business/types/ContentSourceType;->type:I

    return-void
.end method

.method public static contains(ILde/telekom/epub/business/types/ContentSourceType;)Z
    .locals 0

    .line 49
    invoke-virtual {p1}, Lde/telekom/epub/business/types/ContentSourceType;->getType()I

    move-result p1

    and-int/2addr p0, p1

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static fromString(Ljava/lang/String;)Lde/telekom/epub/business/types/ContentSourceType;
    .locals 3

    .line 26
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "PURCHASED"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_1
    const-string v0, "SKOOBE_BORROWED"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto :goto_1

    :sswitch_2
    const-string v0, "PREVIEW"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x6

    goto :goto_1

    :sswitch_3
    const-string v0, "USER_UPLOAD"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_4
    const-string v0, "FAMILY_SHARED"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :sswitch_5
    const-string v0, "HANDSHAKE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_6
    const-string v0, "LOANED"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :cond_0
    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    new-array v0, v2, [Ljava/lang/Object;

    aput-object p0, v0, v1

    const-string p0, "UNKNOWN ContentSourceType: %s"

    .line 42
    invoke-static {p0, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0

    .line 40
    :pswitch_0
    sget-object p0, Lde/telekom/epub/business/types/ContentSourceType;->PREVIEW:Lde/telekom/epub/business/types/ContentSourceType;

    return-object p0

    .line 38
    :pswitch_1
    sget-object p0, Lde/telekom/epub/business/types/ContentSourceType;->SKOOBE_BORROWED:Lde/telekom/epub/business/types/ContentSourceType;

    return-object p0

    .line 36
    :pswitch_2
    sget-object p0, Lde/telekom/epub/business/types/ContentSourceType;->LOANED:Lde/telekom/epub/business/types/ContentSourceType;

    return-object p0

    .line 34
    :pswitch_3
    sget-object p0, Lde/telekom/epub/business/types/ContentSourceType;->HANDSHAKE:Lde/telekom/epub/business/types/ContentSourceType;

    return-object p0

    .line 32
    :pswitch_4
    sget-object p0, Lde/telekom/epub/business/types/ContentSourceType;->FAMILY_SHARED:Lde/telekom/epub/business/types/ContentSourceType;

    return-object p0

    .line 30
    :pswitch_5
    sget-object p0, Lde/telekom/epub/business/types/ContentSourceType;->USER_UPLOAD:Lde/telekom/epub/business/types/ContentSourceType;

    return-object p0

    .line 28
    :pswitch_6
    sget-object p0, Lde/telekom/epub/business/types/ContentSourceType;->PURCHASED:Lde/telekom/epub/business/types/ContentSourceType;

    return-object p0

    :sswitch_data_0
    .sparse-switch
        -0x79d7b671 -> :sswitch_6
        -0x55b17429 -> :sswitch_5
        -0xd950a60 -> :sswitch_4
        0x175850f5 -> :sswitch_3
        0x17d46fa8 -> :sswitch_2
        0x34355098 -> :sswitch_1
        0x3b4fab63 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/business/types/ContentSourceType;
    .locals 1

    .line 5
    const-class v0, Lde/telekom/epub/business/types/ContentSourceType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/business/types/ContentSourceType;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/business/types/ContentSourceType;
    .locals 1

    .line 5
    sget-object v0, Lde/telekom/epub/business/types/ContentSourceType;->$VALUES:[Lde/telekom/epub/business/types/ContentSourceType;

    invoke-virtual {v0}, [Lde/telekom/epub/business/types/ContentSourceType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/business/types/ContentSourceType;

    return-object v0
.end method


# virtual methods
.method public getType()I
    .locals 1

    .line 22
    iget v0, p0, Lde/telekom/epub/business/types/ContentSourceType;->type:I

    return v0
.end method
