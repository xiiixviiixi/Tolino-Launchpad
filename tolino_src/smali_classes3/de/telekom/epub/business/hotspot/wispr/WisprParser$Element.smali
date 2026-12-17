.class final enum Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;
.super Ljava/lang/Enum;
.source "WisprParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/hotspot/wispr/WisprParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "Element"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;

.field public static final enum messagetype:Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;

.field public static final enum responsecode:Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 30
    new-instance v0, Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;

    const-string v1, "messagetype"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;->messagetype:Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;

    .line 33
    new-instance v0, Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;

    const-string v1, "responsecode"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;->responsecode:Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;

    const/4 v1, 0x2

    new-array v1, v1, [Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;

    .line 28
    sget-object v4, Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;->messagetype:Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;

    aput-object v4, v1, v2

    aput-object v0, v1, v3

    sput-object v1, Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;->$VALUES:[Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 28
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;
    .locals 1

    .line 28
    const-class v0, Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;
    .locals 1

    .line 28
    sget-object v0, Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;->$VALUES:[Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;

    invoke-virtual {v0}, [Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;

    return-object v0
.end method
