.class public final synthetic Lde/telekom/epub/ui/activities/-$$Lambda$OpenReaderActivity$ACSMFulfillListener$EdU1t97mKcK8r717d7kgbpq5wXM;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

.field public final synthetic f$1:Ljava/lang/Throwable;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;Ljava/lang/Throwable;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/-$$Lambda$OpenReaderActivity$ACSMFulfillListener$EdU1t97mKcK8r717d7kgbpq5wXM;->f$0:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/-$$Lambda$OpenReaderActivity$ACSMFulfillListener$EdU1t97mKcK8r717d7kgbpq5wXM;->f$1:Ljava/lang/Throwable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/-$$Lambda$OpenReaderActivity$ACSMFulfillListener$EdU1t97mKcK8r717d7kgbpq5wXM;->f$0:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/-$$Lambda$OpenReaderActivity$ACSMFulfillListener$EdU1t97mKcK8r717d7kgbpq5wXM;->f$1:Ljava/lang/Throwable;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->lambda$onCallFailed$0$OpenReaderActivity$ACSMFulfillListener(Ljava/lang/Throwable;)V

    return-void
.end method
