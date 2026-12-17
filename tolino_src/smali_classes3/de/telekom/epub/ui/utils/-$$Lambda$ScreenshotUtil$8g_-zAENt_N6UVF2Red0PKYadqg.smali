.class public final synthetic Lde/telekom/epub/ui/utils/-$$Lambda$ScreenshotUtil$8g_-zAENt_N6UVF2Red0PKYadqg;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Z


# direct methods
.method public synthetic constructor <init>(Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lde/telekom/epub/ui/utils/-$$Lambda$ScreenshotUtil$8g_-zAENt_N6UVF2Red0PKYadqg;->f$0:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-boolean v0, p0, Lde/telekom/epub/ui/utils/-$$Lambda$ScreenshotUtil$8g_-zAENt_N6UVF2Red0PKYadqg;->f$0:Z

    invoke-static {v0}, Lde/telekom/epub/ui/utils/ScreenshotUtil;->lambda$handleFramebufferScreenshot$0(Z)V

    return-void
.end method
