.class Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen$1;
.super Ljava/lang/Object;
.source "LastReadBookSleepScreen.java"

# interfaces
.implements Lde/telekom/epub/provider/interfaces/CoverImageProviderListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen;->getSleepScreen(Landroid/content/Context;Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;I)Landroid/graphics/Bitmap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen;Landroid/content/Context;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen$1;->this$0:Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen;

    iput-object p2, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onImageLoaded()V
    .locals 2

    .line 50
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen$1$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen$1$1;-><init>(Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen$1;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onImageLoadingFailed()V
    .locals 2

    .line 61
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen$1$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen$1$2;-><init>(Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen$1;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
