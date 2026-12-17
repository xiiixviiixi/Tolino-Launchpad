.class Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$3;
.super Ljava/lang/Object;
.source "FamilySharingSettingsActivity.java"

# interfaces
.implements Lio/reactivex/rxjava3/core/CompletableObserver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->removeFamilyMember(Lde/telekom/epub/business/models/familysharing/MemberData;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

.field final synthetic val$member:Lde/telekom/epub/business/models/familysharing/MemberData;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;Lde/telekom/epub/business/models/familysharing/MemberData;)V
    .locals 0

    .line 167
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$3;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$3;->val$member:Lde/telekom/epub/business/models/familysharing/MemberData;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete()V
    .locals 4

    .line 175
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$3;->val$member:Lde/telekom/epub/business/models/familysharing/MemberData;

    iget-object v0, v0, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharing;->deleteFamilyMemberLocal(Ljava/lang/String;)V

    .line 176
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$3;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v2, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$3;->val$member:Lde/telekom/epub/business/models/familysharing/MemberData;

    iget-object v2, v2, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const v2, 0x7f0e026c

    invoke-virtual {v0, v2, v1}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/utils/Utils;->showToast(Landroid/content/Context;Ljava/lang/CharSequence;)V

    .line 177
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$3;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->access$600(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;)V

    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .locals 1

    .line 182
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$3;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

    const v0, 0x7f0e026b

    invoke-static {p1, v0}, Lde/telekom/epub/utils/Utils;->showToast(Landroid/content/Context;I)V

    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
    .locals 1

    .line 170
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$3;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method
