.class public final enum Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;
.super Ljava/lang/Enum;
.source "InvModels.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/rxnet/inventory/InvModels;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ResourceType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\u0006\u0008\u0086\u0001\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002j\u0002\u0008\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005j\u0002\u0008\u0006\u00a8\u0006\u0007"
    }
    d2 = {
        "Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;",
        "",
        "(Ljava/lang/String;I)V",
        "COVER_IMAGE",
        "PREVIEW",
        "SCALEDCOVER",
        "FRONTCOVERIMAGE",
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
.field private static final synthetic $VALUES:[Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;

.field public static final enum COVER_IMAGE:Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;

.field public static final enum FRONTCOVERIMAGE:Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;

.field public static final enum PREVIEW:Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;

.field public static final enum SCALEDCOVER:Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;


# direct methods
.method private static final synthetic $values()[Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;

    sget-object v1, Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;->COVER_IMAGE:Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;->PREVIEW:Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;->SCALEDCOVER:Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;->FRONTCOVERIMAGE:Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 389
    new-instance v0, Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;

    const-string v1, "COVER_IMAGE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;->COVER_IMAGE:Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;

    new-instance v0, Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;

    const-string v1, "PREVIEW"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;->PREVIEW:Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;

    new-instance v0, Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;

    const-string v1, "SCALEDCOVER"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;->SCALEDCOVER:Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;

    new-instance v0, Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;

    const-string v1, "FRONTCOVERIMAGE"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;->FRONTCOVERIMAGE:Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;

    invoke-static {}, Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;->$values()[Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;->$VALUES:[Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 388
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;
    .locals 1

    const-class v0, Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;
    .locals 1

    sget-object v0, Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;->$VALUES:[Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;

    return-object v0
.end method
