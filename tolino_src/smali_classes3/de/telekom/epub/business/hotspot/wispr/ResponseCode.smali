.class public final enum Lde/telekom/epub/business/hotspot/wispr/ResponseCode;
.super Ljava/lang/Enum;
.source "ResponseCode.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/business/hotspot/wispr/ResponseCode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

.field public static final enum AuthenticationPending:Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

.field public static final enum GatewayError:Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

.field public static final enum LoginFailed:Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

.field public static final enum LoginSucceeded:Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

.field public static final enum LogoffSucceeded:Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

.field public static final enum NoError:Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

.field public static final enum RadiusError:Lde/telekom/epub/business/hotspot/wispr/ResponseCode;


# instance fields
.field private mCode:I


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 19
    new-instance v0, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

    const-string v1, "NoError"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;->NoError:Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

    .line 22
    new-instance v0, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

    const-string v1, "LoginSucceeded"

    const/4 v3, 0x1

    const/16 v4, 0x32

    invoke-direct {v0, v1, v3, v4}, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;->LoginSucceeded:Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

    .line 25
    new-instance v0, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

    const-string v1, "LoginFailed"

    const/4 v4, 0x2

    const/16 v5, 0x64

    invoke-direct {v0, v1, v4, v5}, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;->LoginFailed:Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

    .line 28
    new-instance v0, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

    const-string v1, "RadiusError"

    const/4 v5, 0x3

    const/16 v6, 0x66

    invoke-direct {v0, v1, v5, v6}, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;->RadiusError:Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

    .line 31
    new-instance v0, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

    const-string v1, "LogoffSucceeded"

    const/4 v6, 0x4

    const/16 v7, 0x96

    invoke-direct {v0, v1, v6, v7}, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;->LogoffSucceeded:Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

    .line 34
    new-instance v0, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

    const-string v1, "AuthenticationPending"

    const/4 v7, 0x5

    const/16 v8, 0xc9

    invoke-direct {v0, v1, v7, v8}, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;->AuthenticationPending:Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

    .line 37
    new-instance v0, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

    const-string v1, "GatewayError"

    const/4 v8, 0x6

    const/16 v9, 0xff

    invoke-direct {v0, v1, v8, v9}, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;->GatewayError:Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

    const/4 v1, 0x7

    new-array v1, v1, [Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

    .line 16
    sget-object v9, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;->NoError:Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

    aput-object v9, v1, v2

    sget-object v2, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;->LoginSucceeded:Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

    aput-object v2, v1, v3

    sget-object v2, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;->LoginFailed:Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

    aput-object v2, v1, v4

    sget-object v2, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;->RadiusError:Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

    aput-object v2, v1, v5

    sget-object v2, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;->LogoffSucceeded:Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

    aput-object v2, v1, v6

    sget-object v2, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;->AuthenticationPending:Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

    aput-object v2, v1, v7

    aput-object v0, v1, v8

    sput-object v1, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;->$VALUES:[Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 49
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 50
    iput p3, p0, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;->mCode:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/business/hotspot/wispr/ResponseCode;
    .locals 1

    .line 16
    const-class v0, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/business/hotspot/wispr/ResponseCode;
    .locals 1

    .line 16
    sget-object v0, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;->$VALUES:[Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

    invoke-virtual {v0}, [Lde/telekom/epub/business/hotspot/wispr/ResponseCode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

    return-object v0
.end method


# virtual methods
.method public getCode()I
    .locals 1

    .line 60
    iget v0, p0, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;->mCode:I

    return v0
.end method
