.class public Lde/telekom/epub/familysharing/FamilySharing;
.super Ljava/lang/Object;
.source "FamilySharing.java"


# static fields
.field static final BACKEND_RESPONSE_ALREADY_MEMBER:Ljava/lang/String; = "validation.constraints.already-member-in-family"

.field static final BACKEND_RESPONSE_BOOK_NOT_OWNED_BY_SHARER:Ljava/lang/String; = "validation.constraints.book-not-owned-by-sharer"

.field static final BACKEND_RESPONSE_FAMILY_HANDSHAKE_WITH_INVITEE:Ljava/lang/String; = "validation.constraints.handshake-with-invitee"

.field static final BACKEND_RESPONSE_FAMILY_INITIATOR_TIME_PERIOD:Ljava/lang/String; = "validation.constraints.initiator-of-another-family-time-period"

.field static final BACKEND_RESPONSE_FAMILY_INVITEE_TIME_PERIOD:Ljava/lang/String; = "validation.constraints.invitee-of-another-family-time-period"

.field static final BACKEND_RESPONSE_FAMILY_MEMBERS_MAX:Ljava/lang/String; = "validation.constraints.family-members-max"

.field static final BACKEND_RESPONSE_INITIATOR_NOT_FOUND:Ljava/lang/String; = "validation.constraints.initiator-not-found"

.field static final BACKEND_RESPONSE_MISSING_HANDSHAKE:Ljava/lang/String; = "validation.constraints.missing-handshake-original-owner"

.field static final BACKEND_RESPONSE_NOT_ALLOWED_BY_PUBLISHER:Ljava/lang/String; = "validation.constraints.not-allowed-to-be-shared-by-publisher"

.field static final BACKEND_RESPONSE_RECEIVER_ALREADY_HAS_BOOK:Ljava/lang/String; = "validation.constraints.receiver-already-has-book"

.field static final BACKEND_RESPONSE_RECEIVER_NOT_FOUND:Ljava/lang/String; = "validation.constraints.receiver-not-found"

.field static final BACKEND_RESPONSE_SHARER_NOT_FOUND:Ljava/lang/String; = "validation.constraints.sharer-not-found"

.field public static final COLLECTION_FAMILY_CATEGORY:Ljava/lang/String; = "collection"

.field public static final COLLECTION_FAMILY_NAME:Ljava/lang/String; = "auto_family_collection"

.field static final DELIVERABLE_INTENT_EXTRA:Ljava/lang/String; = "SHARE_DELIVERABLE"

.field static final FAMILY_MEMBER_INTENT_EXTRA:Ljava/lang/String; = "SHARE_FAMILY_MEMBER"

.field static final FAMILY_MEMBER_INTENT_EXTRA_ID:Ljava/lang/String; = "SHARE_FAMILY_MEMBER_ID"

.field public static final MAX_MEMBER_COUNT:I = 0x5

.field static final UNSHARE_INTENT_EXTRA:Ljava/lang/String; = "UNSHARE_BOOL"

.field private static compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

.field private static familyMembersDao:Lde/telekom/epub/familysharing/FamilyMembersDao;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V
    .locals 1

    .line 317
    sget-object v0, Lde/telekom/epub/familysharing/FamilySharing;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 318
    :cond_0
    new-instance v0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    sput-object v0, Lde/telekom/epub/familysharing/FamilySharing;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    .line 320
    :cond_1
    sget-object v0, Lde/telekom/epub/familysharing/FamilySharing;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0, p0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    return-void
.end method

.method private static containsMember(Ljava/util/List;Lde/telekom/epub/business/models/familysharing/MemberData;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/MemberData;",
            ">;",
            "Lde/telekom/epub/business/models/familysharing/MemberData;",
            ")Z"
        }
    .end annotation

    .line 225
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/models/familysharing/MemberData;

    .line 226
    iget-object v0, v0, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    iget-object v1, p1, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method static deleteFamilyMemberLocal(Ljava/lang/String;)V
    .locals 1

    .line 160
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->getOwner()Lde/telekom/epub/business/models/familysharing/MemberData;

    move-result-object v0

    iget-object v0, v0, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 161
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->getFamilyMembersDao()Lde/telekom/epub/familysharing/FamilyMembersDao;

    move-result-object p0

    invoke-interface {p0}, Lde/telekom/epub/familysharing/FamilyMembersDao;->deleteAll()V

    goto :goto_0

    .line 163
    :cond_0
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->getFamilyMembersDao()Lde/telekom/epub/familysharing/FamilyMembersDao;

    move-result-object v0

    invoke-interface {v0, p0}, Lde/telekom/epub/familysharing/FamilyMembersDao;->deleteMemberById(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public static delteFamilySharingSettings()V
    .locals 3

    .line 287
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->getFamilyMembersDao()Lde/telekom/epub/familysharing/FamilyMembersDao;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/familysharing/FamilyMembersDao;->deleteAll()V

    .line 288
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/business/models/familysharing/MemberData;

    const-string v2, ""

    invoke-direct {v1, v2, v2}, Lde/telekom/epub/business/models/familysharing/MemberData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefFamilySharingOwner(Lde/telekom/epub/business/models/familysharing/MemberData;)V

    .line 289
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIsFamilySharingMinimalSetupDone(Z)V

    return-void
.end method

.method public static disposeAll()V
    .locals 1

    .line 325
    sget-object v0, Lde/telekom/epub/familysharing/FamilySharing;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 326
    sget-object v0, Lde/telekom/epub/familysharing/FamilySharing;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->dispose()V

    :cond_0
    return-void
.end method

.method static getFamilyMembers()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/MemberData;",
            ">;"
        }
    .end annotation

    .line 156
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->getFamilyMembersDao()Lde/telekom/epub/familysharing/FamilyMembersDao;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/familysharing/FamilyMembersDao;->getAllMembers()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private static getFamilyMembersDao()Lde/telekom/epub/familysharing/FamilyMembersDao;
    .locals 1

    .line 280
    sget-object v0, Lde/telekom/epub/familysharing/FamilySharing;->familyMembersDao:Lde/telekom/epub/familysharing/FamilyMembersDao;

    if-nez v0, :cond_0

    .line 281
    invoke-static {}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getInstance()Lde/telekom/epub/persistence/db/RoomDbHelper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getFamilyMembersDao()Lde/telekom/epub/familysharing/FamilyMembersDao;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/familysharing/FamilySharing;->familyMembersDao:Lde/telekom/epub/familysharing/FamilyMembersDao;

    .line 283
    :cond_0
    sget-object v0, Lde/telekom/epub/familysharing/FamilySharing;->familyMembersDao:Lde/telekom/epub/familysharing/FamilyMembersDao;

    return-object v0
.end method

.method static getFamilyMembersNotSharedWith(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/MemberData;",
            ">;"
        }
    .end annotation

    .line 215
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 216
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->getFamilyMembers()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/models/familysharing/MemberData;

    .line 217
    invoke-static {p0}, Lde/telekom/epub/familysharing/FamilySharing;->getFamilyMembersSharedWith(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/util/List;

    move-result-object v3

    invoke-static {v3, v2}, Lde/telekom/epub/familysharing/FamilySharing;->containsMember(Ljava/util/List;Lde/telekom/epub/business/models/familysharing/MemberData;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 218
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method static getFamilyMembersSharedWith(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/MemberData;",
            ">;"
        }
    .end annotation

    .line 206
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFamilyShareRelation()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 207
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    return-object p0

    .line 208
    :cond_1
    :goto_0
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method public static getMemberNameFromId(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 271
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->getFamilyMembers()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/models/familysharing/MemberData;

    .line 272
    iget-object v2, v1, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 273
    iget-object p0, v1, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getOwner()Lde/telekom/epub/business/models/familysharing/MemberData;
    .locals 1

    .line 168
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefFamilySharingOwner()Lde/telekom/epub/business/models/familysharing/MemberData;

    move-result-object v0

    return-object v0
.end method

.method static getResellerListBackend(Landroid/app/Activity;Lde/telekom/epub/business/commands/backend/CommandFamilyGetResellerList$GetResellerRequestListener;)V
    .locals 1

    const/4 v0, 0x1

    .line 180
    invoke-static {p0, v0}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnection(Landroid/app/Activity;Z)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    new-instance v0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharing$-rbnexYAzr518ZGqo33CZjbKnKQ;

    invoke-direct {v0, p1}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharing$-rbnexYAzr518ZGqo33CZjbKnKQ;-><init>(Lde/telekom/epub/business/commands/backend/CommandFamilyGetResellerList$GetResellerRequestListener;)V

    sget-object p1, Lde/telekom/epub/familysharing/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;

    .line 181
    invoke-virtual {p0, v0, p1}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p0

    .line 187
    invoke-static {p0}, Lde/telekom/epub/familysharing/FamilySharing;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method

.method static hasFamily()Z
    .locals 1

    .line 176
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsFamilySharingMinimalSetupDone()Z

    move-result v0

    return v0
.end method

.method public static isActive()Z
    .locals 1

    .line 267
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isFamilySharingActive()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method static isNicknameValid(Ljava/lang/String;)Z
    .locals 2

    .line 235
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    const/16 v0, 0x17

    if-gt p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static isShareable(Lde/telekom/epub/business/beans/BeanDeliverable;)Z
    .locals 1

    .line 144
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isFlaggedFamilyShareable()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFamilyShareRelation()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->getFamilyMembers()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isUnShareable(Lde/telekom/epub/business/beans/BeanDeliverable;)Z
    .locals 1

    .line 152
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isFlaggedFamilyShareable()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFamilyShareRelation()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static synthetic lambda$getResellerListBackend$0(Lde/telekom/epub/business/commands/backend/CommandFamilyGetResellerList$GetResellerRequestListener;Ljava/lang/Boolean;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 182
    invoke-static {}, Lde/telekom/epub/business/service/ServiceHelper;->getInstance()Lde/telekom/epub/business/service/ServiceHelper;

    move-result-object p1

    .line 183
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandFamilyGetResellerList;

    invoke-direct {v0, p0}, Lde/telekom/epub/business/commands/backend/CommandFamilyGetResellerList;-><init>(Lde/telekom/epub/business/commands/backend/CommandFamilyGetResellerList$GetResellerRequestListener;)V

    const/4 p0, 0x0

    const/4 v1, 0x1

    .line 184
    invoke-virtual {p1, v0, p0, v1}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 185
    invoke-virtual {p1}, Lde/telekom/epub/business/service/ServiceHelper;->execute()V

    return-void
.end method

.method static synthetic lambda$null$7(Ljava/lang/Boolean;Ljava/lang/Boolean;)Ljava/lang/Boolean;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 303
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$sync$5(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 p0, 0x1

    .line 294
    invoke-static {p0, p0}, Lde/telekom/epub/business/rxnet/RxManager;->invokeAuth(ZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$sync$6(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 295
    invoke-static {}, Lde/telekom/epub/business/rxnet/family/FamilyApiClient;->create()Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;

    move-result-object p0

    invoke-interface {p0}, Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;->getMyself()Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$sync$8(Lde/telekom/epub/business/models/familysharing/MemberData;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 297
    iget-object v0, p0, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 299
    iget-object v0, p0, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 300
    invoke-static {v2}, Lde/telekom/epub/familysharing/FamilySharing;->setHasFamily(Z)V

    .line 301
    new-instance v0, Lde/telekom/epub/business/models/familysharing/MemberData;

    iget-object v1, p0, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    iget-object p0, p0, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    invoke-direct {v0, v1, p0}, Lde/telekom/epub/business/models/familysharing/MemberData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharing;->setOwner(Lde/telekom/epub/business/models/familysharing/MemberData;)V

    .line 302
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->syncFamilyMembers()Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->syncSharedContent()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharing$zwCWktRBnxuqu1ldGYih6yd_I4U;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$FamilySharing$zwCWktRBnxuqu1ldGYih6yd_I4U;

    invoke-static {p0, v0, v1}, Lio/reactivex/rxjava3/core/Observable;->zip(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/BiFunction;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0

    .line 305
    :cond_0
    invoke-static {v1}, Lde/telekom/epub/familysharing/FamilySharing;->setHasFamily(Z)V

    .line 306
    new-instance v0, Lde/telekom/epub/business/models/familysharing/MemberData;

    const/4 v1, 0x0

    iget-object p0, p0, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    invoke-direct {v0, v1, p0}, Lde/telekom/epub/business/models/familysharing/MemberData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharing;->setOwner(Lde/telekom/epub/business/models/familysharing/MemberData;)V

    .line 307
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p0}, Lde/telekom/epub/familysharing/FamilySharing;->setFamilyMembers(Ljava/util/List;)V

    .line 308
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-static {p0}, Lio/reactivex/rxjava3/core/Observable;->just(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0

    .line 311
    :cond_1
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-static {p0}, Lio/reactivex/rxjava3/core/Observable;->just(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$syncFamilyMembers$1(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 240
    invoke-static {}, Lde/telekom/epub/business/rxnet/family/FamilyApiClient;->create()Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;

    move-result-object p0

    invoke-interface {p0}, Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;->getFamily()Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$syncFamilyMembers$2(Lde/telekom/epub/business/models/familysharing/FamilyData;)Ljava/lang/Boolean;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 242
    invoke-virtual {p0}, Lde/telekom/epub/business/models/familysharing/FamilyData;->getMembers()Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lde/telekom/epub/familysharing/FamilySharing;->setFamilyMembers(Ljava/util/List;)V

    const/4 p0, 0x1

    .line 243
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$syncSharedContent$3(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 249
    invoke-static {}, Lde/telekom/epub/business/rxnet/family/FamilyApiClient;->create()Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;

    move-result-object p0

    const/4 v0, 0x0

    invoke-interface {p0, v0, v0, v0}, Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;->getShares(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$syncSharedContent$4(Ljava/util/List;)Ljava/lang/Boolean;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 251
    invoke-static {p0}, Lde/telekom/epub/familysharing/FamilySharing;->setSharedItems(Ljava/util/List;)V

    .line 252
    invoke-static {p0}, Lde/telekom/epub/business/DataFacade;->setFamilySharedItemsToCollection(Ljava/util/List;)V

    const/4 p0, 0x1

    .line 253
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static setFamilyMembers(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/MemberData;",
            ">;)V"
        }
    .end annotation

    .line 191
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->getFamilyMembersDao()Lde/telekom/epub/familysharing/FamilyMembersDao;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/familysharing/FamilyMembersDao;->deleteAll()V

    .line 192
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/models/familysharing/MemberData;

    .line 193
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->getOwner()Lde/telekom/epub/business/models/familysharing/MemberData;

    move-result-object v2

    iget-object v2, v2, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    iget-object v3, v1, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 194
    invoke-interface {p0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 198
    :cond_1
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->getFamilyMembersDao()Lde/telekom/epub/familysharing/FamilyMembersDao;

    move-result-object v0

    invoke-interface {v0, p0}, Lde/telekom/epub/familysharing/FamilyMembersDao;->insertAll(Ljava/util/List;)V

    return-void
.end method

.method public static setHasFamily(Z)V
    .locals 1

    .line 202
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIsFamilySharingMinimalSetupDone(Z)V

    return-void
.end method

.method public static setOwner(Lde/telekom/epub/business/models/familysharing/MemberData;)V
    .locals 1

    .line 172
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefFamilySharingOwner(Lde/telekom/epub/business/models/familysharing/MemberData;)V

    return-void
.end method

.method static setSharedItems(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/SharedItem;",
            ">;)V"
        }
    .end annotation

    .line 262
    invoke-static {}, Lde/telekom/epub/business/DataFacade;->removeFamilySharedItemsMetadata()V

    .line 263
    invoke-static {p0}, Lde/telekom/epub/business/DataFacade;->updateFamilySharedItemsMetadata(Ljava/util/List;)V

    return-void
.end method

.method public static share(Landroid/content/Context;)V
    .locals 2

    .line 75
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->hasFamily()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->getFamilyMembers()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 78
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/familysharing/FamilySharingActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    .line 76
    :cond_1
    :goto_0
    invoke-static {p0}, Lde/telekom/epub/familysharing/FamilySharing;->start(Landroid/content/Context;)V

    :goto_1
    return-void
.end method

.method public static share(Landroid/content/Context;J)V
    .locals 2

    .line 92
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->hasFamily()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->getFamilyMembers()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 95
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/familysharing/FamilySharingActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "SHARE_DELIVERABLE"

    .line 96
    invoke-virtual {v0, v1, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 97
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    .line 93
    :cond_1
    :goto_0
    invoke-static {p0}, Lde/telekom/epub/familysharing/FamilySharing;->start(Landroid/content/Context;)V

    :goto_1
    return-void
.end method

.method public static share(Landroid/content/Context;Lde/telekom/epub/business/models/familysharing/MemberData;)V
    .locals 3

    .line 83
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/familysharing/FamilySharingActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    if-eqz p1, :cond_0

    .line 85
    iget-object v1, p1, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    const-string v2, "SHARE_FAMILY_MEMBER_ID"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 86
    iget-object p1, p1, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    const-string v1, "SHARE_FAMILY_MEMBER"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 88
    :cond_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public static showMoreInformationDialog(Landroid/content/Context;)V
    .locals 4

    .line 110
    new-instance v0, Landroid/app/Dialog;

    const v1, 0x7f0f0112

    invoke-direct {v0, p0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const v1, 0x7f0b00a5

    .line 111
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(I)V

    .line 112
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 113
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/4 v2, -0x1

    invoke-virtual {v1, v2, v2}, Landroid/view/Window;->setLayout(II)V

    :cond_0
    const v1, 0x7f0802de

    .line 115
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 116
    new-instance v2, Lde/telekom/epub/familysharing/FamilySharing$1;

    invoke-direct {v2, v0}, Lde/telekom/epub/familysharing/FamilySharing$1;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 122
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getFamilySharingManualUrl()Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f080452

    .line 123
    invoke-virtual {v0, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    if-eqz v1, :cond_1

    .line 124
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    .line 125
    new-instance v3, Lde/telekom/epub/familysharing/FamilySharing$2;

    invoke-direct {v3, v1, p0}, Lde/telekom/epub/familysharing/FamilySharing$2;-><init>(Ljava/lang/String;Landroid/content/Context;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    :cond_1
    const/16 p0, 0x8

    .line 134
    invoke-virtual {v2, p0}, Landroid/view/View;->setVisibility(I)V

    .line 136
    :goto_0
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method public static start(Landroid/content/Context;)V
    .locals 2

    .line 63
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->hasRefreshToken()Z

    move-result v0

    if-nez v0, :cond_0

    .line 64
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 66
    :cond_0
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->hasFamily()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 67
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 69
    :cond_1
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :goto_0
    return-void
.end method

.method public static sync()Lio/reactivex/rxjava3/core/Observable;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 293
    invoke-static {}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnectionSilent()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharing$HheZlPkCHkNU0vBHpPPiL8Pz4EM;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$FamilySharing$HheZlPkCHkNU0vBHpPPiL8Pz4EM;

    .line 294
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharing$QnGk9ui7p4BJnLMgb4VsDBYbCx4;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$FamilySharing$QnGk9ui7p4BJnLMgb4VsDBYbCx4;

    .line 295
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharing$yhbOQfC1V7kvP8tDANssN8tBgyg;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$FamilySharing$yhbOQfC1V7kvP8tDANssN8tBgyg;

    .line 296
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    return-object v0
.end method

.method public static syncFamilyMembers()Lio/reactivex/rxjava3/core/Observable;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 239
    invoke-static {}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnectionSilent()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharing$08Bf2GVyQx6QL5FcUrXXv-FUBBY;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$FamilySharing$08Bf2GVyQx6QL5FcUrXXv-FUBBY;

    .line 240
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharing$IpK6Jtf2QpBsPcYQbm_lPLhu0b0;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$FamilySharing$IpK6Jtf2QpBsPcYQbm_lPLhu0b0;

    .line 241
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->map(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    return-object v0
.end method

.method public static syncSharedContent()Lio/reactivex/rxjava3/core/Observable;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 248
    invoke-static {}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnectionSilent()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharing$M_DOQ_O-BB--mWqq1jW9JPY2OwA;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$FamilySharing$M_DOQ_O-BB--mWqq1jW9JPY2OwA;

    .line 249
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharing$MooAvYrTX1h_E8yoTEbou_T5n0U;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$FamilySharing$MooAvYrTX1h_E8yoTEbou_T5n0U;

    .line 250
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->map(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    return-object v0
.end method

.method public static unShare(Landroid/content/Context;J)V
    .locals 2

    .line 102
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/familysharing/FamilySharingActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "SHARE_DELIVERABLE"

    .line 103
    invoke-virtual {v0, v1, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    const-string p1, "UNSHARE_BOOL"

    const/4 p2, 0x1

    .line 104
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 105
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method static updateSharedItems(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/SharedItem;",
            ">;)V"
        }
    .end annotation

    .line 258
    invoke-static {p0}, Lde/telekom/epub/business/DataFacade;->updateFamilySharedItemsMetadata(Ljava/util/List;)V

    return-void
.end method
