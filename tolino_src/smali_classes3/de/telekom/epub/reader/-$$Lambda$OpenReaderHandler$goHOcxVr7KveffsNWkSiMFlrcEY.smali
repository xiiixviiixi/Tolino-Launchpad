.class public final synthetic Lde/telekom/epub/reader/-$$Lambda$OpenReaderHandler$goHOcxVr7KveffsNWkSiMFlrcEY;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/reader/-$$Lambda$OpenReaderHandler$goHOcxVr7KveffsNWkSiMFlrcEY;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lde/telekom/epub/reader/-$$Lambda$OpenReaderHandler$goHOcxVr7KveffsNWkSiMFlrcEY;->f$1:Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/reader/-$$Lambda$OpenReaderHandler$goHOcxVr7KveffsNWkSiMFlrcEY;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lde/telekom/epub/reader/-$$Lambda$OpenReaderHandler$goHOcxVr7KveffsNWkSiMFlrcEY;->f$1:Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {v0, v1, p1}, Lde/telekom/epub/reader/OpenReaderHandler;->lambda$downloadDeliverable$2(Landroid/content/Context;Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;Ljava/lang/Throwable;)V

    return-void
.end method
