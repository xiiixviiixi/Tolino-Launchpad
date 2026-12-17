.class public interface abstract Lde/telekom/epub/familysharing/FamilyMembersDao;
.super Ljava/lang/Object;
.source "FamilyMembersDao.java"


# virtual methods
.method public abstract deleteAll()V
.end method

.method public abstract deleteMemberById(Ljava/lang/String;)V
.end method

.method public abstract getAllMembers()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/MemberData;",
            ">;"
        }
    .end annotation
.end method

.method public abstract insertAll(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/MemberData;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract insertOneItem(Lde/telekom/epub/business/models/familysharing/MemberData;)V
.end method

.method public abstract updateAll(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/MemberData;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract updateOneItem(Lde/telekom/epub/business/models/familysharing/MemberData;)V
.end method
