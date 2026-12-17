.class public final synthetic Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$Byp8PNGgoB2UUwGu8ljMVxNUb1g;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$Byp8PNGgoB2UUwGu8ljMVxNUb1g;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$Byp8PNGgoB2UUwGu8ljMVxNUb1g;

    invoke-direct {v0}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$Byp8PNGgoB2UUwGu8ljMVxNUb1g;-><init>()V

    sput-object v0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$Byp8PNGgoB2UUwGu8ljMVxNUb1g;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingPresenter$Byp8PNGgoB2UUwGu8ljMVxNUb1g;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Lde/telekom/epub/business/models/familysharing/SharedItem;

    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharingPresenter;->lambda$handleContentSelected$9(Lde/telekom/epub/business/models/familysharing/SharedItem;)V

    return-void
.end method
