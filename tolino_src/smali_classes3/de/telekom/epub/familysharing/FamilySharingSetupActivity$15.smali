.class Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15;
.super Ljava/lang/Object;
.source "FamilySharingSetupActivity.java"

# interfaces
.implements Lde/telekom/epub/familysharing/FamilySetupStep$Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->initStepShare()Lde/telekom/epub/familysharing/FamilySetupStep;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final sub1TextView:Landroid/widget/TextView;

.field final sub2TextView:Landroid/widget/TextView;

.field final sup1TextView:Landroid/widget/TextView;

.field final sup2TextView:Landroid/widget/TextView;

.field final synthetic this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

.field final synthetic val$stepInvited:Landroid/view/View;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;Landroid/view/View;)V
    .locals 0

    .line 509
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15;->val$stepInvited:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 510
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15;->val$stepInvited:Landroid/view/View;

    const p2, 0x7f0802e9

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15;->sup1TextView:Landroid/widget/TextView;

    .line 511
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15;->val$stepInvited:Landroid/view/View;

    const p2, 0x7f0802ea

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15;->sup2TextView:Landroid/widget/TextView;

    .line 512
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15;->val$stepInvited:Landroid/view/View;

    const p2, 0x7f0802e7

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15;->sub1TextView:Landroid/widget/TextView;

    .line 513
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15;->val$stepInvited:Landroid/view/View;

    const p2, 0x7f0802e8

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15;->sub2TextView:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public cleanUp()V
    .locals 0

    return-void
.end method

.method public onStepFinish()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public onStepStart()V
    .locals 6

    .line 517
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$200(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/ui/views/TelekomButton;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    const v2, 0x7f0e0242

    invoke-virtual {v1, v2}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setText(Ljava/lang/CharSequence;)V

    .line 518
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$200(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/ui/views/TelekomButton;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15$1;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 525
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$100(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lcom/shamanland/fonticon/FontIconView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/shamanland/fonticon/FontIconView;->setVisibility(I)V

    .line 526
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15;->sup1TextView:Landroid/widget/TextView;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {v1}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$000(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    move-result-object v4

    invoke-virtual {v4}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->getNewMemberNickname()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const v4, 0x7f0e0257

    invoke-virtual {v1, v4, v3}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 527
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15;->sup2TextView:Landroid/widget/TextView;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {v1}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$300(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/business/models/familysharing/MemberData;

    move-result-object v4

    iget-object v4, v4, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    aput-object v4, v3, v5

    const v4, 0x7f0e0258

    invoke-virtual {v1, v4, v3}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 528
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15;->sub1TextView:Landroid/widget/TextView;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {v1}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$300(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/business/models/familysharing/MemberData;

    move-result-object v4

    iget-object v4, v4, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    aput-object v4, v3, v5

    const v4, 0x7f0e0254

    invoke-virtual {v1, v4, v3}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 529
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15;->sub2TextView:Landroid/widget/TextView;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v1}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$000(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->getNewMemberNickname()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v5

    const v3, 0x7f0e0255

    invoke-virtual {v1, v3, v2}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
