.class public final synthetic Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$pxmcTTmF01l2ZjhoMrduMbs8bwQ;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;ZZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$pxmcTTmF01l2ZjhoMrduMbs8bwQ;->f$0:Landroid/app/Activity;

    iput-boolean p2, p0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$pxmcTTmF01l2ZjhoMrduMbs8bwQ;->f$1:Z

    iput-boolean p3, p0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$pxmcTTmF01l2ZjhoMrduMbs8bwQ;->f$2:Z

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 3

    iget-object v0, p0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$pxmcTTmF01l2ZjhoMrduMbs8bwQ;->f$0:Landroid/app/Activity;

    iget-boolean v1, p0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$pxmcTTmF01l2ZjhoMrduMbs8bwQ;->f$1:Z

    iget-boolean v2, p0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$pxmcTTmF01l2ZjhoMrduMbs8bwQ;->f$2:Z

    check-cast p1, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    invoke-static {v0, v1, v2, p1}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->lambda$hasConnectionState$3(Landroid/app/Activity;ZZLde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;)V

    return-void
.end method
