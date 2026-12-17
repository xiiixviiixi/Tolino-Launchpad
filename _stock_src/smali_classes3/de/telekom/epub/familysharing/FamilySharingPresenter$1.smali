.class Lde/telekom/epub/familysharing/FamilySharingPresenter$1;
.super Ljava/lang/Object;
.source "FamilySharingPresenter.java"

# interfaces
.implements Lio/reactivex/rxjava3/core/CompletableObserver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingPresenter;->handleFamilyMemberSelected(Lde/telekom/epub/business/models/familysharing/MemberData;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/familysharing/FamilySharingPresenter;

.field final synthetic val$familyMember:Lde/telekom/epub/business/models/familysharing/MemberData;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingPresenter;Lde/telekom/epub/business/models/familysharing/MemberData;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter$1;->this$0:Lde/telekom/epub/familysharing/FamilySharingPresenter;

    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter$1;->val$familyMember:Lde/telekom/epub/business/models/familysharing/MemberData;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete()V
    .locals 4

    .line 99
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter$1;->this$0:Lde/telekom/epub/familysharing/FamilySharingPresenter;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingPresenter;->access$100(Lde/telekom/epub/familysharing/FamilySharingPresenter;)Lde/telekom/epub/familysharing/IFamilySharingActivity;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter$1;->val$familyMember:Lde/telekom/epub/business/models/familysharing/MemberData;

    invoke-interface {v0, v1}, Lde/telekom/epub/familysharing/IFamilySharingActivity;->showUnSharedDialog(Lde/telekom/epub/business/models/familysharing/MemberData;)V

    .line 100
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter$1;->this$0:Lde/telekom/epub/familysharing/FamilySharingPresenter;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingPresenter;->access$200(Lde/telekom/epub/familysharing/FamilySharingPresenter;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter$1;->val$familyMember:Lde/telekom/epub/business/models/familysharing/MemberData;

    iget-object v3, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter$1;->this$0:Lde/telekom/epub/familysharing/FamilySharingPresenter;

    invoke-static {v3}, Lde/telekom/epub/familysharing/FamilySharingPresenter;->access$300(Lde/telekom/epub/familysharing/FamilySharingPresenter;)Z

    move-result v3

    invoke-static {v0, v1, v2, v3}, Lde/telekom/epub/familysharing/FamilySharingPresenter;->access$400(Lde/telekom/epub/familysharing/FamilySharingPresenter;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/models/familysharing/MemberData;Z)V

    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .locals 1

    .line 105
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter$1;->this$0:Lde/telekom/epub/familysharing/FamilySharingPresenter;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingPresenter;->access$100(Lde/telekom/epub/familysharing/FamilySharingPresenter;)Lde/telekom/epub/familysharing/IFamilySharingActivity;

    move-result-object v0

    invoke-interface {v0, p1}, Lde/telekom/epub/familysharing/IFamilySharingActivity;->showErrorNotUnSharedDialog(Ljava/lang/Throwable;)V

    .line 106
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter$1;->this$0:Lde/telekom/epub/familysharing/FamilySharingPresenter;

    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharingPresenter;->access$100(Lde/telekom/epub/familysharing/FamilySharingPresenter;)Lde/telekom/epub/familysharing/IFamilySharingActivity;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/familysharing/IFamilySharingActivity;->enableFamilyMembersListView()V

    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
    .locals 1

    .line 94
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter$1;->this$0:Lde/telekom/epub/familysharing/FamilySharingPresenter;

    invoke-static {v0, p1}, Lde/telekom/epub/familysharing/FamilySharingPresenter;->access$000(Lde/telekom/epub/familysharing/FamilySharingPresenter;Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method
