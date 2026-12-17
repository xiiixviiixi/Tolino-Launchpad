.class public final enum Lcom/ibm/icu/text/TimeZoneFormat$Style;
.super Ljava/lang/Enum;
.source "TimeZoneFormat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/text/TimeZoneFormat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Style"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ibm/icu/text/TimeZoneFormat$Style;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ibm/icu/text/TimeZoneFormat$Style;

.field public static final enum GENERIC_LOCATION:Lcom/ibm/icu/text/TimeZoneFormat$Style;

.field public static final enum GENERIC_LONG:Lcom/ibm/icu/text/TimeZoneFormat$Style;

.field public static final enum GENERIC_SHORT:Lcom/ibm/icu/text/TimeZoneFormat$Style;

.field public static final enum LOCALIZED_GMT:Lcom/ibm/icu/text/TimeZoneFormat$Style;

.field public static final enum RFC822:Lcom/ibm/icu/text/TimeZoneFormat$Style;

.field public static final enum SPECIFIC_LONG:Lcom/ibm/icu/text/TimeZoneFormat$Style;

.field public static final enum SPECIFIC_SHORT:Lcom/ibm/icu/text/TimeZoneFormat$Style;

.field public static final enum SPECIFIC_SHORT_COMMONLY_USED:Lcom/ibm/icu/text/TimeZoneFormat$Style;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    .line 75
    new-instance v0, Lcom/ibm/icu/text/TimeZoneFormat$Style;

    const-string v1, "GENERIC_LOCATION"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/ibm/icu/text/TimeZoneFormat$Style;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ibm/icu/text/TimeZoneFormat$Style;->GENERIC_LOCATION:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    .line 81
    new-instance v0, Lcom/ibm/icu/text/TimeZoneFormat$Style;

    const-string v1, "GENERIC_LONG"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lcom/ibm/icu/text/TimeZoneFormat$Style;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ibm/icu/text/TimeZoneFormat$Style;->GENERIC_LONG:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    .line 87
    new-instance v0, Lcom/ibm/icu/text/TimeZoneFormat$Style;

    const-string v1, "GENERIC_SHORT"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lcom/ibm/icu/text/TimeZoneFormat$Style;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ibm/icu/text/TimeZoneFormat$Style;->GENERIC_SHORT:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    .line 93
    new-instance v0, Lcom/ibm/icu/text/TimeZoneFormat$Style;

    const-string v1, "SPECIFIC_LONG"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lcom/ibm/icu/text/TimeZoneFormat$Style;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ibm/icu/text/TimeZoneFormat$Style;->SPECIFIC_LONG:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    .line 99
    new-instance v0, Lcom/ibm/icu/text/TimeZoneFormat$Style;

    const-string v1, "SPECIFIC_SHORT"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6}, Lcom/ibm/icu/text/TimeZoneFormat$Style;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ibm/icu/text/TimeZoneFormat$Style;->SPECIFIC_SHORT:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    .line 105
    new-instance v0, Lcom/ibm/icu/text/TimeZoneFormat$Style;

    const-string v1, "RFC822"

    const/4 v7, 0x5

    invoke-direct {v0, v1, v7}, Lcom/ibm/icu/text/TimeZoneFormat$Style;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ibm/icu/text/TimeZoneFormat$Style;->RFC822:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    .line 111
    new-instance v0, Lcom/ibm/icu/text/TimeZoneFormat$Style;

    const-string v1, "LOCALIZED_GMT"

    const/4 v8, 0x6

    invoke-direct {v0, v1, v8}, Lcom/ibm/icu/text/TimeZoneFormat$Style;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ibm/icu/text/TimeZoneFormat$Style;->LOCALIZED_GMT:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    .line 120
    new-instance v0, Lcom/ibm/icu/text/TimeZoneFormat$Style;

    const-string v1, "SPECIFIC_SHORT_COMMONLY_USED"

    const/4 v9, 0x7

    invoke-direct {v0, v1, v9}, Lcom/ibm/icu/text/TimeZoneFormat$Style;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ibm/icu/text/TimeZoneFormat$Style;->SPECIFIC_SHORT_COMMONLY_USED:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    const/16 v1, 0x8

    new-array v1, v1, [Lcom/ibm/icu/text/TimeZoneFormat$Style;

    .line 69
    sget-object v10, Lcom/ibm/icu/text/TimeZoneFormat$Style;->GENERIC_LOCATION:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    aput-object v10, v1, v2

    sget-object v2, Lcom/ibm/icu/text/TimeZoneFormat$Style;->GENERIC_LONG:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    aput-object v2, v1, v3

    sget-object v2, Lcom/ibm/icu/text/TimeZoneFormat$Style;->GENERIC_SHORT:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    aput-object v2, v1, v4

    sget-object v2, Lcom/ibm/icu/text/TimeZoneFormat$Style;->SPECIFIC_LONG:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    aput-object v2, v1, v5

    sget-object v2, Lcom/ibm/icu/text/TimeZoneFormat$Style;->SPECIFIC_SHORT:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    aput-object v2, v1, v6

    sget-object v2, Lcom/ibm/icu/text/TimeZoneFormat$Style;->RFC822:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    aput-object v2, v1, v7

    sget-object v2, Lcom/ibm/icu/text/TimeZoneFormat$Style;->LOCALIZED_GMT:Lcom/ibm/icu/text/TimeZoneFormat$Style;

    aput-object v2, v1, v8

    aput-object v0, v1, v9

    sput-object v1, Lcom/ibm/icu/text/TimeZoneFormat$Style;->$VALUES:[Lcom/ibm/icu/text/TimeZoneFormat$Style;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 69
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ibm/icu/text/TimeZoneFormat$Style;
    .locals 1

    .line 69
    const-class v0, Lcom/ibm/icu/text/TimeZoneFormat$Style;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ibm/icu/text/TimeZoneFormat$Style;

    return-object p0
.end method

.method public static values()[Lcom/ibm/icu/text/TimeZoneFormat$Style;
    .locals 1

    .line 69
    sget-object v0, Lcom/ibm/icu/text/TimeZoneFormat$Style;->$VALUES:[Lcom/ibm/icu/text/TimeZoneFormat$Style;

    invoke-virtual {v0}, [Lcom/ibm/icu/text/TimeZoneFormat$Style;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ibm/icu/text/TimeZoneFormat$Style;

    return-object v0
.end method
