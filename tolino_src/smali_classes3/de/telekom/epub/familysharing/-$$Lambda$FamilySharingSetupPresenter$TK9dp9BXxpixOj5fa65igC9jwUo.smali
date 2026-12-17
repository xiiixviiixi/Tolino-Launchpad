.class public final synthetic Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$TK9dp9BXxpixOj5fa65igC9jwUo;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$TK9dp9BXxpixOj5fa65igC9jwUo;->f$0:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSetupPresenter$TK9dp9BXxpixOj5fa65igC9jwUo;->f$0:Ljava/util/List;

    check-cast p1, Lde/telekom/epub/business/models/familysharing/MemberData;

    invoke-static {v0, p1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->lambda$null$21(Ljava/util/List;Lde/telekom/epub/business/models/familysharing/MemberData;)V

    return-void
.end method
