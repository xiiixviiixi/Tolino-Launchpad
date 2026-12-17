.class public final enum Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;
.super Ljava/lang/Enum;
.source "IWispr.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/hotspot/wispr/IWispr;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "WisprResponseCode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

.field public static final enum LoginFailed:Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

.field public static final enum LoginRequired:Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

.field public static final enum LoginSucceeded:Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

.field public static final enum LogoutSucceeded:Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

.field public static final enum TechnicalError:Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 22
    new-instance v0, Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

    const-string v1, "LoginRequired"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;->LoginRequired:Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

    .line 24
    new-instance v0, Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

    const-string v1, "LoginSucceeded"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;->LoginSucceeded:Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

    .line 26
    new-instance v0, Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

    const-string v1, "LoginFailed"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;->LoginFailed:Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

    .line 28
    new-instance v0, Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

    const-string v1, "LogoutSucceeded"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;->LogoutSucceeded:Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

    .line 30
    new-instance v0, Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

    const-string v1, "TechnicalError"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6}, Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;->TechnicalError:Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

    const/4 v1, 0x5

    new-array v1, v1, [Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

    .line 20
    sget-object v7, Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;->LoginRequired:Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

    aput-object v7, v1, v2

    sget-object v2, Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;->LoginSucceeded:Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

    aput-object v2, v1, v3

    sget-object v2, Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;->LoginFailed:Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

    aput-object v2, v1, v4

    sget-object v2, Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;->LogoutSucceeded:Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

    aput-object v2, v1, v5

    aput-object v0, v1, v6

    sput-object v1, Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;->$VALUES:[Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 20
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;
    .locals 1

    .line 20
    const-class v0, Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;
    .locals 1

    .line 20
    sget-object v0, Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;->$VALUES:[Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

    invoke-virtual {v0}, [Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

    return-object v0
.end method
