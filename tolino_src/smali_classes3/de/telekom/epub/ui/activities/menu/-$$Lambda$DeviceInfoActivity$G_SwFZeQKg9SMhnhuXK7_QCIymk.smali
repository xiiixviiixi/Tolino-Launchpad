.class public final synthetic Lde/telekom/epub/ui/activities/menu/-$$Lambda$DeviceInfoActivity$G_SwFZeQKg9SMhnhuXK7_QCIymk;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/ui/activities/menu/-$$Lambda$DeviceInfoActivity$G_SwFZeQKg9SMhnhuXK7_QCIymk;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/ui/activities/menu/-$$Lambda$DeviceInfoActivity$G_SwFZeQKg9SMhnhuXK7_QCIymk;

    invoke-direct {v0}, Lde/telekom/epub/ui/activities/menu/-$$Lambda$DeviceInfoActivity$G_SwFZeQKg9SMhnhuXK7_QCIymk;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/activities/menu/-$$Lambda$DeviceInfoActivity$G_SwFZeQKg9SMhnhuXK7_QCIymk;->INSTANCE:Lde/telekom/epub/ui/activities/menu/-$$Lambda$DeviceInfoActivity$G_SwFZeQKg9SMhnhuXK7_QCIymk;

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

    check-cast p1, Lde/telekom/epub/business/TransferProgress;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->lambda$executeUpdateCheck$0(Lde/telekom/epub/business/TransferProgress;)V

    return-void
.end method
