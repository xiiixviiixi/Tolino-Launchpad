.class Lde/telekom/epub/familysharing/FamilySharingSetupActivity$12;
.super Ljava/lang/Object;
.source "FamilySharingSetupActivity.java"

# interfaces
.implements Lde/telekom/epub/familysharing/FamilySetupStep$Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->initStepPleaseWait()Lde/telekom/epub/familysharing/FamilySetupStep;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)V
    .locals 0

    .line 404
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$12;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cleanUp()V
    .locals 2

    .line 419
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$12;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$200(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/ui/views/TelekomButton;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setVisibility(I)V

    .line 420
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$12;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$400(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 421
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$12;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$100(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lcom/shamanland/fonticon/FontIconView;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/shamanland/fonticon/FontIconView;->setVisibility(I)V

    return-void
.end method

.method public onStepFinish()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public onStepStart()V
    .locals 2

    .line 407
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$12;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$400(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 408
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$12;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$200(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/ui/views/TelekomButton;

    move-result-object v0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setVisibility(I)V

    .line 409
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$12;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$100(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lcom/shamanland/fonticon/FontIconView;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/shamanland/fonticon/FontIconView;->setVisibility(I)V

    return-void
.end method
