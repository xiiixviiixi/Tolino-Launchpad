.class public Lde/telekom/epub/business/models/familysharing/ShareData;
.super Ljava/lang/Object;
.source "ShareData.java"


# instance fields
.field private receiver:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "receiverMembershipId"
    .end annotation
.end field

.field private uuid:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "inventoryUuid"
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    iput-object p1, p0, Lde/telekom/epub/business/models/familysharing/ShareData;->uuid:Ljava/lang/String;

    .line 9
    iput-object p2, p0, Lde/telekom/epub/business/models/familysharing/ShareData;->receiver:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getReceiver()Ljava/lang/String;
    .locals 1

    .line 18
    iget-object v0, p0, Lde/telekom/epub/business/models/familysharing/ShareData;->receiver:Ljava/lang/String;

    return-object v0
.end method

.method public getUuid()Ljava/lang/String;
    .locals 1

    .line 26
    iget-object v0, p0, Lde/telekom/epub/business/models/familysharing/ShareData;->uuid:Ljava/lang/String;

    return-object v0
.end method

.method public setReceiver(Ljava/lang/String;)V
    .locals 0

    .line 22
    iput-object p1, p0, Lde/telekom/epub/business/models/familysharing/ShareData;->receiver:Ljava/lang/String;

    return-void
.end method

.method public setUuid(Ljava/lang/String;)V
    .locals 0

    .line 30
    iput-object p1, p0, Lde/telekom/epub/business/models/familysharing/ShareData;->uuid:Ljava/lang/String;

    return-void
.end method
