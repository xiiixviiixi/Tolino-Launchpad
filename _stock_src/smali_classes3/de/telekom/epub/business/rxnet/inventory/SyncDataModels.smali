.class public final Lde/telekom/epub/business/rxnet/inventory/SyncDataModels;
.super Ljava/lang/Object;
.source "SyncDataModels.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncData;,
        Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Patch;,
        Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Comment;,
        Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Bookmark;,
        Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Dogear;,
        Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Tag;,
        Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Syncable;,
        Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Revision;,
        Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$MixedSyncTypes;,
        Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$Conflict;,
        Lde/telekom/epub/business/rxnet/inventory/SyncDataModels$SyncInfo;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\r\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u000b\u0003\u0004\u0005\u0006\u0007\u0008\t\n\u000b\u000c\rB\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002\u00a8\u0006\u000e"
    }
    d2 = {
        "Lde/telekom/epub/business/rxnet/inventory/SyncDataModels;",
        "",
        "()V",
        "Bookmark",
        "Comment",
        "Conflict",
        "Dogear",
        "MixedSyncTypes",
        "Patch",
        "Revision",
        "SyncData",
        "SyncInfo",
        "Syncable",
        "Tag",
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
.field public static final INSTANCE:Lde/telekom/epub/business/rxnet/inventory/SyncDataModels;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels;

    invoke-direct {v0}, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels;-><init>()V

    sput-object v0, Lde/telekom/epub/business/rxnet/inventory/SyncDataModels;->INSTANCE:Lde/telekom/epub/business/rxnet/inventory/SyncDataModels;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
