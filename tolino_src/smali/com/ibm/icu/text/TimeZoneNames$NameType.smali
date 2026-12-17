.class public final enum Lcom/ibm/icu/text/TimeZoneNames$NameType;
.super Ljava/lang/Enum;
.source "TimeZoneNames.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/text/TimeZoneNames;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "NameType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ibm/icu/text/TimeZoneNames$NameType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ibm/icu/text/TimeZoneNames$NameType;

.field public static final enum LONG_DAYLIGHT:Lcom/ibm/icu/text/TimeZoneNames$NameType;

.field public static final enum LONG_GENERIC:Lcom/ibm/icu/text/TimeZoneNames$NameType;

.field public static final enum LONG_STANDARD:Lcom/ibm/icu/text/TimeZoneNames$NameType;

.field public static final enum SHORT_DAYLIGHT:Lcom/ibm/icu/text/TimeZoneNames$NameType;

.field public static final enum SHORT_DAYLIGHT_COMMONLY_USED:Lcom/ibm/icu/text/TimeZoneNames$NameType;

.field public static final enum SHORT_GENERIC:Lcom/ibm/icu/text/TimeZoneNames$NameType;

.field public static final enum SHORT_STANDARD:Lcom/ibm/icu/text/TimeZoneNames$NameType;

.field public static final enum SHORT_STANDARD_COMMONLY_USED:Lcom/ibm/icu/text/TimeZoneNames$NameType;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    .line 86
    new-instance v0, Lcom/ibm/icu/text/TimeZoneNames$NameType;

    const-string v1, "LONG_GENERIC"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/ibm/icu/text/TimeZoneNames$NameType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ibm/icu/text/TimeZoneNames$NameType;->LONG_GENERIC:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    .line 93
    new-instance v0, Lcom/ibm/icu/text/TimeZoneNames$NameType;

    const-string v1, "LONG_STANDARD"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lcom/ibm/icu/text/TimeZoneNames$NameType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ibm/icu/text/TimeZoneNames$NameType;->LONG_STANDARD:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    .line 100
    new-instance v0, Lcom/ibm/icu/text/TimeZoneNames$NameType;

    const-string v1, "LONG_DAYLIGHT"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lcom/ibm/icu/text/TimeZoneNames$NameType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ibm/icu/text/TimeZoneNames$NameType;->LONG_DAYLIGHT:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    .line 107
    new-instance v0, Lcom/ibm/icu/text/TimeZoneNames$NameType;

    const-string v1, "SHORT_GENERIC"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lcom/ibm/icu/text/TimeZoneNames$NameType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ibm/icu/text/TimeZoneNames$NameType;->SHORT_GENERIC:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    .line 114
    new-instance v0, Lcom/ibm/icu/text/TimeZoneNames$NameType;

    const-string v1, "SHORT_STANDARD"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6}, Lcom/ibm/icu/text/TimeZoneNames$NameType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ibm/icu/text/TimeZoneNames$NameType;->SHORT_STANDARD:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    .line 121
    new-instance v0, Lcom/ibm/icu/text/TimeZoneNames$NameType;

    const-string v1, "SHORT_DAYLIGHT"

    const/4 v7, 0x5

    invoke-direct {v0, v1, v7}, Lcom/ibm/icu/text/TimeZoneNames$NameType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ibm/icu/text/TimeZoneNames$NameType;->SHORT_DAYLIGHT:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    .line 130
    new-instance v0, Lcom/ibm/icu/text/TimeZoneNames$NameType;

    const-string v1, "SHORT_STANDARD_COMMONLY_USED"

    const/4 v8, 0x6

    invoke-direct {v0, v1, v8}, Lcom/ibm/icu/text/TimeZoneNames$NameType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ibm/icu/text/TimeZoneNames$NameType;->SHORT_STANDARD_COMMONLY_USED:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    .line 139
    new-instance v0, Lcom/ibm/icu/text/TimeZoneNames$NameType;

    const-string v1, "SHORT_DAYLIGHT_COMMONLY_USED"

    const/4 v9, 0x7

    invoke-direct {v0, v1, v9}, Lcom/ibm/icu/text/TimeZoneNames$NameType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ibm/icu/text/TimeZoneNames$NameType;->SHORT_DAYLIGHT_COMMONLY_USED:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    const/16 v1, 0x8

    new-array v1, v1, [Lcom/ibm/icu/text/TimeZoneNames$NameType;

    .line 79
    sget-object v10, Lcom/ibm/icu/text/TimeZoneNames$NameType;->LONG_GENERIC:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    aput-object v10, v1, v2

    sget-object v2, Lcom/ibm/icu/text/TimeZoneNames$NameType;->LONG_STANDARD:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    aput-object v2, v1, v3

    sget-object v2, Lcom/ibm/icu/text/TimeZoneNames$NameType;->LONG_DAYLIGHT:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    aput-object v2, v1, v4

    sget-object v2, Lcom/ibm/icu/text/TimeZoneNames$NameType;->SHORT_GENERIC:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    aput-object v2, v1, v5

    sget-object v2, Lcom/ibm/icu/text/TimeZoneNames$NameType;->SHORT_STANDARD:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    aput-object v2, v1, v6

    sget-object v2, Lcom/ibm/icu/text/TimeZoneNames$NameType;->SHORT_DAYLIGHT:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    aput-object v2, v1, v7

    sget-object v2, Lcom/ibm/icu/text/TimeZoneNames$NameType;->SHORT_STANDARD_COMMONLY_USED:Lcom/ibm/icu/text/TimeZoneNames$NameType;

    aput-object v2, v1, v8

    aput-object v0, v1, v9

    sput-object v1, Lcom/ibm/icu/text/TimeZoneNames$NameType;->$VALUES:[Lcom/ibm/icu/text/TimeZoneNames$NameType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 79
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ibm/icu/text/TimeZoneNames$NameType;
    .locals 1

    .line 79
    const-class v0, Lcom/ibm/icu/text/TimeZoneNames$NameType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ibm/icu/text/TimeZoneNames$NameType;

    return-object p0
.end method

.method public static values()[Lcom/ibm/icu/text/TimeZoneNames$NameType;
    .locals 1

    .line 79
    sget-object v0, Lcom/ibm/icu/text/TimeZoneNames$NameType;->$VALUES:[Lcom/ibm/icu/text/TimeZoneNames$NameType;

    invoke-virtual {v0}, [Lcom/ibm/icu/text/TimeZoneNames$NameType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ibm/icu/text/TimeZoneNames$NameType;

    return-object v0
.end method
