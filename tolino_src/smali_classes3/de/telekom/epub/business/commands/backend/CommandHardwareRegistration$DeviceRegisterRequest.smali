.class Lde/telekom/epub/business/commands/backend/CommandHardwareRegistration$DeviceRegisterRequest;
.super Ljava/lang/Object;
.source "CommandHardwareRegistration.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/commands/backend/CommandHardwareRegistration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DeviceRegisterRequest"
.end annotation


# instance fields
.field hardwareName:Ljava/lang/String;

.field module:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/business/commands/backend/CommandHardwareRegistration$1;)V
    .locals 0

    .line 117
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandHardwareRegistration$DeviceRegisterRequest;-><init>()V

    return-void
.end method
