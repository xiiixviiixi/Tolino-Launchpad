.class public final synthetic Lde/telekom/epub/ui/utils/-$$Lambda$ScreenshotUtil$OCWbmzO4_VUH60_44FCjdX8UWtw;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Supplier;


# instance fields
.field public final synthetic f$0:Landroid/graphics/Bitmap;


# direct methods
.method public synthetic constructor <init>(Landroid/graphics/Bitmap;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/utils/-$$Lambda$ScreenshotUtil$OCWbmzO4_VUH60_44FCjdX8UWtw;->f$0:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/ui/utils/-$$Lambda$ScreenshotUtil$OCWbmzO4_VUH60_44FCjdX8UWtw;->f$0:Landroid/graphics/Bitmap;

    invoke-static {v0}, Lde/telekom/epub/ui/utils/ScreenshotUtil;->lambda$saveScreenshotGetPathObs$1(Landroid/graphics/Bitmap;)Lio/reactivex/rxjava3/core/ObservableSource;

    move-result-object v0

    return-object v0
.end method
