.class public final synthetic Lde/telekom/epub/business/rxnet/inventory/InvModels$ContentItem$WhenMappings;
.super Ljava/lang/Object;
.source "InvModels.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/rxnet/inventory/InvModels$ContentItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1001
    name = "WhenMappings"
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# static fields
.field public static final synthetic $EnumSwitchMapping$0:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    invoke-static {}, Lde/telekom/epub/reader/model/EncryptionType;->values()[Lde/telekom/epub/reader/model/EncryptionType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sget-object v1, Lde/telekom/epub/reader/model/EncryptionType;->UNPROTECTED:Lde/telekom/epub/reader/model/EncryptionType;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/EncryptionType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1

    sget-object v1, Lde/telekom/epub/reader/model/EncryptionType;->WATERMARK:Lde/telekom/epub/reader/model/EncryptionType;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/EncryptionType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1

    sget-object v1, Lde/telekom/epub/reader/model/EncryptionType;->TOLINO_ENCRYPTION:Lde/telekom/epub/reader/model/EncryptionType;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/EncryptionType;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1

    sget-object v1, Lde/telekom/epub/reader/model/EncryptionType;->ADOBE_DRM:Lde/telekom/epub/reader/model/EncryptionType;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/EncryptionType;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1

    sget-object v1, Lde/telekom/epub/reader/model/EncryptionType;->KOBO_ENCRYPTED:Lde/telekom/epub/reader/model/EncryptionType;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/EncryptionType;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1

    sput-object v0, Lde/telekom/epub/business/rxnet/inventory/InvModels$ContentItem$WhenMappings;->$EnumSwitchMapping$0:[I

    return-void
.end method
