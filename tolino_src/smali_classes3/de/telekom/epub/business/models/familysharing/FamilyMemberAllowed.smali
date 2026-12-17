.class public Lde/telekom/epub/business/models/familysharing/FamilyMemberAllowed;
.super Ljava/lang/Object;
.source "FamilyMemberAllowed.java"


# instance fields
.field private errors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private isAllowed:Ljava/lang/Boolean;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 11
    iput-object v0, p0, Lde/telekom/epub/business/models/familysharing/FamilyMemberAllowed;->errors:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getErrors()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 22
    iget-object v0, p0, Lde/telekom/epub/business/models/familysharing/FamilyMemberAllowed;->errors:Ljava/util/List;

    return-object v0
.end method

.method public getIsAllowed()Ljava/lang/Boolean;
    .locals 1

    .line 14
    iget-object v0, p0, Lde/telekom/epub/business/models/familysharing/FamilyMemberAllowed;->isAllowed:Ljava/lang/Boolean;

    return-object v0
.end method

.method public setErrors(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 26
    iput-object p1, p0, Lde/telekom/epub/business/models/familysharing/FamilyMemberAllowed;->errors:Ljava/util/List;

    return-void
.end method

.method public setIsAllowed(Ljava/lang/Boolean;)V
    .locals 0

    .line 18
    iput-object p1, p0, Lde/telekom/epub/business/models/familysharing/FamilyMemberAllowed;->isAllowed:Ljava/lang/Boolean;

    return-void
.end method
