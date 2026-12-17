.class public final synthetic Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$HBc7-sGsKOyYLUhNSk1ROwUM5N8;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/familysharing/FamilySharingPresenter;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/familysharing/FamilySharingPresenter;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$HBc7-sGsKOyYLUhNSk1ROwUM5N8;->f$0:Lde/telekom/epub/familysharing/FamilySharingPresenter;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$HBc7-sGsKOyYLUhNSk1ROwUM5N8;->f$0:Lde/telekom/epub/familysharing/FamilySharingPresenter;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {v0, p1}, Lde/telekom/epub/familysharing/FamilySharingPresenter;->lambda$handleContentSelected$8$FamilySharingPresenter(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;

    move-result-object p1

    return-object p1
.end method
