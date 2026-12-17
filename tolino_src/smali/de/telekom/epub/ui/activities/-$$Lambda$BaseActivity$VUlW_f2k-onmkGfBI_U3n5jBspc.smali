.class public final synthetic Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$VUlW_f2k-onmkGfBI_U3n5jBspc;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$VUlW_f2k-onmkGfBI_U3n5jBspc;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$VUlW_f2k-onmkGfBI_U3n5jBspc;

    invoke-direct {v0}, Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$VUlW_f2k-onmkGfBI_U3n5jBspc;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$VUlW_f2k-onmkGfBI_U3n5jBspc;->INSTANCE:Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$VUlW_f2k-onmkGfBI_U3n5jBspc;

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

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BaseActivity;->lambda$startDeliverableUpload$1(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;

    move-result-object p1

    return-object p1
.end method
