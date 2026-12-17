.class public final synthetic Lde/telekom/epub/skoti/library/-$$Lambda$SkotiBookContainer$gJd2JSjN0bF3Py7oSxP8VIl4Uic;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/skoti/library/SkotiBookContainer;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/skoti/library/SkotiBookContainer;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiBookContainer$gJd2JSjN0bF3Py7oSxP8VIl4Uic;->f$0:Lde/telekom/epub/skoti/library/SkotiBookContainer;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiBookContainer$gJd2JSjN0bF3Py7oSxP8VIl4Uic;->f$0:Lde/telekom/epub/skoti/library/SkotiBookContainer;

    check-cast p1, Ljava/util/List;

    invoke-virtual {v0, p1}, Lde/telekom/epub/skoti/library/SkotiBookContainer;->lambda$updateThreadAction$1$SkotiBookContainer(Ljava/util/List;)V

    return-void
.end method
