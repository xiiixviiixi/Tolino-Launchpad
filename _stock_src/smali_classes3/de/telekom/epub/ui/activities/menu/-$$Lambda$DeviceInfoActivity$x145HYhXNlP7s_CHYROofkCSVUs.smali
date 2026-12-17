.class public final synthetic Lde/telekom/epub/ui/activities/menu/-$$Lambda$DeviceInfoActivity$x145HYhXNlP7s_CHYROofkCSVUs;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

.field public final synthetic f$1:Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/-$$Lambda$DeviceInfoActivity$x145HYhXNlP7s_CHYROofkCSVUs;->f$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/menu/-$$Lambda$DeviceInfoActivity$x145HYhXNlP7s_CHYROofkCSVUs;->f$1:Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/-$$Lambda$DeviceInfoActivity$x145HYhXNlP7s_CHYROofkCSVUs;->f$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/-$$Lambda$DeviceInfoActivity$x145HYhXNlP7s_CHYROofkCSVUs;->f$1:Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;

    check-cast p1, Ljava/lang/Throwable;

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->lambda$executeUpdateCheck$1$DeviceInfoActivity(Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;Ljava/lang/Throwable;)V

    return-void
.end method
