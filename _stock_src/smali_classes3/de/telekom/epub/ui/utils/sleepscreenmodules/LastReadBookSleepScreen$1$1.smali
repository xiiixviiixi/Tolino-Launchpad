.class Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen$1$1;
.super Ljava/lang/Object;
.source "LastReadBookSleepScreen.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen$1;->onImageLoaded()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen$1;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen$1;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen$1$1;->this$1:Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 53
    iget-object v0, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen$1$1;->this$1:Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen$1;

    iget-object v0, v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen$1;->this$0:Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen;

    invoke-virtual {v0}, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen;->cleanUp()V

    .line 54
    iget-object v0, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen$1$1;->this$1:Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen$1;

    iget-object v0, v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen$1;->val$context:Landroid/content/Context;

    invoke-static {v0}, Lde/telekom/epub/ui/utils/SleepscreenUtil;->onSleepScreenChanged(Landroid/content/Context;)V

    return-void
.end method
