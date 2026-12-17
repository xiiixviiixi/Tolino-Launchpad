.class Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$2;
.super Ljava/lang/Object;
.source "FamilySharingSetupPresenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->handleNextStepLastStepAsync(Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

.field final synthetic val$error:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;Ljava/lang/Throwable;)V
    .locals 0

    .line 158
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$2;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$2;->val$error:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 161
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$2;->val$error:Ljava/lang/Throwable;

    if-nez v0, :cond_0

    .line 162
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$2;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->access$100(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$2;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    invoke-static {v1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->access$000(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/familysharing/FamilySetupStep;

    invoke-virtual {v0}, Lde/telekom/epub/familysharing/FamilySetupStep;->cleanUp()V

    .line 163
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$2;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->access$200(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)V

    goto :goto_0

    .line 165
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$2;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    invoke-virtual {v1, v0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->handleBackendJoinError(Ljava/lang/Throwable;)V

    .line 166
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->access$300()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Last step was not successful: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$2;->val$error:Ljava/lang/Throwable;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
