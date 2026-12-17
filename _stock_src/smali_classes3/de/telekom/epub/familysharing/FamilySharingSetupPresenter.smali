.class Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;
.super Ljava/lang/Object;
.source "FamilySharingSetupPresenter.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static final STEP_AFTER_NICKNAME:I = 0x2


# instance fields
.field private compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

.field private final context:Landroid/content/Context;

.field private currentStep:I

.field private familyAccessToken:Ljava/lang/String;

.field private familySetupActivity:Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;

.field private helper:Lde/telekom/epub/business/service/ServiceHelper;

.field private newMemberId:Ljava/lang/String;

.field private newMemberNickname:Ljava/lang/String;

.field private oAuthClientId:Ljava/lang/String;

.field private oAuthScopeFamily:Ljava/lang/String;

.field private oAuthUrlAccessToken:Ljava/lang/String;

.field private selectedResellerId:J

.field private setupSteps:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/familysharing/FamilySetupStep;",
            ">;"
        }
    .end annotation
.end field

.field private startStep:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 42
    const-class v0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;Landroid/content/Context;)V
    .locals 1

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 47
    iput v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->currentStep:I

    .line 48
    iput v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->startStep:I

    .line 63
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->familySetupActivity:Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;

    .line 64
    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->context:Landroid/content/Context;

    .line 65
    invoke-static {}, Lde/telekom/epub/business/service/ServiceHelper;->getInstance()Lde/telekom/epub/business/service/ServiceHelper;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->helper:Lde/telekom/epub/business/service/ServiceHelper;

    .line 66
    new-instance p1, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {p1}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    .line 67
    check-cast p2, Landroid/app/Activity;

    const/4 p1, 0x1

    invoke-static {p2, p1}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnection(Landroid/app/Activity;Z)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    sget-object p2, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$qM4ILixxVX8Im6XSJ_vw0cdSXGE;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$qM4ILixxVX8Im6XSJ_vw0cdSXGE;

    .line 68
    invoke-virtual {p1, p2}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    new-instance p2, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$HcaHWaWuBhvwAgA1NGuS8XGKy7U;

    invoke-direct {p2, p0}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$HcaHWaWuBhvwAgA1NGuS8XGKy7U;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)V

    sget-object v0, Lde/telekom/epub/familysharing/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;

    .line 69
    invoke-virtual {p1, p2, v0}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p1

    .line 70
    invoke-virtual {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)I
    .locals 0

    .line 39
    iget p0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->currentStep:I

    return p0
.end method

.method static synthetic access$008(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)I
    .locals 2

    .line 39
    iget v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->currentStep:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->currentStep:I

    return v0
.end method

.method static synthetic access$100(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)Ljava/util/List;
    .locals 0

    .line 39
    iget-object p0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->setupSteps:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)V
    .locals 0

    .line 39
    invoke-direct {p0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->doNextStep()V

    return-void
.end method

.method static synthetic access$300()Ljava/lang/String;
    .locals 1

    .line 39
    sget-object v0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$400(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;
    .locals 0

    .line 39
    iget-object p0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->familySetupActivity:Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;

    return-object p0
.end method

.method static synthetic access$502(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 39
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->oAuthUrlAccessToken:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$600(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)Ljava/lang/String;
    .locals 0

    .line 39
    iget-object p0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->oAuthScopeFamily:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$602(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 39
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->oAuthScopeFamily:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$700(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)Ljava/lang/String;
    .locals 0

    .line 39
    iget-object p0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->oAuthClientId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$702(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 39
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->oAuthClientId:Ljava/lang/String;

    return-object p1
.end method

.method private addFamilyBackend()V
    .locals 3

    .line 354
    invoke-static {}, Lde/telekom/epub/business/rxnet/RxManager;->invokeConnAuth()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$4y48cvNQTT_B_c_Qul2E0KVjdSw;

    invoke-direct {v1, p0}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$4y48cvNQTT_B_c_Qul2E0KVjdSw;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)V

    .line 355
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 357
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 358
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$aDrQ2xP6BZ4XrTCi9l8SNgeL-h0;

    invoke-direct {v1, p0}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$aDrQ2xP6BZ4XrTCi9l8SNgeL-h0;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)V

    new-instance v2, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$Jobq8B9VdwgJTANr9cNyVdODTpI;

    invoke-direct {v2, p0}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$Jobq8B9VdwgJTANr9cNyVdODTpI;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)V

    .line 359
    invoke-virtual {v0, v1, v2}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v0

    .line 407
    invoke-virtual {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method

.method private checkFamilyStatus()V
    .locals 3

    .line 74
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->hasFamily()Z

    move-result v0

    if-nez v0, :cond_0

    .line 75
    invoke-static {}, Lde/telekom/epub/business/rxnet/RxManager;->invokeConnAuth()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$wZgQP_YH5T00qE7gJxUom2Lu_fM;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$wZgQP_YH5T00qE7gJxUom2Lu_fM;

    .line 76
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 77
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$DqTYwwbX55fY80VUXSTGM8oL6vY;

    invoke-direct {v1, p0}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$DqTYwwbX55fY80VUXSTGM8oL6vY;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)V

    sget-object v2, Lde/telekom/epub/familysharing/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;

    .line 78
    invoke-virtual {v0, v1, v2}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v0

    .line 87
    invoke-virtual {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    :cond_0
    return-void
.end method

.method private doNextStep()V
    .locals 3

    .line 126
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->context:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnection(Landroid/app/Activity;Z)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$ODqaCO1t36EV3jxZX47uO4-t5Oc;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$ODqaCO1t36EV3jxZX47uO4-t5Oc;

    .line 127
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$VlyFOt9cfgPGbKxEKMwvHt3RXPQ;

    invoke-direct {v1, p0}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$VlyFOt9cfgPGbKxEKMwvHt3RXPQ;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)V

    sget-object v2, Lde/telekom/epub/familysharing/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;

    .line 128
    invoke-virtual {v0, v1, v2}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v0

    .line 136
    invoke-virtual {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method

.method private getCurrentStep()I
    .locals 1

    .line 106
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->hasFamily()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    return v0

    .line 109
    :cond_0
    iget v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->currentStep:I

    return v0
.end method

.method private handleBackendResponseException(Lde/telekom/epub/business/exceptions/BackendResponseException;)Ljava/lang/String;
    .locals 8

    const-string v0, ""

    .line 222
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-virtual {p1}, Lde/telekom/epub/business/exceptions/BackendResponseException;->getErrorMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "errors"

    .line 223
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v2, -0x1

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v3

    const/4 v4, 0x4

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    sparse-switch v3, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "validation.constraints.handshake-with-invitee"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v1, 0x4

    goto :goto_1

    :sswitch_1
    const-string v1, "validation.constraints.initiator-of-another-family-time-period"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v1, 0x2

    goto :goto_1

    :sswitch_2
    const-string v1, "validation.constraints.invitee-of-another-family-time-period"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    goto :goto_1

    :sswitch_3
    const-string v3, "validation.constraints.already-member-in-family"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_1

    :sswitch_4
    const-string v1, "validation.constraints.family-members-max"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v1, 0x3

    goto :goto_1

    :cond_0
    :goto_0
    const/4 v1, -0x1

    :goto_1
    if-eqz v1, :cond_4

    if-eq v1, v7, :cond_3

    if-eq v1, v6, :cond_3

    if-eq v1, v5, :cond_2

    if-eq v1, v4, :cond_1

    return-object v0

    .line 232
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->context:Landroid/content/Context;

    const v1, 0x7f0e0238

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 230
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->context:Landroid/content/Context;

    const v1, 0x7f0e023c

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 228
    :cond_3
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->context:Landroid/content/Context;

    const v1, 0x7f0e023d

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 225
    :cond_4
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->context:Landroid/content/Context;

    const v1, 0x7f0e023a

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x323d936c -> :sswitch_4
        0x11e2537b -> :sswitch_3
        0x2a0df51a -> :sswitch_2
        0x354a10cd -> :sswitch_1
        0x4a7c4ad8 -> :sswitch_0
    .end sparse-switch
.end method

.method private handleSkipStep()V
    .locals 2

    .line 146
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->context:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$1;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private initFamilySetupSteps()V
    .locals 2

    .line 113
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->setupSteps:Ljava/util/List;

    .line 114
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->familySetupActivity:Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;

    invoke-interface {v1}, Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;->initStepStart()Lde/telekom/epub/familysharing/FamilySetupStep;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 115
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->setupSteps:Ljava/util/List;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->familySetupActivity:Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;

    invoke-interface {v1}, Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;->initStepNickname()Lde/telekom/epub/familysharing/FamilySetupStep;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 116
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->setupSteps:Ljava/util/List;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->familySetupActivity:Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;

    invoke-interface {v1}, Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;->initStepPass()Lde/telekom/epub/familysharing/FamilySetupStep;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 117
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->setupSteps:Ljava/util/List;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->familySetupActivity:Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;

    invoke-interface {v1}, Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;->initStepInvited()Lde/telekom/epub/familysharing/FamilySetupStep;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 118
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->setupSteps:Ljava/util/List;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->familySetupActivity:Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;

    invoke-interface {v1}, Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;->initStepReseller()Lde/telekom/epub/familysharing/FamilySetupStep;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 119
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->setupSteps:Ljava/util/List;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->familySetupActivity:Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;

    invoke-interface {v1}, Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;->initStepPleaseWait()Lde/telekom/epub/familysharing/FamilySetupStep;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 120
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->setupSteps:Ljava/util/List;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->familySetupActivity:Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;

    invoke-interface {v1}, Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;->initStepNickname2()Lde/telekom/epub/familysharing/FamilySetupStep;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 121
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->setupSteps:Ljava/util/List;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->familySetupActivity:Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;

    invoke-interface {v1}, Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;->initStepWelcome()Lde/telekom/epub/familysharing/FamilySetupStep;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 122
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->setupSteps:Ljava/util/List;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->familySetupActivity:Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;

    invoke-interface {v1}, Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;->initStepShare()Lde/telekom/epub/familysharing/FamilySetupStep;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method static synthetic lambda$checkFamilyStatus$2(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 76
    invoke-static {}, Lde/telekom/epub/business/rxnet/family/FamilyApiClient;->create()Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;

    move-result-object p0

    invoke-interface {p0}, Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;->getMyself()Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$doNextStep$4(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 p0, 0x1

    .line 127
    invoke-static {p0, p0}, Lde/telekom/epub/business/rxnet/RxManager;->invokeAuth(ZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$handleSelectedResellerId$7(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 p0, 0x1

    .line 267
    invoke-static {p0, p0}, Lde/telekom/epub/business/rxnet/RxManager;->invokeAuth(ZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$new$0(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 p0, 0x1

    .line 68
    invoke-static {p0, p0}, Lde/telekom/epub/business/rxnet/RxManager;->invokeAuth(ZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$null$20(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 387
    invoke-static {}, Lde/telekom/epub/business/rxnet/family/FamilyApiClient;->create()Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;

    move-result-object p0

    invoke-interface {p0}, Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;->getMyself()Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$null$21(Ljava/util/List;Lde/telekom/epub/business/models/familysharing/MemberData;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 391
    new-instance v0, Lde/telekom/epub/business/models/familysharing/MemberData;

    iget-object v1, p1, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    iget-object p1, p1, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    invoke-direct {v0, v1, p1}, Lde/telekom/epub/business/models/familysharing/MemberData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharing;->setOwner(Lde/telekom/epub/business/models/familysharing/MemberData;)V

    .line 392
    invoke-static {p0}, Lde/telekom/epub/familysharing/FamilySharing;->setFamilyMembers(Ljava/util/List;)V

    const/4 p0, 0x1

    .line 393
    invoke-static {p0}, Lde/telekom/epub/familysharing/FamilySharing;->setHasFamily(Z)V

    return-void
.end method

.method static synthetic lambda$putNicknameBackend$15(Lde/telekom/epub/business/models/familysharing/MemberData;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    return-void
.end method

.method private putNicknameBackend()V
    .locals 3

    .line 344
    invoke-static {}, Lde/telekom/epub/business/rxnet/RxManager;->invokeConnAuth()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$wxRC5cEsKc0ffW5foDZCxoyS8cs;

    invoke-direct {v1, p0}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$wxRC5cEsKc0ffW5foDZCxoyS8cs;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)V

    .line 345
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 347
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$qFiKyUSJPHAcpX_1ozKceBpJ7mE;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$qFiKyUSJPHAcpX_1ozKceBpJ7mE;

    sget-object v2, Lde/telekom/epub/familysharing/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;

    .line 348
    invoke-virtual {v0, v1, v2}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v0

    .line 350
    invoke-virtual {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method

.method private setFamilyAccesToken(Ljava/lang/String;)V
    .locals 0

    .line 317
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->familyAccessToken:Ljava/lang/String;

    return-void
.end method

.method private showJoinErrorDialog(Ljava/lang/String;)V
    .locals 3

    .line 242
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->context:Landroid/content/Context;

    const v2, 0x7f0f0112

    invoke-direct {v0, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const v1, 0x7f0b00a3

    .line 243
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(I)V

    .line 244
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/4 v2, -0x1

    invoke-virtual {v1, v2, v2}, Landroid/view/Window;->setLayout(II)V

    const v1, 0x7f0802dc

    .line 245
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomButton;

    .line 246
    new-instance v2, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$5;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$5;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;Landroid/app/Dialog;)V

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    if-eqz p1, :cond_0

    .line 253
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    const v1, 0x7f0802dd

    .line 254
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 255
    invoke-virtual {v1, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 257
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->familySetupActivity:Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;

    invoke-interface {p1, v0}, Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;->showDialog(Landroid/app/Dialog;)V

    return-void
.end method

.method private startStep(Lde/telekom/epub/familysharing/FamilySetupStep;)V
    .locals 2

    .line 100
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->familySetupActivity:Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;

    invoke-virtual {p1}, Lde/telekom/epub/familysharing/FamilySetupStep;->getView()Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;->replaceView(Landroid/view/View;)V

    .line 101
    invoke-virtual {p1}, Lde/telekom/epub/familysharing/FamilySetupStep;->onStepStart()V

    return-void
.end method


# virtual methods
.method addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V
    .locals 1

    .line 425
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 426
    :cond_0
    new-instance v0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    .line 428
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0, p1}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    return-void
.end method

.method disposeAll()V
    .locals 1

    .line 432
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 433
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->dispose()V

    :cond_0
    return-void
.end method

.method getNewMemberNickname()Ljava/lang/String;
    .locals 1

    .line 59
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->newMemberNickname:Ljava/lang/String;

    return-object v0
.end method

.method handleBackendJoinError(Ljava/lang/Throwable;)V
    .locals 0

    .line 207
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 211
    :try_start_0
    throw p1
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendResponseException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const-string p1, ""

    goto :goto_0

    :catch_0
    move-exception p1

    .line 213
    invoke-direct {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->handleBackendResponseException(Lde/telekom/epub/business/exceptions/BackendResponseException;)Ljava/lang/String;

    move-result-object p1

    .line 217
    :goto_0
    invoke-direct {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->showJoinErrorDialog(Ljava/lang/String;)V

    return-void
.end method

.method handleCloseButton()V
    .locals 3

    .line 181
    iget v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->currentStep:I

    iget v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->startStep:I

    if-eq v0, v1, :cond_1

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->setupSteps:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x2

    if-lt v0, v1, :cond_0

    goto :goto_0

    .line 184
    :cond_0
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->context:Landroid/content/Context;

    const v2, 0x7f0f0112

    invoke-direct {v0, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const v1, 0x7f0b00aa

    .line 185
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(I)V

    .line 186
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/4 v2, -0x1

    invoke-virtual {v1, v2, v2}, Landroid/view/Window;->setLayout(II)V

    const v1, 0x7f0802e2

    .line 187
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomButton;

    .line 188
    new-instance v2, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$3;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$3;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;Landroid/app/Dialog;)V

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0802e3

    .line 194
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomButton;

    .line 195
    new-instance v2, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$4;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$4;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;Landroid/app/Dialog;)V

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 202
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->familySetupActivity:Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;

    invoke-interface {v1, v0}, Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;->showDialog(Landroid/app/Dialog;)V

    goto :goto_1

    .line 182
    :cond_1
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->familySetupActivity:Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;

    invoke-interface {v0}, Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;->finish()V

    :goto_1
    return-void
.end method

.method handleGotAuthorizationCode(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "handleGotAuthorizationCode: Calling Family Auth Flow..."

    .line 321
    invoke-static {v1, v0}, Ltimber/log/Timber;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 322
    invoke-static {}, Lde/telekom/epub/business/rxnet/RxManager;->invokeConnAuth()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$5QC8diK_JZ8F114ByK9k7KOdu-g;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$5QC8diK_JZ8F114ByK9k7KOdu-g;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;Ljava/lang/String;)V

    .line 323
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$V871ckX50vAHNxzLy8blsGOI_M8;

    invoke-direct {v0, p0}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$V871ckX50vAHNxzLy8blsGOI_M8;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)V

    .line 324
    invoke-virtual {p1, v0}, Lio/reactivex/rxjava3/core/Observable;->doOnNext(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$lar3XdSNpNAUZiDiBnaDYvM4xeg;

    invoke-direct {v0, p0}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$lar3XdSNpNAUZiDiBnaDYvM4xeg;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)V

    .line 325
    invoke-virtual {p1, v0}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    .line 326
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    .line 327
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$Jkaakhucdo7eWg93WlmIEKdDN7c;

    invoke-direct {v0, p0}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$Jkaakhucdo7eWg93WlmIEKdDN7c;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)V

    new-instance v1, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$3-sGlC3TEX3d9QtkUOKHVMmL540;

    invoke-direct {v1, p0}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$3-sGlC3TEX3d9QtkUOKHVMmL540;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)V

    .line 328
    invoke-virtual {p1, v0, v1}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p1

    .line 340
    invoke-virtual {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method

.method handleNewMemberNicknameEntered(Ljava/lang/String;)V
    .locals 0

    .line 411
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->newMemberNickname:Ljava/lang/String;

    .line 412
    invoke-direct {p0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->putNicknameBackend()V

    .line 413
    invoke-direct {p0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->addFamilyBackend()V

    return-void
.end method

.method handleNewMemberNicknameInvalid()V
    .locals 2

    .line 261
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->context:Landroid/content/Context;

    const v1, 0x7f0e0266

    invoke-static {v0, v1}, Lde/telekom/epub/utils/Utils;->showToast(Landroid/content/Context;I)V

    return-void
.end method

.method handleNextStep()V
    .locals 2

    .line 140
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->setupSteps:Ljava/util/List;

    iget v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->currentStep:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/familysharing/FamilySetupStep;

    invoke-virtual {v0}, Lde/telekom/epub/familysharing/FamilySetupStep;->onStepFinish()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 141
    invoke-direct {p0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->doNextStep()V

    :cond_0
    return-void
.end method

.method handleNextStepLastStepAsync(Ljava/lang/Throwable;)V
    .locals 2

    .line 158
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->familySetupActivity:Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;

    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$2;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$2;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;Ljava/lang/Throwable;)V

    invoke-interface {v0, v1}, Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method handlePreviousStep()V
    .locals 2

    .line 173
    iget v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->currentStep:I

    iget v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->startStep:I

    if-eq v0, v1, :cond_0

    .line 174
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->setupSteps:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/familysharing/FamilySetupStep;

    invoke-virtual {v0}, Lde/telekom/epub/familysharing/FamilySetupStep;->onStepCancel()V

    .line 175
    iget v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->currentStep:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->currentStep:I

    .line 176
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->setupSteps:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/familysharing/FamilySetupStep;

    invoke-direct {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->startStep(Lde/telekom/epub/familysharing/FamilySetupStep;)V

    :cond_0
    return-void
.end method

.method handleSelectedResellerId(J)V
    .locals 2

    .line 265
    invoke-virtual {p0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->handleNextStep()V

    .line 266
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->context:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnection(Landroid/app/Activity;Z)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$tkyLQLqLEVEU_lYfL79O525werc;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$tkyLQLqLEVEU_lYfL79O525werc;

    .line 267
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 268
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$WstY7utrlXBa5isSonj329LzrB8;

    invoke-direct {v1, p0, p1, p2}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$WstY7utrlXBa5isSonj329LzrB8;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;J)V

    sget-object p1, Lde/telekom/epub/familysharing/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;

    .line 269
    invoke-virtual {v0, v1, p1}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p1

    .line 313
    invoke-virtual {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method

.method handleSharingButtonClicked()V
    .locals 4

    .line 417
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->newMemberId:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 418
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->context:Landroid/content/Context;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharing;->share(Landroid/content/Context;)V

    goto :goto_0

    .line 420
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->context:Landroid/content/Context;

    new-instance v2, Lde/telekom/epub/business/models/familysharing/MemberData;

    iget-object v3, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->newMemberNickname:Ljava/lang/String;

    invoke-direct {v2, v0, v3}, Lde/telekom/epub/business/models/familysharing/MemberData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1, v2}, Lde/telekom/epub/familysharing/FamilySharing;->share(Landroid/content/Context;Lde/telekom/epub/business/models/familysharing/MemberData;)V

    :goto_0
    return-void
.end method

.method initView()V
    .locals 2

    .line 92
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->familySetupActivity:Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;

    invoke-interface {v0}, Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;->baseSetup()V

    .line 93
    invoke-direct {p0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->initFamilySetupSteps()V

    .line 94
    invoke-direct {p0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->getCurrentStep()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->currentStep:I

    .line 95
    iput v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->startStep:I

    .line 96
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->setupSteps:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/familysharing/FamilySetupStep;

    invoke-direct {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->startStep(Lde/telekom/epub/familysharing/FamilySetupStep;)V

    return-void
.end method

.method public synthetic lambda$addFamilyBackend$16$FamilySharingSetupPresenter(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 356
    invoke-static {}, Lde/telekom/epub/business/rxnet/family/FamilyApiClient;->create()Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/business/models/familysharing/FamilyDataUpdate;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->familyAccessToken:Ljava/lang/String;

    iget-wide v2, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->selectedResellerId:J

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/business/models/familysharing/FamilyDataUpdate;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p1, v0}, Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;->postFamily(Lde/telekom/epub/business/models/familysharing/FamilyDataUpdate;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$addFamilyBackend$23$FamilySharingSetupPresenter(Lde/telekom/epub/business/models/familysharing/FamilyData;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 360
    invoke-virtual {p1}, Lde/telekom/epub/business/models/familysharing/FamilyData;->getMembers()Ljava/util/List;

    move-result-object p1

    .line 362
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/models/familysharing/MemberData;

    .line 363
    iget-object v2, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->newMemberNickname:Ljava/lang/String;

    iget-object v3, v1, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 364
    iget-object v2, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->newMemberId:Ljava/lang/String;

    if-nez v2, :cond_1

    .line 365
    iget-object v1, v1, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    iput-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->newMemberId:Ljava/lang/String;

    goto :goto_0

    .line 369
    :cond_1
    invoke-static {}, Lde/telekom/epub/business/rxnet/RxManager;->invokeConnAuth()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$I5-Z1ixdwY7pFi5nayAOyKqhFvk;

    invoke-direct {v2, p0}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$I5-Z1ixdwY7pFi5nayAOyKqhFvk;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)V

    .line 370
    invoke-virtual {v1, v2}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v1

    .line 371
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v2

    invoke-virtual {v1, v2}, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v1

    .line 372
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v2

    invoke-virtual {v1, v2}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$2-OpYGoNlS_3kVttlGHNdu_LefQ;

    invoke-direct {v2, p0}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$2-OpYGoNlS_3kVttlGHNdu_LefQ;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)V

    new-instance v3, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$d-SJji1V16ji8DwyHlIeRoRQVQw;

    invoke-direct {v3, p0}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$d-SJji1V16ji8DwyHlIeRoRQVQw;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)V

    .line 373
    invoke-virtual {v1, v2, v3}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v1

    .line 379
    invoke-virtual {p0, v1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    goto :goto_0

    .line 385
    :cond_2
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->getOwner()Lde/telekom/epub/business/models/familysharing/MemberData;

    move-result-object v0

    iget-object v0, v0, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 386
    invoke-static {}, Lde/telekom/epub/business/rxnet/RxManager;->invokeConnAuth()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$PXnN_KmXPHesv-PqpTCA-bXCXBQ;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$PXnN_KmXPHesv-PqpTCA-bXCXBQ;

    .line 387
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 388
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 389
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$TK9dp9BXxpixOj5fa65igC9jwUo;

    invoke-direct {v1, p1}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$TK9dp9BXxpixOj5fa65igC9jwUo;-><init>(Ljava/util/List;)V

    new-instance p1, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$HtTBUlBuPqI59IHcbaXrXfzP0ho;

    invoke-direct {p1, p0}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$HtTBUlBuPqI59IHcbaXrXfzP0ho;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)V

    .line 390
    invoke-virtual {v0, v1, p1}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p1

    .line 398
    invoke-virtual {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    goto :goto_1

    .line 400
    :cond_3
    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharing;->setFamilyMembers(Ljava/util/List;)V

    :goto_1
    const/4 p1, 0x0

    .line 402
    invoke-virtual {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->handleNextStepLastStepAsync(Ljava/lang/Throwable;)V

    return-void
.end method

.method public synthetic lambda$addFamilyBackend$24$FamilySharingSetupPresenter(Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 404
    invoke-static {p1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    .line 405
    invoke-virtual {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->handleBackendJoinError(Ljava/lang/Throwable;)V

    return-void
.end method

.method public synthetic lambda$checkFamilyStatus$3$FamilySharingSetupPresenter(Lde/telekom/epub/business/models/familysharing/MemberData;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 79
    iget-object v0, p1, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p1, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 81
    new-instance v0, Lde/telekom/epub/business/models/familysharing/MemberData;

    iget-object v1, p1, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    iget-object p1, p1, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    invoke-direct {v0, v1, p1}, Lde/telekom/epub/business/models/familysharing/MemberData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharing;->setOwner(Lde/telekom/epub/business/models/familysharing/MemberData;)V

    const/4 p1, 0x1

    .line 82
    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharing;->setHasFamily(Z)V

    .line 83
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->familySetupActivity:Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;

    invoke-interface {p1}, Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;->finish()V

    .line 84
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->context:Landroid/content/Context;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->context:Landroid/content/Context;

    const-class v2, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :cond_0
    return-void
.end method

.method public synthetic lambda$doNextStep$6$FamilySharingSetupPresenter(Ljava/lang/Boolean;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 129
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->context:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    new-instance v0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$tHUomsm-G8XEP3F0y9YuEndHVaY;

    invoke-direct {v0, p0}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$tHUomsm-G8XEP3F0y9YuEndHVaY;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public synthetic lambda$handleGotAuthorizationCode$10$FamilySharingSetupPresenter(Lde/telekom/epub/business/rxnet/auth/AccessTokenResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 324
    invoke-virtual {p1}, Lde/telekom/epub/business/rxnet/auth/AccessTokenResult;->getAccessToken()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->setFamilyAccesToken(Ljava/lang/String;)V

    return-void
.end method

.method public synthetic lambda$handleGotAuthorizationCode$11$FamilySharingSetupPresenter(Lde/telekom/epub/business/rxnet/auth/AccessTokenResult;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 325
    invoke-virtual {p1}, Lde/telekom/epub/business/rxnet/auth/AccessTokenResult;->getAccessToken()Ljava/lang/String;

    move-result-object p1

    iget-wide v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->selectedResellerId:J

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lde/telekom/epub/business/rxnet/family/FamilyApiClient;->createForNewMember(Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;->getMyself()Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$handleGotAuthorizationCode$12$FamilySharingSetupPresenter(Lde/telekom/epub/business/models/familysharing/MemberData;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 329
    iget-object v0, p1, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 330
    iget-object p1, p1, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->newMemberNickname:Ljava/lang/String;

    .line 331
    invoke-direct {p0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->addFamilyBackend()V

    .line 332
    invoke-direct {p0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->handleSkipStep()V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 334
    invoke-virtual {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->handleNextStepLastStepAsync(Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public synthetic lambda$handleGotAuthorizationCode$13$FamilySharingSetupPresenter(Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 337
    invoke-static {p1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    .line 338
    invoke-virtual {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->handleBackendJoinError(Ljava/lang/Throwable;)V

    return-void
.end method

.method public synthetic lambda$handleGotAuthorizationCode$9$FamilySharingSetupPresenter(Ljava/lang/String;Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 323
    iget-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->oAuthClientId:Ljava/lang/String;

    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->oAuthScopeFamily:Ljava/lang/String;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->oAuthUrlAccessToken:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {p1, p2, v0, v1, v2}, Lde/telekom/epub/business/rxnet/RxManager;->loginWithAuthorizationCode(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$handleSelectedResellerId$8$FamilySharingSetupPresenter(JLjava/lang/Boolean;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 270
    iput-wide p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->selectedResellerId:J

    .line 271
    new-instance p3, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;

    new-instance v0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$6;

    invoke-direct {v0, p0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$6;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)V

    invoke-direct {p3, p1, p2, v0}, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;-><init>(JLde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration$GetResellerConfigurationListener;)V

    .line 310
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->helper:Lde/telekom/epub/business/service/ServiceHelper;

    const/4 p2, 0x0

    const/4 v0, 0x1

    invoke-virtual {p1, p3, p2, v0}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 311
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->helper:Lde/telekom/epub/business/service/ServiceHelper;

    invoke-virtual {p1}, Lde/telekom/epub/business/service/ServiceHelper;->execute()V

    return-void
.end method

.method public synthetic lambda$new$1$FamilySharingSetupPresenter(Ljava/lang/Boolean;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 69
    invoke-direct {p0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->checkFamilyStatus()V

    return-void
.end method

.method public synthetic lambda$null$17$FamilySharingSetupPresenter(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 370
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->familyAccessToken:Ljava/lang/String;

    iget-wide v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->selectedResellerId:J

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lde/telekom/epub/business/rxnet/family/FamilyApiClient;->createForNewMember(Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;->getMyself()Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$null$18$FamilySharingSetupPresenter(Lde/telekom/epub/business/models/familysharing/MemberData;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 374
    iget-object p1, p1, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->newMemberId:Ljava/lang/String;

    return-void
.end method

.method public synthetic lambda$null$19$FamilySharingSetupPresenter(Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 376
    invoke-static {p1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    .line 377
    invoke-virtual {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->handleBackendJoinError(Ljava/lang/Throwable;)V

    return-void
.end method

.method public synthetic lambda$null$22$FamilySharingSetupPresenter(Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 395
    invoke-virtual {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->handleBackendJoinError(Ljava/lang/Throwable;)V

    .line 396
    invoke-static {p1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    return-void
.end method

.method public synthetic lambda$null$5$FamilySharingSetupPresenter()V
    .locals 2

    .line 130
    iget v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->currentStep:I

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->setupSteps:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 131
    iget v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->currentStep:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->currentStep:I

    .line 132
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->setupSteps:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/familysharing/FamilySetupStep;

    invoke-direct {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->startStep(Lde/telekom/epub/familysharing/FamilySetupStep;)V

    :cond_0
    return-void
.end method

.method public synthetic lambda$putNicknameBackend$14$FamilySharingSetupPresenter(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 345
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->familyAccessToken:Ljava/lang/String;

    iget-wide v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->selectedResellerId:J

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lde/telekom/epub/business/rxnet/family/FamilyApiClient;->createForNewMember(Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/business/models/familysharing/NicknameData;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->newMemberNickname:Ljava/lang/String;

    invoke-direct {v0, v1}, Lde/telekom/epub/business/models/familysharing/NicknameData;-><init>(Ljava/lang/String;)V

    .line 346
    invoke-interface {p1, v0}, Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;->putMyself(Lde/telekom/epub/business/models/familysharing/NicknameData;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    return-object p1
.end method
