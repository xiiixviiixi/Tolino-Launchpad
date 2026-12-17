.class public final Lde/telekom/epub/business/rxnet/inventory/InvModels;
.super Ljava/lang/Object;
.source "InvModels.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/rxnet/inventory/InvModels$InventoryData;,
        Lde/telekom/epub/business/rxnet/inventory/InvModels$PageData;,
        Lde/telekom/epub/business/rxnet/inventory/InvModels$ContentItem;,
        Lde/telekom/epub/business/rxnet/inventory/InvModels$Author;,
        Lde/telekom/epub/business/rxnet/inventory/InvModels$BorrowingInfo;,
        Lde/telekom/epub/business/rxnet/inventory/InvModels$SkotiChapter;,
        Lde/telekom/epub/business/rxnet/inventory/InvModels$FileResource;,
        Lde/telekom/epub/business/rxnet/inventory/InvModels$ResourceType;,
        Lde/telekom/epub/business/rxnet/inventory/InvModels$ContentInfo;,
        Lde/telekom/epub/business/rxnet/inventory/InvModels$SubInfo;,
        Lde/telekom/epub/business/rxnet/inventory/InvModels$DeleteInfo;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\r\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u000b\u0003\u0004\u0005\u0006\u0007\u0008\t\n\u000b\u000c\rB\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002\u00a8\u0006\u000e"
    }
    d2 = {
        "Lde/telekom/epub/business/rxnet/inventory/InvModels;",
        "",
        "()V",
        "Author",
        "BorrowingInfo",
        "ContentInfo",
        "ContentItem",
        "DeleteInfo",
        "FileResource",
        "InventoryData",
        "PageData",
        "ResourceType",
        "SkotiChapter",
        "SubInfo",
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
.field public static final INSTANCE:Lde/telekom/epub/business/rxnet/inventory/InvModels;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/business/rxnet/inventory/InvModels;

    invoke-direct {v0}, Lde/telekom/epub/business/rxnet/inventory/InvModels;-><init>()V

    sput-object v0, Lde/telekom/epub/business/rxnet/inventory/InvModels;->INSTANCE:Lde/telekom/epub/business/rxnet/inventory/InvModels;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
