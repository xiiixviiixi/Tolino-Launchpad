.class Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9;
.super Ljava/lang/Object;
.source "FamilySharingSetupActivity.java"

# interfaces
.implements Lde/telekom/epub/familysharing/FamilySetupStep$Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->initStepPass()Lde/telekom/epub/familysharing/FamilySetupStep;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

.field final synthetic val$minimalSetupDone:Z

.field final synthetic val$stepPass:Landroid/view/View;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;Landroid/view/View;Z)V
    .locals 0

    .line 231
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9;->val$stepPass:Landroid/view/View;

    iput-boolean p3, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9;->val$minimalSetupDone:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cleanUp()V
    .locals 2

    .line 254
    iget-boolean v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9;->val$minimalSetupDone:Z

    if-eqz v0, :cond_0

    .line 255
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$100(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lcom/shamanland/fonticon/FontIconView;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9$2;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9;)V

    invoke-virtual {v0, v1}, Lcom/shamanland/fonticon/FontIconView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method public onStepFinish()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public onStepStart()V
    .locals 5

    .line 234
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->getOwner()Lde/telekom/epub/business/models/familysharing/MemberData;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$302(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;Lde/telekom/epub/business/models/familysharing/MemberData;)Lde/telekom/epub/business/models/familysharing/MemberData;

    .line 235
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9;->val$stepPass:Landroid/view/View;

    const v1, 0x7f0802e1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 236
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v1}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$300(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/business/models/familysharing/MemberData;

    move-result-object v3

    iget-object v3, v3, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const v3, 0x7f0e024d

    invoke-virtual {v1, v3, v2}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 237
    iget-boolean v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9;->val$minimalSetupDone:Z

    if-eqz v0, :cond_0

    .line 238
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$100(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lcom/shamanland/fonticon/FontIconView;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9$1;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9;)V

    invoke-virtual {v0, v1}, Lcom/shamanland/fonticon/FontIconView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method
