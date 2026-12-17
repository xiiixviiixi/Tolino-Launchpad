.class public final synthetic Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$5QC8diK_JZ8F114ByK9k7KOdu-g;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$5QC8diK_JZ8F114ByK9k7KOdu-g;->f$0:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    iput-object p2, p0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$5QC8diK_JZ8F114ByK9k7KOdu-g;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$5QC8diK_JZ8F114ByK9k7KOdu-g;->f$0:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    iget-object v1, p0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$5QC8diK_JZ8F114ByK9k7KOdu-g;->f$1:Ljava/lang/String;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->lambda$handleGotAuthorizationCode$9$FamilySharingSetupPresenter(Ljava/lang/String;Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;

    move-result-object p1

    return-object p1
.end method
