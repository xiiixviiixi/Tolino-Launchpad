.class public final Lde/telekom/epub/business/rxnet/inventory/DownloadModels;
.super Ljava/lang/Object;
.source "DownloadModels.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/rxnet/inventory/DownloadModels$NetDownloadInfo;,
        Lde/telekom/epub/business/rxnet/inventory/DownloadModels$EncryptionInfo;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0004\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0002\u0003\u0004B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002\u00a8\u0006\u0005"
    }
    d2 = {
        "Lde/telekom/epub/business/rxnet/inventory/DownloadModels;",
        "",
        "()V",
        "EncryptionInfo",
        "NetDownloadInfo",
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
.field public static final INSTANCE:Lde/telekom/epub/business/rxnet/inventory/DownloadModels;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/business/rxnet/inventory/DownloadModels;

    invoke-direct {v0}, Lde/telekom/epub/business/rxnet/inventory/DownloadModels;-><init>()V

    sput-object v0, Lde/telekom/epub/business/rxnet/inventory/DownloadModels;->INSTANCE:Lde/telekom/epub/business/rxnet/inventory/DownloadModels;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
