.class Lde/telekom/epub/familysharing/FamilySharingSetupActivity$8;
.super Ljava/lang/Object;
.source "FamilySharingSetupActivity.java"

# interfaces
.implements Lde/telekom/epub/familysharing/FamilySetupStep$Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->initStepNickname()Lde/telekom/epub/familysharing/FamilySetupStep;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

.field final synthetic val$imm:Landroid/view/inputmethod/InputMethodManager;

.field final synthetic val$stepNicknameEditText:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;Landroid/widget/EditText;Landroid/view/inputmethod/InputMethodManager;)V
    .locals 0

    .line 171
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$8;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$8;->val$stepNicknameEditText:Landroid/widget/EditText;

    iput-object p3, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$8;->val$imm:Landroid/view/inputmethod/InputMethodManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$onStepFinish$0(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 p0, 0x1

    .line 202
    invoke-static {p0, p0}, Lde/telekom/epub/business/rxnet/RxManager;->invokeAuth(ZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$onStepFinish$1(Ljava/lang/String;Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 203
    invoke-static {}, Lde/telekom/epub/business/rxnet/family/FamilyApiClient;->create()Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/business/models/familysharing/NicknameData;

    invoke-direct {v0, p0}, Lde/telekom/epub/business/models/familysharing/NicknameData;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, v0}, Lde/telekom/epub/business/rxnet/family/FamilyApiInterface;->putMyself(Lde/telekom/epub/business/models/familysharing/NicknameData;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public cleanUp()V
    .locals 3

    .line 218
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$8;->val$imm:Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_0

    .line 219
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$8;->val$stepNicknameEditText:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_0
    return-void
.end method

.method public synthetic lambda$onStepFinish$2$FamilySharingSetupActivity$8(Lde/telekom/epub/business/models/familysharing/MemberData;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 207
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$8;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$300(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/business/models/familysharing/MemberData;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharing;->setOwner(Lde/telekom/epub/business/models/familysharing/MemberData;)V

    .line 208
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$8;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$000(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->handleNextStepLastStepAsync(Ljava/lang/Throwable;)V

    return-void
.end method

.method public synthetic lambda$onStepFinish$3$FamilySharingSetupActivity$8(Ljava/lang/Throwable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 210
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$8;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$000(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->handleNextStepLastStepAsync(Ljava/lang/Throwable;)V

    return-void
.end method

.method public onStepFinish()Z
    .locals 3

    .line 196
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$8;->val$stepNicknameEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\n"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 197
    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharing;->isNicknameValid(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 198
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$8;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$000(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->handleNewMemberNicknameInvalid()V

    goto :goto_0

    .line 200
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$8;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v1}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$300(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/business/models/familysharing/MemberData;

    move-result-object v1

    iput-object v0, v1, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    .line 201
    invoke-static {}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnectionSilent()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupActivity$8$pvZL-_fvjguf-XeODgAVqX5lXWU;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupActivity$8$pvZL-_fvjguf-XeODgAVqX5lXWU;

    .line 202
    invoke-virtual {v1, v2}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupActivity$8$zggMguOyJvcYVH23QPNxxZOZvC4;

    invoke-direct {v2, v0}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupActivity$8$zggMguOyJvcYVH23QPNxxZOZvC4;-><init>(Ljava/lang/String;)V

    .line 203
    invoke-virtual {v1, v2}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 204
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupActivity$8$D3YrJdr97GLH9cILCQZ4jc1GwXM;

    invoke-direct {v1, p0}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupActivity$8$D3YrJdr97GLH9cILCQZ4jc1GwXM;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity$8;)V

    new-instance v2, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupActivity$8$kCNnY4VYKPo7xGCZBvM_QM_mlWc;

    invoke-direct {v2, p0}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupActivity$8$kCNnY4VYKPo7xGCZBvM_QM_mlWc;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity$8;)V

    .line 205
    invoke-virtual {v0, v1, v2}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v0

    .line 211
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$8;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v1}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$000(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    move-result-object v1

    invoke-virtual {v1, v0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public onStepStart()V
    .locals 3

    .line 174
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->getOwner()Lde/telekom/epub/business/models/familysharing/MemberData;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 175
    iget-object v1, v0, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object v1, v0, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 176
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$8;->val$stepNicknameEditText:Landroid/widget/EditText;

    iget-object v0, v0, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 178
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$8;->val$stepNicknameEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 179
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$8;->val$stepNicknameEditText:Landroid/widget/EditText;

    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$8$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$8$1;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity$8;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 189
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$8;->val$imm:Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_1

    .line 190
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$8;->val$stepNicknameEditText:Landroid/widget/EditText;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    :cond_1
    return-void
.end method
