.class public final enum Lde/telekom/epub/business/models/familysharing/SharingType;
.super Ljava/lang/Enum;
.source "SharingType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/business/models/familysharing/SharingType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/business/models/familysharing/SharingType;

.field public static final enum None:Lde/telekom/epub/business/models/familysharing/SharingType;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = ""
    .end annotation
.end field

.field public static final enum Received:Lde/telekom/epub/business/models/familysharing/SharingType;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "RECEIVED"
    .end annotation
.end field

.field public static final enum Shared:Lde/telekom/epub/business/models/familysharing/SharingType;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "SHARED"
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 6
    new-instance v0, Lde/telekom/epub/business/models/familysharing/SharingType;

    const-string v1, "None"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/business/models/familysharing/SharingType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/models/familysharing/SharingType;->None:Lde/telekom/epub/business/models/familysharing/SharingType;

    .line 8
    new-instance v0, Lde/telekom/epub/business/models/familysharing/SharingType;

    const-string v1, "Received"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lde/telekom/epub/business/models/familysharing/SharingType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/models/familysharing/SharingType;->Received:Lde/telekom/epub/business/models/familysharing/SharingType;

    .line 10
    new-instance v0, Lde/telekom/epub/business/models/familysharing/SharingType;

    const-string v1, "Shared"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lde/telekom/epub/business/models/familysharing/SharingType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/models/familysharing/SharingType;->Shared:Lde/telekom/epub/business/models/familysharing/SharingType;

    const/4 v1, 0x3

    new-array v1, v1, [Lde/telekom/epub/business/models/familysharing/SharingType;

    .line 5
    sget-object v5, Lde/telekom/epub/business/models/familysharing/SharingType;->None:Lde/telekom/epub/business/models/familysharing/SharingType;

    aput-object v5, v1, v2

    sget-object v2, Lde/telekom/epub/business/models/familysharing/SharingType;->Received:Lde/telekom/epub/business/models/familysharing/SharingType;

    aput-object v2, v1, v3

    aput-object v0, v1, v4

    sput-object v1, Lde/telekom/epub/business/models/familysharing/SharingType;->$VALUES:[Lde/telekom/epub/business/models/familysharing/SharingType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 5
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static fromString(Ljava/lang/String;)Lde/telekom/epub/business/models/familysharing/SharingType;
    .locals 1

    if-eqz p0, :cond_3

    .line 14
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "RECEIVED"

    .line 16
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 17
    sget-object p0, Lde/telekom/epub/business/models/familysharing/SharingType;->Received:Lde/telekom/epub/business/models/familysharing/SharingType;

    return-object p0

    :cond_1
    const-string v0, "SHARED"

    .line 18
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 19
    sget-object p0, Lde/telekom/epub/business/models/familysharing/SharingType;->Shared:Lde/telekom/epub/business/models/familysharing/SharingType;

    return-object p0

    .line 21
    :cond_2
    sget-object p0, Lde/telekom/epub/business/models/familysharing/SharingType;->None:Lde/telekom/epub/business/models/familysharing/SharingType;

    return-object p0

    .line 15
    :cond_3
    :goto_0
    sget-object p0, Lde/telekom/epub/business/models/familysharing/SharingType;->None:Lde/telekom/epub/business/models/familysharing/SharingType;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/business/models/familysharing/SharingType;
    .locals 1

    .line 5
    const-class v0, Lde/telekom/epub/business/models/familysharing/SharingType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/business/models/familysharing/SharingType;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/business/models/familysharing/SharingType;
    .locals 1

    .line 5
    sget-object v0, Lde/telekom/epub/business/models/familysharing/SharingType;->$VALUES:[Lde/telekom/epub/business/models/familysharing/SharingType;

    invoke-virtual {v0}, [Lde/telekom/epub/business/models/familysharing/SharingType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/business/models/familysharing/SharingType;

    return-object v0
.end method
