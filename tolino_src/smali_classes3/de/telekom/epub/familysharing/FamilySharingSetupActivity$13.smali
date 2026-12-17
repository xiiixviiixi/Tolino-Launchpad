.class Lde/telekom/epub/familysharing/FamilySharingSetupActivity$13;
.super Ljava/lang/Object;
.source "FamilySharingSetupActivity.java"

# interfaces
.implements Lde/telekom/epub/familysharing/FamilySetupStep$Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->initStepNickname2()Lde/telekom/epub/familysharing/FamilySetupStep;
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

    .line 433
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$13;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$13;->val$stepNicknameEditText:Landroid/widget/EditText;

    iput-object p3, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$13;->val$imm:Landroid/view/inputmethod/InputMethodManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cleanUp()V
    .locals 3

    .line 466
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$13;->val$imm:Landroid/view/inputmethod/InputMethodManager;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 467
    iget-object v2, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$13;->val$stepNicknameEditText:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 469
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$13;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$100(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lcom/shamanland/fonticon/FontIconView;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/shamanland/fonticon/FontIconView;->setVisibility(I)V

    return-void
.end method

.method public onStepFinish()Z
    .locals 3

    .line 455
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$13;->val$stepNicknameEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\n"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 456
    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharing;->isNicknameValid(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 457
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$13;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$000(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->handleNewMemberNicknameInvalid()V

    goto :goto_0

    .line 459
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$13;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v1}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$000(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    move-result-object v1

    invoke-virtual {v1, v0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->handleNewMemberNicknameEntered(Ljava/lang/String;)V

    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public onStepStart()V
    .locals 3

    .line 436
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$13;->val$stepNicknameEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 437
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$13;->val$stepNicknameEditText:Landroid/widget/EditText;

    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$13$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$13$1;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity$13;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 447
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$13;->val$imm:Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_0

    .line 448
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$13;->val$stepNicknameEditText:Landroid/widget/EditText;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    .line 450
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$13;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$100(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lcom/shamanland/fonticon/FontIconView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/shamanland/fonticon/FontIconView;->setVisibility(I)V

    return-void
.end method
