.class Lde/telekom/epub/familysharing/FamilySharingSetupActivity$14;
.super Ljava/lang/Object;
.source "FamilySharingSetupActivity.java"

# interfaces
.implements Lde/telekom/epub/familysharing/FamilySetupStep$Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->initStepWelcome()Lde/telekom/epub/familysharing/FamilySetupStep;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

.field final synthetic val$sub1TextView:Landroid/widget/TextView;

.field final synthetic val$sub3TextView:Landroid/widget/TextView;

.field final synthetic val$welcomeTextView:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0

    .line 482
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$14;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$14;->val$welcomeTextView:Landroid/widget/TextView;

    iput-object p3, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$14;->val$sub1TextView:Landroid/widget/TextView;

    iput-object p4, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$14;->val$sub3TextView:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cleanUp()V
    .locals 3

    .line 499
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$14;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$100(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lcom/shamanland/fonticon/FontIconView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/shamanland/fonticon/FontIconView;->setVisibility(I)V

    .line 500
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$14;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$200(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/ui/views/TelekomButton;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$14;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    const v2, 0x7f0e008f

    invoke-virtual {v1, v2}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onStepFinish()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public onStepStart()V
    .locals 6

    .line 485
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$14;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$100(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lcom/shamanland/fonticon/FontIconView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/shamanland/fonticon/FontIconView;->setVisibility(I)V

    .line 486
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$14;->val$welcomeTextView:Landroid/widget/TextView;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$14;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {v1}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$000(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    move-result-object v4

    invoke-virtual {v4}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->getNewMemberNickname()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const v4, 0x7f0e025c

    invoke-virtual {v1, v4, v3}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 487
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$14;->val$sub1TextView:Landroid/widget/TextView;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$14;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {v1}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$300(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/business/models/familysharing/MemberData;

    move-result-object v4

    iget-object v4, v4, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    aput-object v4, v3, v5

    const v4, 0x7f0e025d

    invoke-virtual {v1, v4, v3}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 488
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$14;->val$sub3TextView:Landroid/widget/TextView;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$14;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v1}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$300(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/business/models/familysharing/MemberData;

    move-result-object v3

    iget-object v3, v3, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    aput-object v3, v2, v5

    const v3, 0x7f0e025e

    invoke-virtual {v1, v3, v2}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 489
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$14;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$200(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/ui/views/TelekomButton;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$14;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    const v2, 0x7f0e0089

    invoke-virtual {v1, v2}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
