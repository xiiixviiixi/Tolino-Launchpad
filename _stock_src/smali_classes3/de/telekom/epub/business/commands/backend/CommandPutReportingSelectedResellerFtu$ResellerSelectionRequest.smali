.class Lde/telekom/epub/business/commands/backend/CommandPutReportingSelectedResellerFtu$ResellerSelectionRequest;
.super Ljava/lang/Object;
.source "CommandPutReportingSelectedResellerFtu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/commands/backend/CommandPutReportingSelectedResellerFtu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ResellerSelectionRequest"
.end annotation


# instance fields
.field hardwareId:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "hardwareId"
    .end annotation
.end field

.field promoShopId:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "promoShopId"
    .end annotation
.end field

.field resellerId:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "resellerId"
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/business/commands/backend/CommandPutReportingSelectedResellerFtu$1;)V
    .locals 0

    .line 96
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandPutReportingSelectedResellerFtu$ResellerSelectionRequest;-><init>()V

    return-void
.end method
