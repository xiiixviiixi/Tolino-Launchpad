.class Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$1;
.super Ljava/lang/Object;
.source "FamilySharingSetupPresenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->handleSkipStep()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)V
    .locals 0

    .line 146
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$1;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 149
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$1;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->access$100(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$1;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    invoke-static {v1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->access$000(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/familysharing/FamilySetupStep;

    invoke-virtual {v0}, Lde/telekom/epub/familysharing/FamilySetupStep;->cleanUp()V

    .line 150
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$1;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->access$008(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)I

    return-void
.end method
