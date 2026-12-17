.class public final synthetic Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupActivity$8$D3YrJdr97GLH9cILCQZ4jc1GwXM;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity$8;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity$8;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupActivity$8$D3YrJdr97GLH9cILCQZ4jc1GwXM;->f$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity$8;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupActivity$8$D3YrJdr97GLH9cILCQZ4jc1GwXM;->f$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity$8;

    check-cast p1, Lde/telekom/epub/business/models/familysharing/MemberData;

    invoke-virtual {v0, p1}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$8;->lambda$onStepFinish$2$FamilySharingSetupActivity$8(Lde/telekom/epub/business/models/familysharing/MemberData;)V

    return-void
.end method
