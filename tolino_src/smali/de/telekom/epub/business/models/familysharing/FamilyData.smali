.class public Lde/telekom/epub/business/models/familysharing/FamilyData;
.super Ljava/lang/Object;
.source "FamilyData.java"


# instance fields
.field private maxMembers:Ljava/lang/Integer;

.field private members:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/MemberData;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 9
    iput-object v0, p0, Lde/telekom/epub/business/models/familysharing/FamilyData;->members:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getMaxMembers()Ljava/lang/Integer;
    .locals 1

    .line 12
    iget-object v0, p0, Lde/telekom/epub/business/models/familysharing/FamilyData;->maxMembers:Ljava/lang/Integer;

    return-object v0
.end method

.method public getMembers()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/MemberData;",
            ">;"
        }
    .end annotation

    .line 20
    iget-object v0, p0, Lde/telekom/epub/business/models/familysharing/FamilyData;->members:Ljava/util/List;

    return-object v0
.end method

.method public setMaxMembers(Ljava/lang/Integer;)V
    .locals 0

    .line 16
    iput-object p1, p0, Lde/telekom/epub/business/models/familysharing/FamilyData;->maxMembers:Ljava/lang/Integer;

    return-void
.end method

.method public setMembers(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/MemberData;",
            ">;)V"
        }
    .end annotation

    .line 24
    iput-object p1, p0, Lde/telekom/epub/business/models/familysharing/FamilyData;->members:Ljava/util/List;

    return-void
.end method
