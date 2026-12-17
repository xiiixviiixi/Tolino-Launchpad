.class public final synthetic Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSettingsActivity$ssutkR5EBbSFgj-_XNYm_CKoiBM;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSettingsActivity$ssutkR5EBbSFgj-_XNYm_CKoiBM;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSettingsActivity$ssutkR5EBbSFgj-_XNYm_CKoiBM;

    invoke-direct {v0}, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSettingsActivity$ssutkR5EBbSFgj-_XNYm_CKoiBM;-><init>()V

    sput-object v0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSettingsActivity$ssutkR5EBbSFgj-_XNYm_CKoiBM;->INSTANCE:Lde/telekom/epub/familysharing/-$$Lambda$FamilySharingSettingsActivity$ssutkR5EBbSFgj-_XNYm_CKoiBM;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/Boolean;

    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->lambda$removeFamilyMember$6(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;

    move-result-object p1

    return-object p1
.end method
