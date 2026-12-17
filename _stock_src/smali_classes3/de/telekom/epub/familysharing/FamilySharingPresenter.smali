.class Lde/telekom/epub/familysharing/FamilySharingPresenter;
.super Ljava/lang/Object;
.source "FamilySharingPresenter.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private bookCover:Landroid/graphics/Bitmap;

.field private compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

.field private final context:Landroid/content/Context;

.field private deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field private familyMember:Lde/telekom/epub/business/models/familysharing/MemberData;

.field private familyMembers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/MemberData;",
            ">;"
        }
    .end annotation
.end field

.field private final familySharingActivity:Lde/telekom/epub/familysharing/IFamilySharingActivity;

.field private isUnshareAction:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 33
    const-class v0, Lde/telekom/epub/familysharing/FamilySharingPresenter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lde/telekom/epub/familysharing/IFamilySharingActivity;Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->familySharingActivity:Lde/telekom/epub/familysharing/IFamilySharingActivity;

    .line 45
    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->context:Landroid/content/Context;

    .line 46
    invoke-interface {p1}, Lde/telekom/epub/familysharing/IFamilySharingActivity;->initCommonViews()V

    .line 47
    invoke-direct {p0, p3}, Lde/telekom/epub/familysharing/FamilySharingPresenter;->processIntent(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/familysharing/FamilySharingPresenter;Lio/reactivex/rxjava3/disposables/Disposable;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingPresenter;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/familysharing/FamilySharingPresenter;)Lde/telekom/epub/familysharing/IFamilySharingActivity;
    .locals 0

    .line 31
    iget-object p0, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->familySharingActivity:Lde/telekom/epub/familysharing/IFamilySharingActivity;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/familysharing/FamilySharingPresenter;)Lde/telekom/epub/business/beans/BeanDeliverable;
    .locals 0

    .line 31
    iget-object p0, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/familysharing/FamilySharingPresenter;)Z
    .locals 0

    .line 31
    iget-boolean p0, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->isUnshareAction:Z

    return p0
.end method

.method static synthetic access$400(Lde/telekom/epub/familysharing/FamilySharingPresenter;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/models/familysharing/MemberData;Z)V
    .locals 0

    .line 31
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/familysharing/FamilySharingPresenter;->handleRelationUpdate(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/models/familysharing/MemberData;Z)V

    return-void
.end method

.method private addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V
    .locals 1

    .line 198
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 199
    :cond_0
    new-instance v0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    .line 201
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0, p1}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    return-void
.end method

.method private getCoverImage(Lde/telekom/epub/business/beans/BeanDeliverable;)Landroid/graphics/Bitmap;
    .locals 4

    .line 153
    new-instance v0, Lde/telekom/epub/familysharing/FamilySharingPresenter$2;

    invoke-direct {v0, p0}, Lde/telekom/epub/familysharing/FamilySharingPresenter$2;-><init>(Lde/telekom/epub/familysharing/FamilySharingPresenter;)V

    .line 162
    new-instance v1, Lde/telekom/epub/provider/CoverImageProvider;

    invoke-direct {v1}, Lde/telekom/epub/provider/CoverImageProvider;-><init>()V

    .line 163
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFrontcoverUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object p1

    const/4 v3, 0x1

    invoke-virtual {v1, v2, p1, v0, v3}, Lde/telekom/epub/provider/CoverImageProvider;->getImage(Ljava/lang/String;Lde/telekom/epub/business/types/PublishingType;Lde/telekom/epub/provider/interfaces/CoverImageProviderListener;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method private handleRelationUpdate(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/models/familysharing/MemberData;Z)V
    .locals 5

    .line 132
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 133
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFamilyShareRelation()Ljava/util/List;

    move-result-object v1

    if-eqz p3, :cond_1

    .line 135
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/models/familysharing/MemberData;

    .line 136
    iget-object v3, v2, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    iget-object v4, p2, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 137
    invoke-interface {v1, v2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    .line 142
    :cond_1
    invoke-interface {v1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 144
    :cond_2
    :goto_0
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->getOwner()Lde/telekom/epub/business/models/familysharing/MemberData;

    move-result-object p2

    .line 145
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getUuid()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lde/telekom/epub/business/models/familysharing/MemberData;->setUuid(Ljava/lang/String;)V

    .line 146
    new-instance p1, Lde/telekom/epub/business/models/familysharing/SharedItem;

    sget-object p3, Lde/telekom/epub/business/models/familysharing/SharingType;->Shared:Lde/telekom/epub/business/models/familysharing/SharingType;

    invoke-direct {p1, p3, p2, v1}, Lde/telekom/epub/business/models/familysharing/SharedItem;-><init>(Lde/telekom/epub/business/models/familysharing/SharingType;Lde/telekom/epub/business/models/familysharing/MemberData;Ljava/util/List;)V

    .line 148
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 149
    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharing;->updateSharedItems(Ljava/util/List;)V

    return-void
.end method

.method static synthetic lambda$handleContentSelected$7(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 p0, 0x1

    .line 174
    invoke-static {p0, p0}, Lde/telekom/epub/business/rxnet/RxManager;->invokeAuth(ZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$handleContentSelected$9(Lde/telekom/epub/business/models/familysharing/SharedItem;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 179
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const-string p0, "Shared item: %s"

    invoke-static {p0, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$handleFamilyMemberSelected$0(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 p0, 0x1

    .line 87
    invoke-static {p0, p0}, Lde/telekom/epub/business/rxnet/RxManager;->invokeAuth(ZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$handleFamilyMemberSelected$1(Lde/telekom/epub/business/models/familysharing/MemberData;Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/CompletableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 88
    invoke-static {}, Lde/telekom/epub/business/rxnet/family/FamilyApiClient;->create()Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;

    move-result-object p1

    .line 89
    invoke-virtual {p0}, Lde/telekom/epub/business/models/familysharing/MemberData;->getUuid()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0}, Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;->deleteShare(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Completable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$handleFamilyMemberSelected$2(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 p0, 0x1

    .line 112
    invoke-static {p0, p0}, Lde/telekom/epub/business/rxnet/RxManager;->invokeAuth(ZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$handleFamilyMemberSelected$4(Lde/telekom/epub/business/models/familysharing/SharedItem;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 116
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const-string p0, "Shared item received: %s"

    invoke-static {p0, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private onBookSelected()V
    .locals 1

    .line 72
    iget-boolean v0, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->isUnshareAction:Z

    if-eqz v0, :cond_0

    .line 73
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharing;->getFamilyMembersSharedWith(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->familyMembers:Ljava/util/List;

    goto :goto_0

    .line 75
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharing;->getFamilyMembersNotSharedWith(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->familyMembers:Ljava/util/List;

    :goto_0
    return-void
.end method

.method private processIntent(Landroid/content/Intent;)V
    .locals 6

    .line 51
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-nez p1, :cond_0

    .line 53
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->familySharingActivity:Lde/telekom/epub/familysharing/IFamilySharingActivity;

    const/4 v0, 0x0

    invoke-interface {p1, v0, p0}, Lde/telekom/epub/familysharing/IFamilySharingActivity;->showContentSelectionGridView(Lde/telekom/epub/business/models/familysharing/MemberData;Lde/telekom/epub/familysharing/FamilySharingPresenter;)V

    goto :goto_0

    :cond_0
    const-string v0, "SHARE_FAMILY_MEMBER"

    .line 55
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "SHARE_FAMILY_MEMBER_ID"

    .line 56
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 57
    new-instance v2, Lde/telekom/epub/business/models/familysharing/MemberData;

    invoke-direct {v2, v1, v0}, Lde/telekom/epub/business/models/familysharing/MemberData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v2, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->familyMember:Lde/telekom/epub/business/models/familysharing/MemberData;

    const-string v0, "SHARE_DELIVERABLE"

    .line 58
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    const-string v2, "UNSHARE_BOOL"

    .line 59
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->isUnshareAction:Z

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-eqz p1, :cond_1

    .line 61
    invoke-static {v0, v1}, Lde/telekom/epub/business/DataFacade;->getDeliverable(J)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 62
    invoke-direct {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingPresenter;->getCoverImage(Lde/telekom/epub/business/beans/BeanDeliverable;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->bookCover:Landroid/graphics/Bitmap;

    .line 63
    invoke-direct {p0}, Lde/telekom/epub/familysharing/FamilySharingPresenter;->onBookSelected()V

    .line 64
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->familySharingActivity:Lde/telekom/epub/familysharing/IFamilySharingActivity;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->bookCover:Landroid/graphics/Bitmap;

    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object v2

    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAuthorString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->familyMembers:Ljava/util/List;

    iget-boolean v5, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->isUnshareAction:Z

    invoke-interface/range {v0 .. v5}, Lde/telekom/epub/familysharing/IFamilySharingActivity;->showMemberSelectionView(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Z)V

    goto :goto_0

    .line 66
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->familySharingActivity:Lde/telekom/epub/familysharing/IFamilySharingActivity;

    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->familyMember:Lde/telekom/epub/business/models/familysharing/MemberData;

    invoke-interface {p1, v0, p0}, Lde/telekom/epub/familysharing/IFamilySharingActivity;->showContentSelectionGridView(Lde/telekom/epub/business/models/familysharing/MemberData;Lde/telekom/epub/familysharing/FamilySharingPresenter;)V

    :goto_0
    return-void
.end method


# virtual methods
.method handleBackButtonPressed()V
    .locals 1

    .line 80
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->familySharingActivity:Lde/telekom/epub/familysharing/IFamilySharingActivity;

    invoke-interface {v0}, Lde/telekom/epub/familysharing/IFamilySharingActivity;->finish()V

    return-void
.end method

.method handleContentSelected(J)V
    .locals 6

    .line 167
    invoke-static {p1, p2}, Lde/telekom/epub/business/DataFacade;->getDeliverable(J)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 168
    invoke-direct {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingPresenter;->getCoverImage(Lde/telekom/epub/business/beans/BeanDeliverable;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->bookCover:Landroid/graphics/Bitmap;

    .line 169
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->familyMember:Lde/telekom/epub/business/models/familysharing/MemberData;

    if-nez p1, :cond_0

    .line 170
    invoke-direct {p0}, Lde/telekom/epub/familysharing/FamilySharingPresenter;->onBookSelected()V

    .line 171
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->familySharingActivity:Lde/telekom/epub/familysharing/IFamilySharingActivity;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->bookCover:Landroid/graphics/Bitmap;

    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object v2

    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAuthorString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->familyMembers:Ljava/util/List;

    iget-boolean v5, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->isUnshareAction:Z

    invoke-interface/range {v0 .. v5}, Lde/telekom/epub/familysharing/IFamilySharingActivity;->showMemberSelectionView(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Z)V

    goto :goto_0

    .line 173
    :cond_0
    invoke-static {}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnectionSilent()Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    sget-object p2, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$hy5OJTj-AgOHAviYg1Tcjip8bB8;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$hy5OJTj-AgOHAviYg1Tcjip8bB8;

    .line 174
    invoke-virtual {p1, p2}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    new-instance p2, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$HBc7-sGsKOyYLUhNSk1ROwUM5N8;

    invoke-direct {p2, p0}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$HBc7-sGsKOyYLUhNSk1ROwUM5N8;-><init>(Lde/telekom/epub/familysharing/FamilySharingPresenter;)V

    .line 175
    invoke-virtual {p1, p2}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    .line 177
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    sget-object p2, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$Byp8PNGgoB2UUwGu8ljMVxNUb1g;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$Byp8PNGgoB2UUwGu8ljMVxNUb1g;

    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->familySharingActivity:Lde/telekom/epub/familysharing/IFamilySharingActivity;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lde/telekom/epub/familysharing/-$$Lambda$pTn6wt4ULUS0ryybxEpQYJEcJYY;

    invoke-direct {v1, v0}, Lde/telekom/epub/familysharing/-$$Lambda$pTn6wt4ULUS0ryybxEpQYJEcJYY;-><init>(Lde/telekom/epub/familysharing/IFamilySharingActivity;)V

    new-instance v0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$wXj0vIfTOqSysSmv4pCei6-OJxM;

    invoke-direct {v0, p0}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$wXj0vIfTOqSysSmv4pCei6-OJxM;-><init>(Lde/telekom/epub/familysharing/FamilySharingPresenter;)V

    .line 178
    invoke-virtual {p1, p2, v1, v0}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p1

    .line 173
    invoke-direct {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingPresenter;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    :goto_0
    return-void
.end method

.method handleFamilyMemberSelected(Lde/telekom/epub/business/models/familysharing/MemberData;)V
    .locals 4

    .line 84
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_1

    .line 85
    iget-boolean v0, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->isUnshareAction:Z

    if-eqz v0, :cond_0

    .line 86
    invoke-static {}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnectionSilent()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$k0DmDW31QZ4EyWWgdbOZNqvP-nY;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$k0DmDW31QZ4EyWWgdbOZNqvP-nY;

    .line 87
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$Xk3Q_f0VBO1_ggViYprzbPRB3QE;

    invoke-direct {v1, p1}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$Xk3Q_f0VBO1_ggViYprzbPRB3QE;-><init>(Lde/telekom/epub/business/models/familysharing/MemberData;)V

    .line 88
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMapCompletable(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Completable;

    move-result-object v0

    .line 90
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Completable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Completable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingPresenter$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/familysharing/FamilySharingPresenter$1;-><init>(Lde/telekom/epub/familysharing/FamilySharingPresenter;Lde/telekom/epub/business/models/familysharing/MemberData;)V

    .line 91
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Completable;->subscribe(Lio/reactivex/rxjava3/core/CompletableObserver;)V

    goto :goto_0

    .line 110
    :cond_0
    invoke-static {}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnectionSilent()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 111
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$OxPw6NSgaFakpzgASjWtY39KbEQ;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$OxPw6NSgaFakpzgASjWtY39KbEQ;

    .line 112
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$zp9c-DUEYn0SBsHydz6SkSzYKaE;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$zp9c-DUEYn0SBsHydz6SkSzYKaE;-><init>(Lde/telekom/epub/familysharing/FamilySharingPresenter;Lde/telekom/epub/business/models/familysharing/MemberData;)V

    .line 113
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 115
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$h4YmohNiiWRueZwJpxKJHFb6AnM;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$h4YmohNiiWRueZwJpxKJHFb6AnM;

    new-instance v2, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$MQMEWjeogBz1QBgZg0gs1tkDmmY;

    invoke-direct {v2, p0}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$MQMEWjeogBz1QBgZg0gs1tkDmmY;-><init>(Lde/telekom/epub/familysharing/FamilySharingPresenter;)V

    new-instance v3, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$eyBHqTUKrICJx9eBCckI18dZxzg;

    invoke-direct {v3, p0, p1}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$eyBHqTUKrICJx9eBCckI18dZxzg;-><init>(Lde/telekom/epub/familysharing/FamilySharingPresenter;Lde/telekom/epub/business/models/familysharing/MemberData;)V

    .line 116
    invoke-virtual {v0, v1, v2, v3}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p1

    .line 110
    invoke-direct {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingPresenter;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    goto :goto_0

    .line 127
    :cond_1
    sget-object p1, Lde/telekom/epub/familysharing/FamilySharingPresenter;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Deliverable was null after one was already selected?"

    invoke-static {p1, v0}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method handleNoContentAvailable()V
    .locals 2

    .line 194
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->familySharingActivity:Lde/telekom/epub/familysharing/IFamilySharingActivity;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->familyMember:Lde/telekom/epub/business/models/familysharing/MemberData;

    invoke-interface {v0, v1}, Lde/telekom/epub/familysharing/IFamilySharingActivity;->showNoContentAvailableDialog(Lde/telekom/epub/business/models/familysharing/MemberData;)V

    return-void
.end method

.method public handleOnDestroy()V
    .locals 1

    .line 205
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 206
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->dispose()V

    :cond_0
    return-void
.end method

.method handleShareAnotherBook()V
    .locals 2

    const/4 v0, 0x0

    .line 188
    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 189
    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->familyMember:Lde/telekom/epub/business/models/familysharing/MemberData;

    .line 190
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->familySharingActivity:Lde/telekom/epub/familysharing/IFamilySharingActivity;

    invoke-interface {v1, v0, p0}, Lde/telekom/epub/familysharing/IFamilySharingActivity;->showContentSelectionGridView(Lde/telekom/epub/business/models/familysharing/MemberData;Lde/telekom/epub/familysharing/FamilySharingPresenter;)V

    return-void
.end method

.method public synthetic lambda$handleContentSelected$10$FamilySharingPresenter()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 181
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->familySharingActivity:Lde/telekom/epub/familysharing/IFamilySharingActivity;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->bookCover:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->familyMember:Lde/telekom/epub/business/models/familysharing/MemberData;

    iget-object v2, v2, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    iget-object v3, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v4}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAuthorString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v1, v2, v3, v4}, Lde/telekom/epub/familysharing/IFamilySharingActivity;->showSharedDialog(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->familyMember:Lde/telekom/epub/business/models/familysharing/MemberData;

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lde/telekom/epub/familysharing/FamilySharingPresenter;->handleRelationUpdate(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/models/familysharing/MemberData;Z)V

    return-void
.end method

.method public synthetic lambda$handleContentSelected$8$FamilySharingPresenter(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 175
    invoke-static {}, Lde/telekom/epub/business/rxnet/family/FamilyApiClient;->create()Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/business/models/familysharing/ShareData;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 176
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getUuid()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->familyMember:Lde/telekom/epub/business/models/familysharing/MemberData;

    iget-object v2, v2, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/business/models/familysharing/ShareData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p1, v0}, Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;->postShare(Lde/telekom/epub/business/models/familysharing/ShareData;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$handleFamilyMemberSelected$3$FamilySharingPresenter(Lde/telekom/epub/business/models/familysharing/MemberData;Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 114
    invoke-static {}, Lde/telekom/epub/business/rxnet/family/FamilyApiClient;->create()Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;

    move-result-object p2

    new-instance v0, Lde/telekom/epub/business/models/familysharing/ShareData;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getUuid()Ljava/lang/String;

    move-result-object v1

    iget-object p1, p1, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    invoke-direct {v0, v1, p1}, Lde/telekom/epub/business/models/familysharing/ShareData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p2, v0}, Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;->postShare(Lde/telekom/epub/business/models/familysharing/ShareData;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$handleFamilyMemberSelected$5$FamilySharingPresenter(Ljava/lang/Throwable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 117
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->familySharingActivity:Lde/telekom/epub/familysharing/IFamilySharingActivity;

    invoke-interface {v0}, Lde/telekom/epub/familysharing/IFamilySharingActivity;->enableFamilyMembersListView()V

    .line 118
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->familySharingActivity:Lde/telekom/epub/familysharing/IFamilySharingActivity;

    invoke-interface {v0, p1}, Lde/telekom/epub/familysharing/IFamilySharingActivity;->showErrorNotSharedDialog(Ljava/lang/Throwable;)V

    return-void
.end method

.method public synthetic lambda$handleFamilyMemberSelected$6$FamilySharingPresenter(Lde/telekom/epub/business/models/familysharing/MemberData;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 120
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->familySharingActivity:Lde/telekom/epub/familysharing/IFamilySharingActivity;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->bookCover:Landroid/graphics/Bitmap;

    iget-object v2, p1, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    iget-object v3, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 121
    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v4}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAuthorString()Ljava/lang/String;

    move-result-object v4

    .line 120
    invoke-interface {v0, v1, v2, v3, v4}, Lde/telekom/epub/familysharing/IFamilySharingActivity;->showSharedDialog(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iget-boolean v1, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter;->isUnshareAction:Z

    invoke-direct {p0, v0, p1, v1}, Lde/telekom/epub/familysharing/FamilySharingPresenter;->handleRelationUpdate(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/models/familysharing/MemberData;Z)V

    return-void
.end method
