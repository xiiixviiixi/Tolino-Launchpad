.class public final synthetic Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSettingsActivity$Xf89qQFd8vf_T6adUWJCCsNbQoM;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/business/models/familysharing/MemberData;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/business/models/familysharing/MemberData;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSettingsActivity$Xf89qQFd8vf_T6adUWJCCsNbQoM;->f$0:Lde/telekom/epub/business/models/familysharing/MemberData;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSettingsActivity$Xf89qQFd8vf_T6adUWJCCsNbQoM;->f$0:Lde/telekom/epub/business/models/familysharing/MemberData;

    check-cast p1, Ljava/lang/Boolean;

    invoke-static {v0, p1}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->lambda$handleLeaveFamily$9(Lde/telekom/epub/business/models/familysharing/MemberData;Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/CompletableSource;

    move-result-object p1

    return-object p1
.end method
