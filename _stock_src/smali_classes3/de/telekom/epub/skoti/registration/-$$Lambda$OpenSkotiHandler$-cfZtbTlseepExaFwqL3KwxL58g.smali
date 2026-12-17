.class public final synthetic Lde/telekom/epub/skoti/registration/-$$Lambda$OpenSkotiHandler$-cfZtbTlseepExaFwqL3KwxL58g;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;ZLjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/skoti/registration/-$$Lambda$OpenSkotiHandler$-cfZtbTlseepExaFwqL3KwxL58g;->f$0:Landroid/content/Context;

    iput-boolean p2, p0, Lde/telekom/epub/skoti/registration/-$$Lambda$OpenSkotiHandler$-cfZtbTlseepExaFwqL3KwxL58g;->f$1:Z

    iput-object p3, p0, Lde/telekom/epub/skoti/registration/-$$Lambda$OpenSkotiHandler$-cfZtbTlseepExaFwqL3KwxL58g;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 3

    iget-object v0, p0, Lde/telekom/epub/skoti/registration/-$$Lambda$OpenSkotiHandler$-cfZtbTlseepExaFwqL3KwxL58g;->f$0:Landroid/content/Context;

    iget-boolean v1, p0, Lde/telekom/epub/skoti/registration/-$$Lambda$OpenSkotiHandler$-cfZtbTlseepExaFwqL3KwxL58g;->f$1:Z

    iget-object v2, p0, Lde/telekom/epub/skoti/registration/-$$Lambda$OpenSkotiHandler$-cfZtbTlseepExaFwqL3KwxL58g;->f$2:Ljava/lang/String;

    check-cast p1, Lretrofit2/Response;

    invoke-static {v0, v1, v2, p1}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->lambda$registerDevicePerformAction$2(Landroid/content/Context;ZLjava/lang/String;Lretrofit2/Response;)V

    return-void
.end method
