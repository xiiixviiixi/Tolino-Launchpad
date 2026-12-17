.class public final enum Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;
.super Ljava/lang/Enum;
.source "ConnectionCheck.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/utils/wifi/ConnectionCheck;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ConnState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

.field public static final enum CANCELED:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

.field public static final enum HAS_INTERNET:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

.field public static final enum IDLE:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

.field public static final enum WIFI_NOT_CONNECTED:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

.field public static final enum WIFI_NOT_ENABLED:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

.field public static final enum WIFI_NO_INTERNET:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

.field public static final enum WIFI_RETRY_FAILED:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 129
    new-instance v0, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    const-string v1, "IDLE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;->IDLE:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    new-instance v0, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    const-string v1, "WIFI_NOT_ENABLED"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;->WIFI_NOT_ENABLED:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    new-instance v0, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    const-string v1, "WIFI_NOT_CONNECTED"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;->WIFI_NOT_CONNECTED:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    .line 130
    new-instance v0, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    const-string v1, "WIFI_NO_INTERNET"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;->WIFI_NO_INTERNET:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    new-instance v0, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    const-string v1, "WIFI_RETRY_FAILED"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6}, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;->WIFI_RETRY_FAILED:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    new-instance v0, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    const-string v1, "HAS_INTERNET"

    const/4 v7, 0x5

    invoke-direct {v0, v1, v7}, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;->HAS_INTERNET:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    new-instance v0, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    const-string v1, "CANCELED"

    const/4 v8, 0x6

    invoke-direct {v0, v1, v8}, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;->CANCELED:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    const/4 v1, 0x7

    new-array v1, v1, [Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    .line 128
    sget-object v9, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;->IDLE:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    aput-object v9, v1, v2

    sget-object v2, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;->WIFI_NOT_ENABLED:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    aput-object v2, v1, v3

    sget-object v2, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;->WIFI_NOT_CONNECTED:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    aput-object v2, v1, v4

    sget-object v2, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;->WIFI_NO_INTERNET:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    aput-object v2, v1, v5

    sget-object v2, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;->WIFI_RETRY_FAILED:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    aput-object v2, v1, v6

    sget-object v2, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;->HAS_INTERNET:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    aput-object v2, v1, v7

    aput-object v0, v1, v8

    sput-object v1, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;->$VALUES:[Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 128
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;
    .locals 1

    .line 128
    const-class v0, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;
    .locals 1

    .line 128
    sget-object v0, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;->$VALUES:[Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    invoke-virtual {v0}, [Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    return-object v0
.end method
