.class public final synthetic Lde/telekom/epub/ui/dialog/TransferDialog$WhenMappings;
.super Ljava/lang/Object;
.source "TransferDialog.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/dialog/TransferDialog;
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

.field public static final synthetic $EnumSwitchMapping$1:[I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    invoke-static {}, Lde/telekom/epub/business/TransferType;->values()[Lde/telekom/epub/business/TransferType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sget-object v1, Lde/telekom/epub/business/TransferType;->Download:Lde/telekom/epub/business/TransferType;

    invoke-virtual {v1}, Lde/telekom/epub/business/TransferType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1

    sget-object v1, Lde/telekom/epub/business/TransferType;->Upload:Lde/telekom/epub/business/TransferType;

    invoke-virtual {v1}, Lde/telekom/epub/business/TransferType;->ordinal()I

    move-result v1

    const/4 v3, 0x2

    aput v3, v0, v1

    sput-object v0, Lde/telekom/epub/ui/dialog/TransferDialog$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-static {}, Lde/telekom/epub/business/types/DocumentType;->values()[Lde/telekom/epub/business/types/DocumentType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v1}, Lde/telekom/epub/business/types/DocumentType;->ordinal()I

    move-result v1

    aput v2, v0, v1

    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->pdf:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v1}, Lde/telekom/epub/business/types/DocumentType;->ordinal()I

    move-result v1

    aput v3, v0, v1

    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->txt:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v1}, Lde/telekom/epub/business/types/DocumentType;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1

    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->acsm:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v1}, Lde/telekom/epub/business/types/DocumentType;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1

    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->lcpl:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v1}, Lde/telekom/epub/business/types/DocumentType;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1

    sput-object v0, Lde/telekom/epub/ui/dialog/TransferDialog$WhenMappings;->$EnumSwitchMapping$1:[I

    return-void
.end method
