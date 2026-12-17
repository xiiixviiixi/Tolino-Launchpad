.class public Lde/telekom/epub/business/models/familysharing/SharedItem;
.super Ljava/lang/Object;
.source "SharedItem.java"


# instance fields
.field private receivers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/MemberData;",
            ">;"
        }
    .end annotation
.end field

.field private sharer:Lde/telekom/epub/business/models/familysharing/MemberData;

.field private type:Lde/telekom/epub/business/models/familysharing/SharingType;


# direct methods
.method public constructor <init>(Lde/telekom/epub/business/models/familysharing/SharingType;Lde/telekom/epub/business/models/familysharing/MemberData;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/models/familysharing/SharingType;",
            "Lde/telekom/epub/business/models/familysharing/MemberData;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/MemberData;",
            ">;)V"
        }
    .end annotation

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lde/telekom/epub/business/models/familysharing/SharedItem;->type:Lde/telekom/epub/business/models/familysharing/SharingType;

    .line 15
    iput-object p2, p0, Lde/telekom/epub/business/models/familysharing/SharedItem;->sharer:Lde/telekom/epub/business/models/familysharing/MemberData;

    .line 16
    iput-object p3, p0, Lde/telekom/epub/business/models/familysharing/SharedItem;->receivers:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getReceivers()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/MemberData;",
            ">;"
        }
    .end annotation

    .line 36
    iget-object v0, p0, Lde/telekom/epub/business/models/familysharing/SharedItem;->receivers:Ljava/util/List;

    return-object v0
.end method

.method public getSharer()Lde/telekom/epub/business/models/familysharing/MemberData;
    .locals 1

    .line 28
    iget-object v0, p0, Lde/telekom/epub/business/models/familysharing/SharedItem;->sharer:Lde/telekom/epub/business/models/familysharing/MemberData;

    return-object v0
.end method

.method public getType()Lde/telekom/epub/business/models/familysharing/SharingType;
    .locals 1

    .line 20
    iget-object v0, p0, Lde/telekom/epub/business/models/familysharing/SharedItem;->type:Lde/telekom/epub/business/models/familysharing/SharingType;

    return-object v0
.end method

.method public setReceivers(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/MemberData;",
            ">;)V"
        }
    .end annotation

    .line 40
    iput-object p1, p0, Lde/telekom/epub/business/models/familysharing/SharedItem;->receivers:Ljava/util/List;

    return-void
.end method

.method public setSharer(Lde/telekom/epub/business/models/familysharing/MemberData;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lde/telekom/epub/business/models/familysharing/SharedItem;->sharer:Lde/telekom/epub/business/models/familysharing/MemberData;

    return-void
.end method

.method public setType(Lde/telekom/epub/business/models/familysharing/SharingType;)V
    .locals 0

    .line 24
    iput-object p1, p0, Lde/telekom/epub/business/models/familysharing/SharedItem;->type:Lde/telekom/epub/business/models/familysharing/SharingType;

    return-void
.end method
