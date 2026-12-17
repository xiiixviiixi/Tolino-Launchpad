.class public final synthetic Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$zp9c-DUEYn0SBsHydz6SkSzYKaE;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/familysharing/FamilySharingPresenter;

.field public final synthetic f$1:Lde/telekom/epub/business/models/familysharing/MemberData;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/familysharing/FamilySharingPresenter;Lde/telekom/epub/business/models/familysharing/MemberData;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$zp9c-DUEYn0SBsHydz6SkSzYKaE;->f$0:Lde/telekom/epub/familysharing/FamilySharingPresenter;

    iput-object p2, p0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$zp9c-DUEYn0SBsHydz6SkSzYKaE;->f$1:Lde/telekom/epub/business/models/familysharing/MemberData;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$zp9c-DUEYn0SBsHydz6SkSzYKaE;->f$0:Lde/telekom/epub/familysharing/FamilySharingPresenter;

    iget-object v1, p0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$zp9c-DUEYn0SBsHydz6SkSzYKaE;->f$1:Lde/telekom/epub/business/models/familysharing/MemberData;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/familysharing/FamilySharingPresenter;->lambda$handleFamilyMemberSelected$3$FamilySharingPresenter(Lde/telekom/epub/business/models/familysharing/MemberData;Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;

    move-result-object p1

    return-object p1
.end method
