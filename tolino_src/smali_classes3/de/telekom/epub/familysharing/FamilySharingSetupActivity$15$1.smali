.class Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15$1;
.super Ljava/lang/Object;
.source "FamilySharingSetupActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15;->onStepStart()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15;)V
    .locals 0

    .line 518
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15$1;->this$1:Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 521
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15$1;->this$1:Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15;

    iget-object p1, p1, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-virtual {p1}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->finish()V

    .line 522
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15$1;->this$1:Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15;

    iget-object p1, p1, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$15;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$000(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->handleSharingButtonClicked()V

    return-void
.end method
