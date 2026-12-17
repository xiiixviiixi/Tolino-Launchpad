.class public interface abstract Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;
.super Ljava/lang/Object;
.source "FamilyApiInterface.java"


# virtual methods
.method public abstract deleteMember(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Completable;
    .param p1    # Ljava/lang/String;
        .annotation runtime Lretrofit2/http/Path;
            value = "membershipId"
        .end annotation
    .end param
    .annotation runtime Lretrofit2/http/DELETE;
        value = "/v1/family/members/{membershipId}"
    .end annotation
.end method

.method public abstract deleteShare(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Completable;
    .param p1    # Ljava/lang/String;
        .annotation runtime Lretrofit2/http/Path;
            value = "uuid"
        .end annotation
    .end param
    .annotation runtime Lretrofit2/http/DELETE;
        value = "/v2/family/shares/{uuid}"
    .end annotation
.end method

.method public abstract getFamily()Lio/reactivex/rxjava3/core/Observable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Lde/telekom/epub/business/models/familysharing/FamilyData;",
            ">;"
        }
    .end annotation

    .annotation runtime Lretrofit2/http/GET;
        value = "/v1/family"
    .end annotation
.end method

.method public abstract getMyself()Lio/reactivex/rxjava3/core/Observable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Lde/telekom/epub/business/models/familysharing/MemberData;",
            ">;"
        }
    .end annotation

    .annotation runtime Lretrofit2/http/GET;
        value = "/v2/family/myself"
    .end annotation
.end method

.method public abstract getResellerList()Lio/reactivex/rxjava3/core/Observable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanResellerFtu;",
            ">;>;"
        }
    .end annotation

    .annotation runtime Lretrofit2/http/GET;
        value = "/v1/reseller-group/family/resellers"
    .end annotation
.end method

.method public abstract getShares(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/rxjava3/core/Observable;
    .param p1    # Ljava/lang/String;
        .annotation runtime Lretrofit2/http/Query;
            value = "type"
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation runtime Lretrofit2/http/Query;
            value = "receiver"
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation runtime Lretrofit2/http/Query;
            value = "sharer"
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/SharedItem;",
            ">;>;"
        }
    .end annotation

    .annotation runtime Lretrofit2/http/GET;
        value = "/v2/family/shares"
    .end annotation
.end method

.method public abstract getSharesFromUuid(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/rxjava3/core/Observable;
    .param p1    # Ljava/lang/String;
        .annotation runtime Lretrofit2/http/Path;
            value = "uuid"
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation runtime Lretrofit2/http/Query;
            value = "type"
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation runtime Lretrofit2/http/Query;
            value = "receiver"
        .end annotation
    .end param
    .param p4    # Ljava/lang/String;
        .annotation runtime Lretrofit2/http/Query;
            value = "sharer"
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/SharedItem;",
            ">;>;"
        }
    .end annotation

    .annotation runtime Lretrofit2/http/GET;
        value = "/v2/family/shares/{uuid}"
    .end annotation
.end method

.method public abstract postFamily(Lde/telekom/epub/business/models/familysharing/FamilyDataUpdate;)Lio/reactivex/rxjava3/core/Observable;
    .param p1    # Lde/telekom/epub/business/models/familysharing/FamilyDataUpdate;
        .annotation runtime Lretrofit2/http/Body;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/models/familysharing/FamilyDataUpdate;",
            ")",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Lde/telekom/epub/business/models/familysharing/FamilyData;",
            ">;"
        }
    .end annotation

    .annotation runtime Lretrofit2/http/POST;
        value = "/v1/family"
    .end annotation
.end method

.method public abstract postFamilyMemberAllowed(Lde/telekom/epub/business/models/familysharing/FamilyDataUpdate;)Lio/reactivex/rxjava3/core/Observable;
    .param p1    # Lde/telekom/epub/business/models/familysharing/FamilyDataUpdate;
        .annotation runtime Lretrofit2/http/Body;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/models/familysharing/FamilyDataUpdate;",
            ")",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Lde/telekom/epub/business/models/familysharing/FamilyMemberAllowed;",
            ">;"
        }
    .end annotation

    .annotation runtime Lretrofit2/http/POST;
        value = "/v1/family/memberallowed"
    .end annotation
.end method

.method public abstract postShare(Lde/telekom/epub/business/models/familysharing/ShareData;)Lio/reactivex/rxjava3/core/Observable;
    .param p1    # Lde/telekom/epub/business/models/familysharing/ShareData;
        .annotation runtime Lretrofit2/http/Body;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/models/familysharing/ShareData;",
            ")",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Lde/telekom/epub/business/models/familysharing/SharedItem;",
            ">;"
        }
    .end annotation

    .annotation runtime Lretrofit2/http/POST;
        value = "/v2/family/shares"
    .end annotation
.end method

.method public abstract putMyself(Lde/telekom/epub/business/models/familysharing/NicknameData;)Lio/reactivex/rxjava3/core/Observable;
    .param p1    # Lde/telekom/epub/business/models/familysharing/NicknameData;
        .annotation runtime Lretrofit2/http/Body;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/models/familysharing/NicknameData;",
            ")",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Lde/telekom/epub/business/models/familysharing/MemberData;",
            ">;"
        }
    .end annotation

    .annotation runtime Lretrofit2/http/PUT;
        value = "/v2/family/myself"
    .end annotation
.end method
