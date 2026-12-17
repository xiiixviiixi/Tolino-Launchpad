.class public Lde/telekom/epub/familysharing/FamilySharingSetupActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "FamilySharingSetupActivity.java"

# interfaces
.implements Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;


# instance fields
.field private LOG_TAG:Ljava/lang/String;

.field REQUEST_AUTHORIZATION_CODE:I

.field private buttonMoreInfo:Landroid/view/View;

.field private buttonNext:Lde/telekom/epub/ui/views/TelekomButton;

.field private buttonPrevious:Lcom/shamanland/fonticon/FontIconView;

.field private owner:Lde/telekom/epub/business/models/familysharing/MemberData;

.field private presenter:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

.field private resellerList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanResellerFtu;",
            ">;"
        }
    .end annotation
.end field

.field private stepView:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 39
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    const/16 v0, 0x123

    .line 41
    iput v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->REQUEST_AUTHORIZATION_CODE:I

    .line 42
    const-class v0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;
    .locals 0

    .line 39
    iget-object p0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->presenter:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lcom/shamanland/fonticon/FontIconView;
    .locals 0

    .line 39
    iget-object p0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->buttonPrevious:Lcom/shamanland/fonticon/FontIconView;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/ui/views/TelekomButton;
    .locals 0

    .line 39
    iget-object p0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->buttonNext:Lde/telekom/epub/ui/views/TelekomButton;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/business/models/familysharing/MemberData;
    .locals 0

    .line 39
    iget-object p0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->owner:Lde/telekom/epub/business/models/familysharing/MemberData;

    return-object p0
.end method

.method static synthetic access$302(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;Lde/telekom/epub/business/models/familysharing/MemberData;)Lde/telekom/epub/business/models/familysharing/MemberData;
    .locals 0

    .line 39
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->owner:Lde/telekom/epub/business/models/familysharing/MemberData;

    return-object p1
.end method

.method static synthetic access$400(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Landroid/view/View;
    .locals 0

    .line 39
    iget-object p0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->buttonMoreInfo:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Ljava/util/List;
    .locals 0

    .line 39
    iget-object p0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->resellerList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic lambda$initStepReseller$0(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 p0, 0x1

    .line 298
    invoke-static {p0, p0}, Lde/telekom/epub/business/rxnet/RxManager;->invokeAuth(ZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$initStepReseller$1(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 299
    invoke-static {}, Lde/telekom/epub/business/rxnet/family/FamilyApiClient;->createForResellerlist()Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;

    move-result-object p0

    invoke-interface {p0}, Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;->getResellerList()Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public baseSetup()V
    .locals 2

    const v0, 0x7f0800b8

    .line 84
    invoke-virtual {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    .line 85
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const v0, 0x7f0800ba

    .line 87
    invoke-virtual {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/shamanland/fonticon/FontIconView;

    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->buttonPrevious:Lcom/shamanland/fonticon/FontIconView;

    .line 88
    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$1;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)V

    invoke-virtual {v0, v1}, Lcom/shamanland/fonticon/FontIconView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0800bb

    .line 94
    invoke-virtual {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/shamanland/fonticon/FontIconView;

    const/4 v1, 0x0

    .line 95
    invoke-virtual {v0, v1}, Lcom/shamanland/fonticon/FontIconView;->setVisibility(I)V

    .line 96
    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$2;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)V

    invoke-virtual {v0, v1}, Lcom/shamanland/fonticon/FontIconView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0802d8

    .line 103
    invoke-virtual {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->buttonMoreInfo:Landroid/view/View;

    .line 104
    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$3;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0802d7

    .line 111
    invoke-virtual {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomButton;

    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->buttonNext:Lde/telekom/epub/ui/views/TelekomButton;

    .line 112
    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$4;

    invoke-direct {v1, p0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$4;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0802da

    .line 119
    invoke-virtual {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->stepView:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    .line 120
    invoke-virtual {v0}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->disableTouchInterception()V

    .line 121
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->stepView:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$5;

    invoke-direct {v1, p0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$5;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->setSwipeGestureDetectedListener(Lde/telekom/epub/ui/views/SwipePagingLinearLayout$SwipeGestureDetectionListener;)V

    return-void
.end method

.method protected getRootViewId()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public initStepInvited()Lde/telekom/epub/familysharing/FamilySetupStep;
    .locals 3

    .line 269
    invoke-virtual {p0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b00a4

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 270
    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$10;

    invoke-direct {v1, p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$10;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;Landroid/view/View;)V

    .line 289
    new-instance v2, Lde/telekom/epub/familysharing/FamilySetupStep;

    invoke-direct {v2, v0, v1}, Lde/telekom/epub/familysharing/FamilySetupStep;-><init>(Landroid/view/View;Lde/telekom/epub/familysharing/FamilySetupStep$Handler;)V

    return-object v2
.end method

.method public initStepNickname()Lde/telekom/epub/familysharing/FamilySetupStep;
    .locals 4

    .line 167
    invoke-virtual {p0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b00a6

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0802e0

    .line 168
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    const-string v2, "input_method"

    .line 169
    invoke-virtual {p0, v2}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/inputmethod/InputMethodManager;

    .line 171
    new-instance v3, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$8;

    invoke-direct {v3, p0, v1, v2}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$8;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;Landroid/widget/EditText;Landroid/view/inputmethod/InputMethodManager;)V

    .line 223
    new-instance v1, Lde/telekom/epub/familysharing/FamilySetupStep;

    invoke-direct {v1, v0, v3}, Lde/telekom/epub/familysharing/FamilySetupStep;-><init>(Landroid/view/View;Lde/telekom/epub/familysharing/FamilySetupStep$Handler;)V

    return-object v1
.end method

.method public initStepNickname2()Lde/telekom/epub/familysharing/FamilySetupStep;
    .locals 4

    .line 429
    invoke-virtual {p0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b00a7

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0802df

    .line 430
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    const-string v2, "input_method"

    .line 431
    invoke-virtual {p0, v2}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/inputmethod/InputMethodManager;

    .line 433
    new-instance v3, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$13;

    invoke-direct {v3, p0, v1, v2}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$13;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;Landroid/widget/EditText;Landroid/view/inputmethod/InputMethodManager;)V

    .line 472
    new-instance v1, Lde/telekom/epub/familysharing/FamilySetupStep;

    invoke-direct {v1, v0, v3}, Lde/telekom/epub/familysharing/FamilySetupStep;-><init>(Landroid/view/View;Lde/telekom/epub/familysharing/FamilySetupStep$Handler;)V

    return-object v1
.end method

.method public initStepPass()Lde/telekom/epub/familysharing/FamilySetupStep;
    .locals 3

    .line 228
    invoke-virtual {p0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b00a8

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 229
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->getOwner()Lde/telekom/epub/business/models/familysharing/MemberData;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->owner:Lde/telekom/epub/business/models/familysharing/MemberData;

    .line 230
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->hasFamily()Z

    move-result v1

    .line 231
    new-instance v2, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9;

    invoke-direct {v2, p0, v0, v1}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;Landroid/view/View;Z)V

    .line 264
    new-instance v1, Lde/telekom/epub/familysharing/FamilySetupStep;

    invoke-direct {v1, v0, v2}, Lde/telekom/epub/familysharing/FamilySetupStep;-><init>(Landroid/view/View;Lde/telekom/epub/familysharing/FamilySetupStep$Handler;)V

    return-object v1
.end method

.method public initStepPleaseWait()Lde/telekom/epub/familysharing/FamilySetupStep;
    .locals 3

    .line 402
    invoke-virtual {p0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b00a9

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 404
    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$12;

    invoke-direct {v1, p0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$12;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)V

    .line 424
    new-instance v2, Lde/telekom/epub/familysharing/FamilySetupStep;

    invoke-direct {v2, v0, v1}, Lde/telekom/epub/familysharing/FamilySetupStep;-><init>(Landroid/view/View;Lde/telekom/epub/familysharing/FamilySetupStep$Handler;)V

    return-object v2
.end method

.method public initStepReseller()Lde/telekom/epub/familysharing/FamilySetupStep;
    .locals 5

    const v0, 0x7f0800b9

    .line 294
    invoke-virtual {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 295
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 296
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 297
    invoke-static {}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnectionSilent()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v2

    sget-object v3, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupActivity$slTGEL-h3KY8cR8dFo6TX-k7HDk;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupActivity$slTGEL-h3KY8cR8dFo6TX-k7HDk;

    .line 298
    invoke-virtual {v2, v3}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v2

    sget-object v3, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupActivity$2wwhaP_U-idqgotP1hiNxOVuXeE;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupActivity$2wwhaP_U-idqgotP1hiNxOVuXeE;

    .line 299
    invoke-virtual {v2, v3}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v2

    .line 300
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v3

    invoke-virtual {v2, v3}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v2

    new-instance v3, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupActivity$O8KX1bhF9t8Jx9-Jq2pVwh7pwLQ;

    invoke-direct {v3, p0}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupActivity$O8KX1bhF9t8Jx9-Jq2pVwh7pwLQ;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)V

    new-instance v4, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupActivity$WGAucb2Nafyl-gEBanuaStWhWu8;

    invoke-direct {v4, p0}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupActivity$WGAucb2Nafyl-gEBanuaStWhWu8;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)V

    .line 301
    invoke-virtual {v2, v3, v4}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v2

    .line 304
    iget-object v3, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->presenter:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    invoke-virtual {v3, v2}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    .line 305
    new-instance v2, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;

    invoke-direct {v2, p0, v0, v1}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;Landroid/widget/TextView;Landroid/widget/LinearLayout;)V

    .line 397
    new-instance v0, Lde/telekom/epub/familysharing/FamilySetupStep;

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/familysharing/FamilySetupStep;-><init>(Landroid/view/View;Lde/telekom/epub/familysharing/FamilySetupStep$Handler;)V

    return-object v0
.end method

.method public initStepShare()Lde/telekom/epub/familysharing/FamilySetupStep;
    .locals 3

    .line 508
    invoke-virtual {p0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b00ac

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 509
    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15;

    invoke-direct {v1, p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;Landroid/view/View;)V

    .line 542
    new-instance v2, Lde/telekom/epub/familysharing/FamilySetupStep;

    invoke-direct {v2, v0, v1}, Lde/telekom/epub/familysharing/FamilySetupStep;-><init>(Landroid/view/View;Lde/telekom/epub/familysharing/FamilySetupStep$Handler;)V

    return-object v2
.end method

.method public initStepStart()Lde/telekom/epub/familysharing/FamilySetupStep;
    .locals 3

    .line 137
    invoke-virtual {p0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b00ad

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0802d9

    .line 138
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$6;

    invoke-direct {v2, p0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$6;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 144
    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$7;

    invoke-direct {v1, p0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$7;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)V

    .line 162
    new-instance v2, Lde/telekom/epub/familysharing/FamilySetupStep;

    invoke-direct {v2, v0, v1}, Lde/telekom/epub/familysharing/FamilySetupStep;-><init>(Landroid/view/View;Lde/telekom/epub/familysharing/FamilySetupStep$Handler;)V

    return-object v2
.end method

.method public initStepWelcome()Lde/telekom/epub/familysharing/FamilySetupStep;
    .locals 5

    .line 477
    invoke-virtual {p0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b00ae

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0802ed

    .line 478
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const v2, 0x7f0802eb

    .line 479
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const v3, 0x7f0802ec

    .line 480
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 482
    new-instance v4, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$14;

    invoke-direct {v4, p0, v1, v2, v3}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$14;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    .line 503
    new-instance v1, Lde/telekom/epub/familysharing/FamilySetupStep;

    invoke-direct {v1, v0, v4}, Lde/telekom/epub/familysharing/FamilySetupStep;-><init>(Landroid/view/View;Lde/telekom/epub/familysharing/FamilySetupStep$Handler;)V

    return-object v1
.end method

.method public synthetic lambda$initStepReseller$2$FamilySharingSetupActivity(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 302
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->resellerList:Ljava/util/List;

    return-void
.end method

.method public synthetic lambda$initStepReseller$3$FamilySharingSetupActivity(Ljava/lang/Throwable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 303
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->presenter:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    invoke-virtual {v0, p1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->handleBackendJoinError(Ljava/lang/Throwable;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 564
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/BaseActivity;->onActivityResult(IILandroid/content/Intent;)V

    .line 565
    iget v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->REQUEST_AUTHORIZATION_CODE:I

    if-ne p1, v0, :cond_2

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    .line 567
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->presenter:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    const-string p2, "AUTHORIZATION_CODE"

    invoke-virtual {p3, p2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->handleGotAuthorizationCode(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    if-nez p2, :cond_1

    .line 569
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->presenter:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    invoke-virtual {p1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->handlePreviousStep()V

    goto :goto_0

    .line 571
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->presenter:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    new-instance p2, Ljava/lang/Throwable;

    const-string p3, "Failed to acquire authorization code"

    invoke-direct {p2, p3}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->handleBackendJoinError(Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 54
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 55
    new-instance p1, Lde/telekom/epub/business/models/familysharing/MemberData;

    const-string v0, ""

    invoke-direct {p1, v0, v0}, Lde/telekom/epub/business/models/familysharing/MemberData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->owner:Lde/telekom/epub/business/models/familysharing/MemberData;

    const p1, 0x7f0b00a2

    .line 56
    invoke-virtual {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->setContentView(I)V

    .line 57
    new-instance p1, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    invoke-direct {p1, p0, p0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;-><init>(Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;Landroid/content/Context;)V

    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->presenter:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    .line 58
    invoke-virtual {p1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->initView()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 75
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->presenter:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    if-eqz v0, :cond_0

    .line 76
    invoke-virtual {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->disposeAll()V

    .line 78
    :cond_0
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onDestroy()V

    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 69
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    .line 70
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onPause()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 63
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onResume()V

    .line 64
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->stepView:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->getPageButtonViewListener()Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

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

.method public replaceView(Landroid/view/View;)V
    .locals 1

    .line 547
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->stepView:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->removeAllViews()V

    .line 548
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->stepView:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method public showDialog(Landroid/app/Dialog;)V
    .locals 0

    .line 552
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method public startAuthorizationActivity(Ljava/lang/String;)V
    .locals 2

    .line 557
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/AuthorizationActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "AUTHORIZATION_URL"

    .line 558
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 559
    iget p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->REQUEST_AUTHORIZATION_CODE:I

    invoke-virtual {p0, v0, p1}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method
