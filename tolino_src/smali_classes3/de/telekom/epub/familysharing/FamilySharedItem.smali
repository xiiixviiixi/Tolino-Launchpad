.class public Lde/telekom/epub/familysharing/FamilySharedItem;
.super Ljava/lang/Object;
.source "FamilySharedItem.java"


# instance fields
.field public publicationId:Ljava/lang/String;

.field public receivers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/MemberData;",
            ">;"
        }
    .end annotation
.end field

.field public sharer:Lde/telekom/epub/business/models/familysharing/MemberData;

.field public type:Lde/telekom/epub/business/models/familysharing/SharingType;


# direct methods
.method public constructor <init>(Lde/telekom/epub/business/models/familysharing/SharingType;Ljava/lang/String;Lde/telekom/epub/business/models/familysharing/MemberData;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/models/familysharing/SharingType;",
            "Ljava/lang/String;",
            "Lde/telekom/epub/business/models/familysharing/MemberData;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/MemberData;",
            ">;)V"
        }
    .end annotation

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharedItem;->type:Lde/telekom/epub/business/models/familysharing/SharingType;

    .line 16
    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharedItem;->publicationId:Ljava/lang/String;

    .line 17
    iput-object p3, p0, Lde/telekom/epub/familysharing/FamilySharedItem;->sharer:Lde/telekom/epub/business/models/familysharing/MemberData;

    .line 18
    iput-object p4, p0, Lde/telekom/epub/familysharing/FamilySharedItem;->receivers:Ljava/util/List;

    return-void
.end method
