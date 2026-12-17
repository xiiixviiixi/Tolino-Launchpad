.class final enum Lcom/ibm/icu/impl/ICULogger$LOGGER_STATUS;
.super Ljava/lang/Enum;
.source "ICULogger.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/impl/ICULogger;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "LOGGER_STATUS"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ibm/icu/impl/ICULogger$LOGGER_STATUS;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ibm/icu/impl/ICULogger$LOGGER_STATUS;

.field public static final enum NULL:Lcom/ibm/icu/impl/ICULogger$LOGGER_STATUS;

.field public static final enum OFF:Lcom/ibm/icu/impl/ICULogger$LOGGER_STATUS;

.field public static final enum ON:Lcom/ibm/icu/impl/ICULogger$LOGGER_STATUS;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 61
    new-instance v0, Lcom/ibm/icu/impl/ICULogger$LOGGER_STATUS;

    const-string v1, "ON"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/ibm/icu/impl/ICULogger$LOGGER_STATUS;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ibm/icu/impl/ICULogger$LOGGER_STATUS;->ON:Lcom/ibm/icu/impl/ICULogger$LOGGER_STATUS;

    new-instance v0, Lcom/ibm/icu/impl/ICULogger$LOGGER_STATUS;

    const-string v1, "OFF"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lcom/ibm/icu/impl/ICULogger$LOGGER_STATUS;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ibm/icu/impl/ICULogger$LOGGER_STATUS;->OFF:Lcom/ibm/icu/impl/ICULogger$LOGGER_STATUS;

    new-instance v0, Lcom/ibm/icu/impl/ICULogger$LOGGER_STATUS;

    const-string v1, "NULL"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lcom/ibm/icu/impl/ICULogger$LOGGER_STATUS;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ibm/icu/impl/ICULogger$LOGGER_STATUS;->NULL:Lcom/ibm/icu/impl/ICULogger$LOGGER_STATUS;

    const/4 v1, 0x3

    new-array v1, v1, [Lcom/ibm/icu/impl/ICULogger$LOGGER_STATUS;

    sget-object v5, Lcom/ibm/icu/impl/ICULogger$LOGGER_STATUS;->ON:Lcom/ibm/icu/impl/ICULogger$LOGGER_STATUS;

    aput-object v5, v1, v2

    sget-object v2, Lcom/ibm/icu/impl/ICULogger$LOGGER_STATUS;->OFF:Lcom/ibm/icu/impl/ICULogger$LOGGER_STATUS;

    aput-object v2, v1, v3

    aput-object v0, v1, v4

    sput-object v1, Lcom/ibm/icu/impl/ICULogger$LOGGER_STATUS;->$VALUES:[Lcom/ibm/icu/impl/ICULogger$LOGGER_STATUS;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 61
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ibm/icu/impl/ICULogger$LOGGER_STATUS;
    .locals 1

    .line 61
    const-class v0, Lcom/ibm/icu/impl/ICULogger$LOGGER_STATUS;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ibm/icu/impl/ICULogger$LOGGER_STATUS;

    return-object p0
.end method

.method public static values()[Lcom/ibm/icu/impl/ICULogger$LOGGER_STATUS;
    .locals 1

    .line 61
    sget-object v0, Lcom/ibm/icu/impl/ICULogger$LOGGER_STATUS;->$VALUES:[Lcom/ibm/icu/impl/ICULogger$LOGGER_STATUS;

    invoke-virtual {v0}, [Lcom/ibm/icu/impl/ICULogger$LOGGER_STATUS;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ibm/icu/impl/ICULogger$LOGGER_STATUS;

    return-object v0
.end method
