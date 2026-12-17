.class public abstract enum Lde/telekom/epub/business/types/CorruptContentErrorType;
.super Ljava/lang/Enum;
.source "CorruptContentErrorType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/business/types/CorruptContentErrorType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/business/types/CorruptContentErrorType;

.field public static final enum CoverUndisplayable:Lde/telekom/epub/business/types/CorruptContentErrorType;

.field public static final enum DecryptionError:Lde/telekom/epub/business/types/CorruptContentErrorType;

.field public static final enum EpubUndisplayable:Lde/telekom/epub/business/types/CorruptContentErrorType;

.field public static final enum ImproperClosingOfLastOpenedPublication:Lde/telekom/epub/business/types/CorruptContentErrorType;

.field public static final enum InvalidCdpLink:Lde/telekom/epub/business/types/CorruptContentErrorType;

.field public static final enum Misc:Lde/telekom/epub/business/types/CorruptContentErrorType;

.field public static final enum OutOfMemory:Lde/telekom/epub/business/types/CorruptContentErrorType;

.field public static final enum PdfUndisplayable:Lde/telekom/epub/business/types/CorruptContentErrorType;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    .line 13
    new-instance v0, Lde/telekom/epub/business/types/CorruptContentErrorType$1;

    const-string v1, "OutOfMemory"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/business/types/CorruptContentErrorType$1;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/types/CorruptContentErrorType;->OutOfMemory:Lde/telekom/epub/business/types/CorruptContentErrorType;

    .line 25
    new-instance v0, Lde/telekom/epub/business/types/CorruptContentErrorType$2;

    const-string v1, "DecryptionError"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lde/telekom/epub/business/types/CorruptContentErrorType$2;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/types/CorruptContentErrorType;->DecryptionError:Lde/telekom/epub/business/types/CorruptContentErrorType;

    .line 36
    new-instance v0, Lde/telekom/epub/business/types/CorruptContentErrorType$3;

    const-string v1, "EpubUndisplayable"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lde/telekom/epub/business/types/CorruptContentErrorType$3;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/types/CorruptContentErrorType;->EpubUndisplayable:Lde/telekom/epub/business/types/CorruptContentErrorType;

    .line 48
    new-instance v0, Lde/telekom/epub/business/types/CorruptContentErrorType$4;

    const-string v1, "PdfUndisplayable"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lde/telekom/epub/business/types/CorruptContentErrorType$4;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/types/CorruptContentErrorType;->PdfUndisplayable:Lde/telekom/epub/business/types/CorruptContentErrorType;

    .line 60
    new-instance v0, Lde/telekom/epub/business/types/CorruptContentErrorType$5;

    const-string v1, "CoverUndisplayable"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6}, Lde/telekom/epub/business/types/CorruptContentErrorType$5;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/types/CorruptContentErrorType;->CoverUndisplayable:Lde/telekom/epub/business/types/CorruptContentErrorType;

    .line 71
    new-instance v0, Lde/telekom/epub/business/types/CorruptContentErrorType$6;

    const-string v1, "InvalidCdpLink"

    const/4 v7, 0x5

    invoke-direct {v0, v1, v7}, Lde/telekom/epub/business/types/CorruptContentErrorType$6;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/types/CorruptContentErrorType;->InvalidCdpLink:Lde/telekom/epub/business/types/CorruptContentErrorType;

    .line 82
    new-instance v0, Lde/telekom/epub/business/types/CorruptContentErrorType$7;

    const-string v1, "ImproperClosingOfLastOpenedPublication"

    const/4 v8, 0x6

    invoke-direct {v0, v1, v8}, Lde/telekom/epub/business/types/CorruptContentErrorType$7;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/types/CorruptContentErrorType;->ImproperClosingOfLastOpenedPublication:Lde/telekom/epub/business/types/CorruptContentErrorType;

    .line 93
    new-instance v0, Lde/telekom/epub/business/types/CorruptContentErrorType$8;

    const-string v1, "Misc"

    const/4 v9, 0x7

    invoke-direct {v0, v1, v9}, Lde/telekom/epub/business/types/CorruptContentErrorType$8;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/types/CorruptContentErrorType;->Misc:Lde/telekom/epub/business/types/CorruptContentErrorType;

    const/16 v1, 0x8

    new-array v1, v1, [Lde/telekom/epub/business/types/CorruptContentErrorType;

    .line 8
    sget-object v10, Lde/telekom/epub/business/types/CorruptContentErrorType;->OutOfMemory:Lde/telekom/epub/business/types/CorruptContentErrorType;

    aput-object v10, v1, v2

    sget-object v2, Lde/telekom/epub/business/types/CorruptContentErrorType;->DecryptionError:Lde/telekom/epub/business/types/CorruptContentErrorType;

    aput-object v2, v1, v3

    sget-object v2, Lde/telekom/epub/business/types/CorruptContentErrorType;->EpubUndisplayable:Lde/telekom/epub/business/types/CorruptContentErrorType;

    aput-object v2, v1, v4

    sget-object v2, Lde/telekom/epub/business/types/CorruptContentErrorType;->PdfUndisplayable:Lde/telekom/epub/business/types/CorruptContentErrorType;

    aput-object v2, v1, v5

    sget-object v2, Lde/telekom/epub/business/types/CorruptContentErrorType;->CoverUndisplayable:Lde/telekom/epub/business/types/CorruptContentErrorType;

    aput-object v2, v1, v6

    sget-object v2, Lde/telekom/epub/business/types/CorruptContentErrorType;->InvalidCdpLink:Lde/telekom/epub/business/types/CorruptContentErrorType;

    aput-object v2, v1, v7

    sget-object v2, Lde/telekom/epub/business/types/CorruptContentErrorType;->ImproperClosingOfLastOpenedPublication:Lde/telekom/epub/business/types/CorruptContentErrorType;

    aput-object v2, v1, v8

    aput-object v0, v1, v9

    sput-object v1, Lde/telekom/epub/business/types/CorruptContentErrorType;->$VALUES:[Lde/telekom/epub/business/types/CorruptContentErrorType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 8
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;ILde/telekom/epub/business/types/CorruptContentErrorType$1;)V
    .locals 0

    .line 8
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/business/types/CorruptContentErrorType;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/business/types/CorruptContentErrorType;
    .locals 1

    .line 8
    const-class v0, Lde/telekom/epub/business/types/CorruptContentErrorType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/business/types/CorruptContentErrorType;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/business/types/CorruptContentErrorType;
    .locals 1

    .line 8
    sget-object v0, Lde/telekom/epub/business/types/CorruptContentErrorType;->$VALUES:[Lde/telekom/epub/business/types/CorruptContentErrorType;

    invoke-virtual {v0}, [Lde/telekom/epub/business/types/CorruptContentErrorType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/business/types/CorruptContentErrorType;

    return-object v0
.end method


# virtual methods
.method public abstract toInt()I
.end method
