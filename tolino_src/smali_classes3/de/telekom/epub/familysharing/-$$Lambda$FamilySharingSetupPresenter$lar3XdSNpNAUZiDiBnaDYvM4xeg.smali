.class public final synthetic Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$lar3XdSNpNAUZiDiBnaDYvM4xeg;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$lar3XdSNpNAUZiDiBnaDYvM4xeg;->f$0:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$lar3XdSNpNAUZiDiBnaDYvM4xeg;->f$0:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    check-cast p1, Lde/telekom/epub/business/rxnet/auth/AccessTokenResult;

    invoke-virtual {v0, p1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->lambda$handleGotAuthorizationCode$11$FamilySharingSetupPresenter(Lde/telekom/epub/business/rxnet/auth/AccessTokenResult;)Lio/reactivex/rxjava3/core/ObservableSource;

    move-result-object p1

    return-object p1
.end method
