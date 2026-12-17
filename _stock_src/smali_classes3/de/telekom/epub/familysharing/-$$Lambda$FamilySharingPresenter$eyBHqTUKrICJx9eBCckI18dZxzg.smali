.class public final synthetic Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$eyBHqTUKrICJx9eBCckI18dZxzg;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Action;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/familysharing/FamilySharingPresenter;

.field public final synthetic f$1:Lde/telekom/epub/business/models/familysharing/MemberData;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/familysharing/FamilySharingPresenter;Lde/telekom/epub/business/models/familysharing/MemberData;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$eyBHqTUKrICJx9eBCckI18dZxzg;->f$0:Lde/telekom/epub/familysharing/FamilySharingPresenter;

    iput-object p2, p0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$eyBHqTUKrICJx9eBCckI18dZxzg;->f$1:Lde/telekom/epub/business/models/familysharing/MemberData;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$eyBHqTUKrICJx9eBCckI18dZxzg;->f$0:Lde/telekom/epub/familysharing/FamilySharingPresenter;

    iget-object v1, p0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$eyBHqTUKrICJx9eBCckI18dZxzg;->f$1:Lde/telekom/epub/business/models/familysharing/MemberData;

    invoke-virtual {v0, v1}, Lde/telekom/epub/familysharing/FamilySharingPresenter;->lambda$handleFamilyMemberSelected$6$FamilySharingPresenter(Lde/telekom/epub/business/models/familysharing/MemberData;)V

    return-void
.end method
