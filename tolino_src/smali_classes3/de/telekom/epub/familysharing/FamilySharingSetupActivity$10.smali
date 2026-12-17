.class Lde/telekom/epub/familysharing/FamilySharingSetupActivity$10;
.super Ljava/lang/Object;
.source "FamilySharingSetupActivity.java"

# interfaces
.implements Lde/telekom/epub/familysharing/FamilySetupStep$Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->initStepInvited()Lde/telekom/epub/familysharing/FamilySetupStep;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

.field final synthetic val$stepInvited:Landroid/view/View;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;Landroid/view/View;)V
    .locals 0

    .line 270
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$10;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$10;->val$stepInvited:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cleanUp()V
    .locals 3

    .line 286
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$10;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$200(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/ui/views/TelekomButton;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$10;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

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
    .locals 5

    .line 273
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$10;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$200(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/ui/views/TelekomButton;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$10;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    const v2, 0x7f0e0245

    invoke-virtual {v1, v2}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setText(Ljava/lang/CharSequence;)V

    .line 274
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$10;->val$stepInvited:Landroid/view/View;

    const v1, 0x7f0802db

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 275
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$10;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v1}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$300(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/business/models/familysharing/MemberData;

    move-result-object v3

    iget-object v3, v3, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const v3, 0x7f0e0246

    invoke-virtual {v1, v3, v2}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 276
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
