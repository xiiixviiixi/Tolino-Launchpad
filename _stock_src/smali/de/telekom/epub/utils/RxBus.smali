.class public Lde/telekom/epub/utils/RxBus;
.super Ljava/lang/Object;
.source "RxBus.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/utils/RxBus$LibraryChanged;,
        Lde/telekom/epub/utils/RxBus$UsbDisconnected;,
        Lde/telekom/epub/utils/RxBus$MtpConnected;,
        Lde/telekom/epub/utils/RxBus$BookImportProgressUpdate;,
        Lde/telekom/epub/utils/RxBus$BookImportFinished;,
        Lde/telekom/epub/utils/RxBus$EventRxAuthFinished;,
        Lde/telekom/epub/utils/RxBus$EventMetadataSynced;,
        Lde/telekom/epub/utils/RxBus$EventUpdaterClosed;,
        Lde/telekom/epub/utils/RxBus$EventSyncSkoti;
    }
.end annotation


# instance fields
.field private bus:Lio/reactivex/rxjava3/subjects/PublishSubject;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/rxjava3/subjects/PublishSubject<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    invoke-static {}, Lio/reactivex/rxjava3/subjects/PublishSubject;->create()Lio/reactivex/rxjava3/subjects/PublishSubject;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/utils/RxBus;->bus:Lio/reactivex/rxjava3/subjects/PublishSubject;

    return-void
.end method


# virtual methods
.method public send(Ljava/lang/Object;)V
    .locals 1

    .line 12
    iget-object v0, p0, Lde/telekom/epub/utils/RxBus;->bus:Lio/reactivex/rxjava3/subjects/PublishSubject;

    invoke-virtual {v0, p1}, Lio/reactivex/rxjava3/subjects/PublishSubject;->onNext(Ljava/lang/Object;)V

    return-void
.end method

.method public toObservable()Lio/reactivex/rxjava3/core/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 16
    iget-object v0, p0, Lde/telekom/epub/utils/RxBus;->bus:Lio/reactivex/rxjava3/subjects/PublishSubject;

    return-object v0
.end method
