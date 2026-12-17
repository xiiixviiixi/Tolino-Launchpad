.class public final synthetic Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSettingsActivity$oXS9AEbuupuvcHgAKJf1ZzZzSkE;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSettingsActivity$oXS9AEbuupuvcHgAKJf1ZzZzSkE;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSettingsActivity$oXS9AEbuupuvcHgAKJf1ZzZzSkE;->f$0:Ljava/lang/String;

    check-cast p1, Lde/telekom/epub/business/models/familysharing/MemberData;

    invoke-static {v0, p1}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->lambda$updateNicknameRemotely$3(Ljava/lang/String;Lde/telekom/epub/business/models/familysharing/MemberData;)Lio/reactivex/rxjava3/core/ObservableSource;

    move-result-object p1

    return-object p1
.end method
