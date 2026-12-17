.class public final enum Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;
.super Ljava/lang/Enum;
.source "LCPReadiumContentProtection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "LicenseStatus"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

.field public static final enum Active:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

.field public static final enum Cancelled:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

.field public static final enum Expired:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

.field public static final enum InActive:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

.field public static final enum NotStarted:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

.field public static final enum Ready:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

.field public static final enum Returned:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

.field public static final enum Revoked:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

.field public static final enum RevokedProvider:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

.field public static final enum Unknown:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;


# direct methods
.method static constructor <clinit>()V
    .locals 13

    .line 69
    new-instance v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    const-string v1, "Active"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->Active:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    new-instance v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    const-string v1, "Ready"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->Ready:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    new-instance v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    const-string v1, "Cancelled"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->Cancelled:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    new-instance v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    const-string v1, "Returned"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->Returned:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    new-instance v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    const-string v1, "Revoked"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->Revoked:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    new-instance v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    const-string v1, "RevokedProvider"

    const/4 v7, 0x5

    invoke-direct {v0, v1, v7}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->RevokedProvider:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    new-instance v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    const-string v1, "Expired"

    const/4 v8, 0x6

    invoke-direct {v0, v1, v8}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->Expired:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    new-instance v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    const-string v1, "NotStarted"

    const/4 v9, 0x7

    invoke-direct {v0, v1, v9}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->NotStarted:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    new-instance v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    const-string v1, "InActive"

    const/16 v10, 0x8

    invoke-direct {v0, v1, v10}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->InActive:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    new-instance v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    const-string v1, "Unknown"

    const/16 v11, 0x9

    invoke-direct {v0, v1, v11}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->Unknown:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    const/16 v1, 0xa

    new-array v1, v1, [Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    sget-object v12, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->Active:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    aput-object v12, v1, v2

    sget-object v2, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->Ready:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    aput-object v2, v1, v3

    sget-object v2, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->Cancelled:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    aput-object v2, v1, v4

    sget-object v2, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->Returned:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    aput-object v2, v1, v5

    sget-object v2, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->Revoked:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    aput-object v2, v1, v6

    sget-object v2, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->RevokedProvider:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    aput-object v2, v1, v7

    sget-object v2, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->Expired:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    aput-object v2, v1, v8

    sget-object v2, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->NotStarted:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    aput-object v2, v1, v9

    sget-object v2, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->InActive:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    aput-object v2, v1, v10

    aput-object v0, v1, v11

    sput-object v1, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->$VALUES:[Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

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

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;
    .locals 1

    .line 69
    const-class v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;
    .locals 1

    .line 69
    sget-object v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->$VALUES:[Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    invoke-virtual {v0}, [Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    return-object v0
.end method
