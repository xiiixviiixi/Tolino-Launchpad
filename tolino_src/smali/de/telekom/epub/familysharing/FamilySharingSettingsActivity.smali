.class public Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "FamilySharingSettingsActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;
    }
.end annotation


# instance fields
.field private compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

.field private editFamilyDialog:Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;

.field private memberList:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 45
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->showEditNicknameDialog()V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;Landroid/content/Context;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->showLeaveFamilyDialog(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$1000(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->handleLeaveFamily()V

    return-void
.end method

.method static synthetic access$200(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;Lde/telekom/epub/business/models/familysharing/MemberData;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->removeFamilyMember(Lde/telekom/epub/business/models/familysharing/MemberData;)V

    return-void
.end method

.method static synthetic access$300(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->handleAddNewMember()V

    return-void
.end method

.method static synthetic access$400(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;Landroid/content/DialogInterface;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->updateNicknameRemotely(Landroid/content/DialogInterface;)V

    return-void
.end method

.method static synthetic access$600(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->updateViews()V

    return-void
.end method

.method static synthetic access$700(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;)Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;
    .locals 0

    .line 45
    iget-object p0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->editFamilyDialog:Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;

    return-object p0
.end method

.method static synthetic access$702(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;)Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;
    .locals 0

    .line 45
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->editFamilyDialog:Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;

    return-object p1
.end method

.method static synthetic access$800(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;)Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$EditFamilyListener;
    .locals 0

    .line 45
    invoke-direct {p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->getEditFamilyListener()Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$EditFamilyListener;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$900(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->handleOpenFamilyCollection()V

    return-void
.end method

.method private getEditFamilyListener()Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$EditFamilyListener;
    .locals 1

    .line 63
    new-instance v0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$1;-><init>(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;)V

    return-object v0
.end method

.method private handleAddNewMember()V
    .locals 2

    .line 244
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private handleLeaveFamily()V
    .locals 3

    .line 271
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->getOwner()Lde/telekom/epub/business/models/familysharing/MemberData;

    move-result-object v0

    .line 272
    invoke-static {}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnectionSilent()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSettingsActivity$nBubsrfsxYkPX8Iuh335rqJpKj8;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSettingsActivity$nBubsrfsxYkPX8Iuh335rqJpKj8;

    .line 273
    invoke-virtual {v1, v2}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSettingsActivity$Xf89qQFd8vf_T6adUWJCCsNbQoM;

    invoke-direct {v2, v0}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSettingsActivity$Xf89qQFd8vf_T6adUWJCCsNbQoM;-><init>(Lde/telekom/epub/business/models/familysharing/MemberData;)V

    .line 274
    invoke-virtual {v1, v2}, Lio/reactivex/rxjava3/core/Observable;->concatMapCompletable(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Completable;

    move-result-object v1

    .line 275
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v2

    invoke-virtual {v1, v2}, Lio/reactivex/rxjava3/core/Completable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Completable;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$10;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$10;-><init>(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;Lde/telekom/epub/business/models/familysharing/MemberData;)V

    .line 276
    invoke-virtual {v1, v2}, Lio/reactivex/rxjava3/core/Completable;->subscribe(Lio/reactivex/rxjava3/core/CompletableObserver;)V

    return-void
.end method

.method private handleOpenFamilyCollection()V
    .locals 3

    .line 236
    invoke-static {}, Lde/telekom/epub/business/DataFacade;->getCollectionFamily()Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object v0

    .line 237
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "de.telekom.epub.intent.EXTRA_COLLECTION"

    .line 238
    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    const-string v0, "de.telekom.epub.intent.EXTRA_COLLECTION_IS_STARTED_FROM_COLLECTION_OVERVIEW"

    const/4 v2, 0x0

    .line 239
    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 240
    invoke-virtual {p0, v1}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private initViews()V
    .locals 3

    const v0, 0x7f0800bd

    .line 188
    invoke-virtual {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    .line 189
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 190
    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$4;

    invoke-direct {v1, p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$4;-><init>(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0800ba

    .line 197
    invoke-virtual {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 198
    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$5;

    invoke-direct {v1, p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$5;-><init>(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0800b9

    .line 205
    invoke-virtual {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    const v1, 0x7f0e021c

    .line 206
    invoke-virtual {p0, v1}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 208
    new-instance v0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;

    invoke-direct {v0, p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;-><init>(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;)V

    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->memberList:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;

    const v0, 0x7f0802cd

    .line 210
    invoke-virtual {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomButton;

    .line 211
    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$6;

    invoke-direct {v1, p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$6;-><init>(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0802cf

    .line 221
    invoke-virtual {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 222
    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const v0, 0x7f0802d4

    .line 223
    invoke-virtual {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 224
    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const v0, 0x7f0802be

    .line 226
    invoke-virtual {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 227
    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$7;

    invoke-direct {v1, p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$7;-><init>(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic lambda$handleLeaveFamily$8(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 p0, 0x1

    .line 273
    invoke-static {p0, p0}, Lde/telekom/epub/business/rxnet/RxManager;->invokeAuth(ZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$handleLeaveFamily$9(Lde/telekom/epub/business/models/familysharing/MemberData;Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/CompletableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 274
    invoke-static {}, Lde/telekom/epub/business/rxnet/family/FamilyApiClient;->create()Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;

    move-result-object p1

    iget-object p0, p0, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    invoke-interface {p1, p0}, Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;->deleteMember(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Completable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$removeFamilyMember$6(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 p0, 0x1

    .line 164
    invoke-static {p0, p0}, Lde/telekom/epub/business/rxnet/RxManager;->invokeAuth(ZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$removeFamilyMember$7(Lde/telekom/epub/business/models/familysharing/MemberData;Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/CompletableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 165
    invoke-static {}, Lde/telekom/epub/business/rxnet/family/FamilyApiClient;->create()Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;

    move-result-object p1

    iget-object p0, p0, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    invoke-interface {p1, p0}, Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;->deleteMember(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Completable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$updateNicknameRemotely$1(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 p0, 0x1

    .line 136
    invoke-static {p0, p0}, Lde/telekom/epub/business/rxnet/RxManager;->invokeAuth(ZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$updateNicknameRemotely$2(Ljava/lang/String;Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 137
    invoke-static {}, Lde/telekom/epub/business/rxnet/family/FamilyApiClient;->create()Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/business/models/familysharing/NicknameData;

    invoke-direct {v0, p0}, Lde/telekom/epub/business/models/familysharing/NicknameData;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, v0}, Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;->putMyself(Lde/telekom/epub/business/models/familysharing/NicknameData;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$updateNicknameRemotely$3(Ljava/lang/String;Lde/telekom/epub/business/models/familysharing/MemberData;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 139
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->getOwner()Lde/telekom/epub/business/models/familysharing/MemberData;

    move-result-object p1

    .line 140
    iput-object p0, p1, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    .line 141
    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharing;->setOwner(Lde/telekom/epub/business/models/familysharing/MemberData;)V

    const/4 p0, 0x1

    .line 142
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-static {p0}, Lio/reactivex/rxjava3/core/Observable;->just(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    sget-object p1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v0, 0x64

    invoke-virtual {p0, v0, v1, p1}, Lio/reactivex/rxjava3/core/Observable;->delay(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method private removeFamilyMember(Lde/telekom/epub/business/models/familysharing/MemberData;)V
    .locals 2

    .line 163
    invoke-static {}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnectionSilent()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSettingsActivity$ssutkR5EBbSFgj-_XNYm_CKoiBM;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSettingsActivity$ssutkR5EBbSFgj-_XNYm_CKoiBM;

    .line 164
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSettingsActivity$GC686LUXNtKi-2S73jc7bZkrnPU;

    invoke-direct {v1, p1}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSettingsActivity$GC686LUXNtKi-2S73jc7bZkrnPU;-><init>(Lde/telekom/epub/business/models/familysharing/MemberData;)V

    .line 165
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMapCompletable(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Completable;

    move-result-object v0

    .line 166
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Completable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Completable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$3;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$3;-><init>(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;Lde/telekom/epub/business/models/familysharing/MemberData;)V

    .line 167
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Completable;->subscribe(Lio/reactivex/rxjava3/core/CompletableObserver;)V

    return-void
.end method

.method private showEditNicknameDialog()V
    .locals 13

    .line 100
    new-instance v7, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$2;

    invoke-direct {v7, p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$2;-><init>(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;)V

    .line 109
    invoke-virtual {p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0e0229

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f0e01af

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 110
    invoke-virtual {p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f0e0180

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    const/4 v10, 0x1

    const/4 v11, 0x1

    const/4 v12, 0x0

    move-object v0, p0

    .line 108
    invoke-static/range {v0 .. v12}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    .line 112
    move-object v1, v0

    check-cast v1, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    invoke-virtual {v1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->getEditTextInput()Landroid/widget/EditText;

    move-result-object v1

    .line 113
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->getOwner()Lde/telekom/epub/business/models/familysharing/MemberData;

    move-result-object v2

    iget-object v2, v2, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 114
    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-interface {v2}, Landroid/text/Editable;->length()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setSelection(I)V

    .line 115
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 118
    invoke-virtual {v2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    const/16 v4, 0xc8

    .line 119
    invoke-static {p0, v4}, Lde/telekom/epub/utils/UtilsDeviceInfo;->transformDpToPx(Landroid/content/Context;I)I

    move-result v4

    neg-int v4, v4

    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 120
    iget v4, v3, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit8 v4, v4, -0x3

    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 121
    invoke-virtual {v2, v3}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    :cond_0
    const/4 v2, 0x1

    new-array v2, v2, [Landroid/text/InputFilter;

    const/4 v3, 0x0

    .line 125
    new-instance v4, Landroid/text/InputFilter$LengthFilter;

    invoke-virtual {p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f09001e

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v5

    invoke-direct {v4, v5}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v4, v2, v3

    .line 126
    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 127
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private showLeaveFamilyDialog(Landroid/content/Context;)V
    .locals 2

    .line 248
    new-instance v0, Landroid/app/Dialog;

    const v1, 0x7f0f0112

    invoke-direct {v0, p1, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const p1, 0x7f0b009b

    .line 249
    invoke-virtual {v0, p1}, Landroid/app/Dialog;->setContentView(I)V

    .line 250
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v1, -0x1

    invoke-virtual {p1, v1, v1}, Landroid/view/Window;->setLayout(II)V

    const p1, 0x7f0802c3

    .line 251
    invoke-virtual {v0, p1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 252
    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$8;

    invoke-direct {v1, p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$8;-><init>(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;Landroid/app/Dialog;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0802c4

    .line 258
    invoke-virtual {v0, p1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 259
    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$9;

    invoke-direct {v1, p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$9;-><init>(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;Landroid/app/Dialog;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 267
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private startSync()V
    .locals 0

    return-void
.end method

.method private updateNicknameRemotely(Landroid/content/DialogInterface;)V
    .locals 2

    .line 131
    check-cast p1, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->getEditTextInput()Landroid/widget/EditText;

    move-result-object p1

    .line 132
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 134
    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharing;->isNicknameValid(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 135
    invoke-static {}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnectionSilent()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSettingsActivity$MGU-o6n0KxmAHzY6588zQplENuw;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSettingsActivity$MGU-o6n0KxmAHzY6588zQplENuw;

    .line 136
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSettingsActivity$tNWSlfakuC_nmLFJF6gI15qubMM;

    invoke-direct {v1, p1}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSettingsActivity$tNWSlfakuC_nmLFJF6gI15qubMM;-><init>(Ljava/lang/String;)V

    .line 137
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSettingsActivity$oXS9AEbuupuvcHgAKJf1ZzZzSkE;

    invoke-direct {v1, p1}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSettingsActivity$oXS9AEbuupuvcHgAKJf1ZzZzSkE;-><init>(Ljava/lang/String;)V

    .line 138
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    .line 143
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSettingsActivity$hDdh5zpVBfrmOVhVpRSA5w7X04w;

    invoke-direct {v0, p0}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSettingsActivity$hDdh5zpVBfrmOVhVpRSA5w7X04w;-><init>(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;)V

    new-instance v1, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSettingsActivity$9td-wkormh4aPenqeo_5MQJRNdY;

    invoke-direct {v1, p0}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSettingsActivity$9td-wkormh4aPenqeo_5MQJRNdY;-><init>(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;)V

    .line 144
    invoke-virtual {p1, v0, v1}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p1

    .line 149
    invoke-virtual {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    goto :goto_0

    :cond_0
    const p1, 0x7f0e0266

    .line 151
    invoke-static {p0, p1}, Lde/telekom/epub/utils/Utils;->showToast(Landroid/content/Context;I)V

    :goto_0
    return-void
.end method

.method private updateViews()V
    .locals 1

    .line 156
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->memberList:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->access$500(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;)V

    .line 157
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->editFamilyDialog:Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;

    if-eqz v0, :cond_0

    .line 158
    invoke-virtual {v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->update()V

    :cond_0
    return-void
.end method


# virtual methods
.method addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V
    .locals 1

    .line 418
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 419
    :cond_0
    new-instance v0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    .line 421
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0, p1}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    return-void
.end method

.method disposeAll()V
    .locals 1

    .line 425
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 426
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->dispose()V

    :cond_0
    return-void
.end method

.method protected getRootViewId()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public synthetic lambda$onCreate$0$FamilySharingSettingsActivity(Ljava/lang/Boolean;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 59
    invoke-direct {p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->updateViews()V

    return-void
.end method

.method public synthetic lambda$updateNicknameRemotely$4$FamilySharingSettingsActivity(Ljava/lang/Boolean;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const p1, 0x7f0e0265

    .line 145
    invoke-static {p0, p1}, Lde/telekom/epub/utils/Utils;->showToast(Landroid/content/Context;I)V

    .line 146
    invoke-direct {p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->updateViews()V

    return-void
.end method

.method public synthetic lambda$updateNicknameRemotely$5$FamilySharingSettingsActivity(Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const p1, 0x7f0e026b

    .line 147
    invoke-static {p0, p1}, Lde/telekom/epub/utils/Utils;->showToast(Landroid/content/Context;I)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 53
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b0098

    .line 54
    invoke-virtual {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->setContentView(I)V

    .line 55
    new-instance p1, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {p1}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    .line 56
    invoke-direct {p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->initViews()V

    .line 57
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->sync()Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    .line 58
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSettingsActivity$dGj12S59ihgsiw4qlDQb_qHa5yk;

    invoke-direct {v0, p0}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSettingsActivity$dGj12S59ihgsiw4qlDQb_qHa5yk;-><init>(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;)V

    sget-object v1, Lde/telekom/epub/familysharing/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;

    .line 59
    invoke-virtual {p1, v0, v1}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p1

    .line 57
    invoke-virtual {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    const/4 v0, 0x0

    .line 94
    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->editFamilyDialog:Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;

    .line 95
    invoke-virtual {p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->disposeAll()V

    .line 96
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onDestroy()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    return-void
.end method

.method public onResume()V
    .locals 0

    .line 88
    invoke-direct {p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->updateViews()V

    .line 89
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onResume()V

    return-void
.end method

.method protected onWifiRequestCanceled()V
    .locals 0

    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 0

    return-void
.end method
