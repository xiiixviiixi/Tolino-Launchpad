.class public final enum Lde/telekom/epub/business/TransferType;
.super Ljava/lang/Enum;
.source "DeliverableTransferManager.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/business/TransferType;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\u0004\u0008\u0086\u0001\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002j\u0002\u0008\u0003j\u0002\u0008\u0004\u00a8\u0006\u0005"
    }
    d2 = {
        "Lde/telekom/epub/business/TransferType;",
        "",
        "(Ljava/lang/String;I)V",
        "Upload",
        "Download",
        "ePub_V200_eInk_api19Release"
    }
    k = 0x1
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/business/TransferType;

.field public static final enum Download:Lde/telekom/epub/business/TransferType;

.field public static final enum Upload:Lde/telekom/epub/business/TransferType;


# direct methods
.method private static final synthetic $values()[Lde/telekom/epub/business/TransferType;
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Lde/telekom/epub/business/TransferType;

    sget-object v1, Lde/telekom/epub/business/TransferType;->Upload:Lde/telekom/epub/business/TransferType;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lde/telekom/epub/business/TransferType;->Download:Lde/telekom/epub/business/TransferType;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 875
    new-instance v0, Lde/telekom/epub/business/TransferType;

    const-string v1, "Upload"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/business/TransferType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/TransferType;->Upload:Lde/telekom/epub/business/TransferType;

    .line 876
    new-instance v0, Lde/telekom/epub/business/TransferType;

    const-string v1, "Download"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/business/TransferType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/TransferType;->Download:Lde/telekom/epub/business/TransferType;

    invoke-static {}, Lde/telekom/epub/business/TransferType;->$values()[Lde/telekom/epub/business/TransferType;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/TransferType;->$VALUES:[Lde/telekom/epub/business/TransferType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 874
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/business/TransferType;
    .locals 1

    const-class v0, Lde/telekom/epub/business/TransferType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/business/TransferType;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/business/TransferType;
    .locals 1

    sget-object v0, Lde/telekom/epub/business/TransferType;->$VALUES:[Lde/telekom/epub/business/TransferType;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/business/TransferType;

    return-object v0
.end method
