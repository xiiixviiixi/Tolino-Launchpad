.class public final synthetic Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$hfHDucrka6xf8lU6hQ0fyEkQ9DI;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:Landroid/app/Activity;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(ZLandroid/app/Activity;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$hfHDucrka6xf8lU6hQ0fyEkQ9DI;->f$0:Z

    iput-object p2, p0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$hfHDucrka6xf8lU6hQ0fyEkQ9DI;->f$1:Landroid/app/Activity;

    iput-boolean p3, p0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$hfHDucrka6xf8lU6hQ0fyEkQ9DI;->f$2:Z

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iget-boolean v0, p0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$hfHDucrka6xf8lU6hQ0fyEkQ9DI;->f$0:Z

    iget-object v1, p0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$hfHDucrka6xf8lU6hQ0fyEkQ9DI;->f$1:Landroid/app/Activity;

    iget-boolean v2, p0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$hfHDucrka6xf8lU6hQ0fyEkQ9DI;->f$2:Z

    check-cast p1, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    invoke-static {v0, v1, v2, p1}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->lambda$hasConnectionState$2(ZLandroid/app/Activity;ZLde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;)Lio/reactivex/rxjava3/core/ObservableSource;

    move-result-object p1

    return-object p1
.end method
