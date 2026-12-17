.class public final enum Lde/telekom/epub/reader/model/EncryptionType;
.super Ljava/lang/Enum;
.source "EncryptionType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/reader/model/EncryptionType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/reader/model/EncryptionType;

.field public static final enum ADOBE_DRM:Lde/telekom/epub/reader/model/EncryptionType;

.field public static final enum KOBO_ENCRYPTED:Lde/telekom/epub/reader/model/EncryptionType;

.field public static final enum LCP:Lde/telekom/epub/reader/model/EncryptionType;

.field public static final enum TOLINO_ENCRYPTION:Lde/telekom/epub/reader/model/EncryptionType;

.field public static final enum UNKNOWN:Lde/telekom/epub/reader/model/EncryptionType;

.field public static final enum UNPROTECTED:Lde/telekom/epub/reader/model/EncryptionType;

.field public static final enum WATERMARK:Lde/telekom/epub/reader/model/EncryptionType;


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 4
    new-instance v0, Lde/telekom/epub/reader/model/EncryptionType;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x0

    const/4 v3, -0x1

    invoke-direct {v0, v1, v2, v3}, Lde/telekom/epub/reader/model/EncryptionType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/reader/model/EncryptionType;->UNKNOWN:Lde/telekom/epub/reader/model/EncryptionType;

    .line 5
    new-instance v0, Lde/telekom/epub/reader/model/EncryptionType;

    const-string v1, "UNPROTECTED"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3, v2}, Lde/telekom/epub/reader/model/EncryptionType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/reader/model/EncryptionType;->UNPROTECTED:Lde/telekom/epub/reader/model/EncryptionType;

    .line 6
    new-instance v0, Lde/telekom/epub/reader/model/EncryptionType;

    const-string v1, "TOLINO_ENCRYPTION"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4, v3}, Lde/telekom/epub/reader/model/EncryptionType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/reader/model/EncryptionType;->TOLINO_ENCRYPTION:Lde/telekom/epub/reader/model/EncryptionType;

    .line 7
    new-instance v0, Lde/telekom/epub/reader/model/EncryptionType;

    const-string v1, "ADOBE_DRM"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5, v4}, Lde/telekom/epub/reader/model/EncryptionType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/reader/model/EncryptionType;->ADOBE_DRM:Lde/telekom/epub/reader/model/EncryptionType;

    .line 8
    new-instance v0, Lde/telekom/epub/reader/model/EncryptionType;

    const-string v1, "LCP"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6, v5}, Lde/telekom/epub/reader/model/EncryptionType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/reader/model/EncryptionType;->LCP:Lde/telekom/epub/reader/model/EncryptionType;

    .line 9
    new-instance v0, Lde/telekom/epub/reader/model/EncryptionType;

    const-string v1, "WATERMARK"

    const/4 v7, 0x5

    invoke-direct {v0, v1, v7, v6}, Lde/telekom/epub/reader/model/EncryptionType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/reader/model/EncryptionType;->WATERMARK:Lde/telekom/epub/reader/model/EncryptionType;

    .line 10
    new-instance v0, Lde/telekom/epub/reader/model/EncryptionType;

    const-string v1, "KOBO_ENCRYPTED"

    const/4 v8, 0x6

    invoke-direct {v0, v1, v8, v7}, Lde/telekom/epub/reader/model/EncryptionType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/reader/model/EncryptionType;->KOBO_ENCRYPTED:Lde/telekom/epub/reader/model/EncryptionType;

    const/4 v1, 0x7

    new-array v1, v1, [Lde/telekom/epub/reader/model/EncryptionType;

    .line 3
    sget-object v9, Lde/telekom/epub/reader/model/EncryptionType;->UNKNOWN:Lde/telekom/epub/reader/model/EncryptionType;

    aput-object v9, v1, v2

    sget-object v2, Lde/telekom/epub/reader/model/EncryptionType;->UNPROTECTED:Lde/telekom/epub/reader/model/EncryptionType;

    aput-object v2, v1, v3

    sget-object v2, Lde/telekom/epub/reader/model/EncryptionType;->TOLINO_ENCRYPTION:Lde/telekom/epub/reader/model/EncryptionType;

    aput-object v2, v1, v4

    sget-object v2, Lde/telekom/epub/reader/model/EncryptionType;->ADOBE_DRM:Lde/telekom/epub/reader/model/EncryptionType;

    aput-object v2, v1, v5

    sget-object v2, Lde/telekom/epub/reader/model/EncryptionType;->LCP:Lde/telekom/epub/reader/model/EncryptionType;

    aput-object v2, v1, v6

    sget-object v2, Lde/telekom/epub/reader/model/EncryptionType;->WATERMARK:Lde/telekom/epub/reader/model/EncryptionType;

    aput-object v2, v1, v7

    aput-object v0, v1, v8

    sput-object v1, Lde/telekom/epub/reader/model/EncryptionType;->$VALUES:[Lde/telekom/epub/reader/model/EncryptionType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 14
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 15
    iput p3, p0, Lde/telekom/epub/reader/model/EncryptionType;->value:I

    return-void
.end method

.method public static parseFromString(Ljava/lang/String;)Lde/telekom/epub/reader/model/EncryptionType;
    .locals 5

    .line 55
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "UNPROTECTED"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_1

    :sswitch_1
    const-string v0, "TOLINO_ENCRYPTION"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_1

    :sswitch_2
    const-string v0, "KOBO_DRM"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x4

    goto :goto_1

    :sswitch_3
    const-string v0, "ADOBE_DRM"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x2

    goto :goto_1

    :sswitch_4
    const-string v0, "WATERMARK"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x3

    goto :goto_1

    :cond_0
    :goto_0
    const/4 p0, -0x1

    :goto_1
    if-eqz p0, :cond_5

    if-eq p0, v4, :cond_4

    if-eq p0, v3, :cond_3

    if-eq p0, v2, :cond_2

    if-eq p0, v1, :cond_1

    .line 72
    sget-object p0, Lde/telekom/epub/reader/model/EncryptionType;->UNKNOWN:Lde/telekom/epub/reader/model/EncryptionType;

    goto :goto_2

    .line 69
    :cond_1
    sget-object p0, Lde/telekom/epub/reader/model/EncryptionType;->KOBO_ENCRYPTED:Lde/telekom/epub/reader/model/EncryptionType;

    goto :goto_2

    .line 66
    :cond_2
    sget-object p0, Lde/telekom/epub/reader/model/EncryptionType;->WATERMARK:Lde/telekom/epub/reader/model/EncryptionType;

    goto :goto_2

    .line 63
    :cond_3
    sget-object p0, Lde/telekom/epub/reader/model/EncryptionType;->ADOBE_DRM:Lde/telekom/epub/reader/model/EncryptionType;

    goto :goto_2

    .line 60
    :cond_4
    sget-object p0, Lde/telekom/epub/reader/model/EncryptionType;->TOLINO_ENCRYPTION:Lde/telekom/epub/reader/model/EncryptionType;

    goto :goto_2

    .line 57
    :cond_5
    sget-object p0, Lde/telekom/epub/reader/model/EncryptionType;->UNPROTECTED:Lde/telekom/epub/reader/model/EncryptionType;

    :goto_2
    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x66a087bc -> :sswitch_4
        0x4d4cb0f -> :sswitch_3
        0x3729c0f1 -> :sswitch_2
        0x387fae89 -> :sswitch_1
        0x60224d15 -> :sswitch_0
    .end sparse-switch
.end method

.method public static valueOf(I)Lde/telekom/epub/reader/model/EncryptionType;
    .locals 1

    if-eqz p0, :cond_5

    const/4 v0, 0x1

    if-eq p0, v0, :cond_4

    const/4 v0, 0x2

    if-eq p0, v0, :cond_3

    const/4 v0, 0x3

    if-eq p0, v0, :cond_2

    const/4 v0, 0x4

    if-eq p0, v0, :cond_1

    const/4 v0, 0x5

    if-eq p0, v0, :cond_0

    .line 40
    sget-object p0, Lde/telekom/epub/reader/model/EncryptionType;->UNKNOWN:Lde/telekom/epub/reader/model/EncryptionType;

    goto :goto_0

    .line 37
    :cond_0
    sget-object p0, Lde/telekom/epub/reader/model/EncryptionType;->KOBO_ENCRYPTED:Lde/telekom/epub/reader/model/EncryptionType;

    goto :goto_0

    .line 34
    :cond_1
    sget-object p0, Lde/telekom/epub/reader/model/EncryptionType;->WATERMARK:Lde/telekom/epub/reader/model/EncryptionType;

    goto :goto_0

    .line 31
    :cond_2
    sget-object p0, Lde/telekom/epub/reader/model/EncryptionType;->LCP:Lde/telekom/epub/reader/model/EncryptionType;

    goto :goto_0

    .line 28
    :cond_3
    sget-object p0, Lde/telekom/epub/reader/model/EncryptionType;->ADOBE_DRM:Lde/telekom/epub/reader/model/EncryptionType;

    goto :goto_0

    .line 25
    :cond_4
    sget-object p0, Lde/telekom/epub/reader/model/EncryptionType;->TOLINO_ENCRYPTION:Lde/telekom/epub/reader/model/EncryptionType;

    goto :goto_0

    .line 22
    :cond_5
    sget-object p0, Lde/telekom/epub/reader/model/EncryptionType;->UNPROTECTED:Lde/telekom/epub/reader/model/EncryptionType;

    :goto_0
    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/reader/model/EncryptionType;
    .locals 1

    .line 3
    const-class v0, Lde/telekom/epub/reader/model/EncryptionType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/reader/model/EncryptionType;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/reader/model/EncryptionType;
    .locals 1

    .line 3
    sget-object v0, Lde/telekom/epub/reader/model/EncryptionType;->$VALUES:[Lde/telekom/epub/reader/model/EncryptionType;

    invoke-virtual {v0}, [Lde/telekom/epub/reader/model/EncryptionType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/reader/model/EncryptionType;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 1

    .line 79
    iget v0, p0, Lde/telekom/epub/reader/model/EncryptionType;->value:I

    return v0
.end method
