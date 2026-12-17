.class Lde/telekom/epub/familysharing/FamilySharingSetupActivity$5;
.super Ljava/lang/Object;
.source "FamilySharingSetupActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/views/SwipePagingLinearLayout$SwipeGestureDetectionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->baseSetup()V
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

    .line 121
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$5;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNavigateToLeftSwipeDetected()V
    .locals 1

    .line 130
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$5;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$000(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->handlePreviousStep()V

    return-void
.end method

.method public onNavigateToRightSwipeDetected()V
    .locals 1

    .line 125
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$5;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$000(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->handleNextStep()V

    return-void
.end method
