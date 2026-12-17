.class Lde/telekom/epub/familysharing/FamilySharingSetupActivity$13$1;
.super Ljava/lang/Object;
.source "FamilySharingSetupActivity.java"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingSetupActivity$13;->onStepStart()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/familysharing/FamilySharingSetupActivity$13;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity$13;)V
    .locals 0

    .line 437
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$13$1;->this$1:Lde/telekom/epub/familysharing/FamilySharingSetupActivity$13;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/16 p1, 0x42

    if-ne p2, p1, :cond_0

    .line 440
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    .line 441
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$13$1;->this$1:Lde/telekom/epub/familysharing/FamilySharingSetupActivity$13;

    iget-object p1, p1, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$13;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$000(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->handleNextStep()V

    return p2

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
