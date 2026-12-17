.class Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$10;
.super Ljava/lang/Object;
.source "FamilySharingSettingsActivity.java"

# interfaces
.implements Lio/reactivex/rxjava3/core/CompletableObserver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->handleLeaveFamily()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

.field final synthetic val$myself:Lde/telekom/epub/business/models/familysharing/MemberData;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;Lde/telekom/epub/business/models/familysharing/MemberData;)V
    .locals 0

    .line 276
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$10;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$10;->val$myself:Lde/telekom/epub/business/models/familysharing/MemberData;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete()V
    .locals 2

    const/4 v0, 0x0

    .line 284
    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharing;->setHasFamily(Z)V

    .line 285
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$10;->val$myself:Lde/telekom/epub/business/models/familysharing/MemberData;

    iget-object v0, v0, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharing;->deleteFamilyMemberLocal(Ljava/lang/String;)V

    .line 286
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$10;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

    invoke-virtual {v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->finish()V

    .line 287
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$10;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

    const v1, 0x7f0e0263

    invoke-static {v0, v1}, Lde/telekom/epub/utils/Utils;->showToast(Landroid/content/Context;I)V

    .line 288
    new-instance v0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$10$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$10$1;-><init>(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$10;)V

    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->synchronizeAllMetaData(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;

    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .locals 1

    .line 303
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$10;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

    const v0, 0x7f0e026b

    invoke-static {p1, v0}, Lde/telekom/epub/utils/Utils;->showToast(Landroid/content/Context;I)V

    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
    .locals 1

    .line 279
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$10;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method
