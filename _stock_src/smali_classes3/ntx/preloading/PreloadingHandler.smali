.class public Lntx/preloading/PreloadingHandler;
.super Ljava/lang/Object;
.source "PreloadingHandler.java"

# interfaces
.implements Lntx/preloading/PreloaderIfc;


# instance fields
.field private isDirty:Z

.field private isInitialized:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "preload"

    .line 18
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 14
    iput-boolean v0, p0, Lntx/preloading/PreloadingHandler;->isInitialized:Z

    const/4 v0, 0x1

    .line 15
    iput-boolean v0, p0, Lntx/preloading/PreloadingHandler;->isDirty:Z

    return-void
.end method

.method private static native DrawBitmapToFB(Landroid/graphics/Bitmap;IZ)V
.end method

.method private static native InitPreloading(IIII)V
.end method

.method private static native IsPreloading()Z
.end method

.method private static native PostPreloadedBitmap(IZ)V
.end method

.method private static native SetPreloadBitmap(Landroid/graphics/Bitmap;)V
.end method

.method private static native SetPreloading(Z)V
.end method

.method private static native UninitalPreloading()Z
.end method

.method private checkInitialized()V
    .locals 3

    .line 73
    iget-boolean v0, p0, Lntx/preloading/PreloadingHandler;->isInitialized:Z

    if-nez v0, :cond_0

    .line 74
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v0

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, v0, v2, v1}, Lntx/preloading/PreloadingHandler;->InitPreloading(IIII)V

    const/4 v0, 0x1

    .line 75
    iput-boolean v0, p0, Lntx/preloading/PreloadingHandler;->isInitialized:Z

    :cond_0
    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 1

    .line 67
    invoke-direct {p0}, Lntx/preloading/PreloadingHandler;->checkInitialized()V

    .line 68
    invoke-static {}, Lntx/preloading/PreloadingHandler;->UninitalPreloading()Z

    const/4 v0, 0x1

    .line 69
    iput-boolean v0, p0, Lntx/preloading/PreloadingHandler;->isDirty:Z

    return-void
.end method

.method public drawBitmapToFB(Landroid/graphics/Bitmap;IZ)V
    .locals 0

    .line 53
    invoke-direct {p0}, Lntx/preloading/PreloadingHandler;->checkInitialized()V

    .line 54
    invoke-static {p1, p2, p3}, Lntx/preloading/PreloadingHandler;->DrawBitmapToFB(Landroid/graphics/Bitmap;IZ)V

    const/4 p1, 0x0

    .line 55
    iput-boolean p1, p0, Lntx/preloading/PreloadingHandler;->isDirty:Z

    return-void
.end method

.method public isPreloading()Z
    .locals 1

    .line 42
    invoke-direct {p0}, Lntx/preloading/PreloadingHandler;->checkInitialized()V

    .line 43
    invoke-static {}, Lntx/preloading/PreloadingHandler;->IsPreloading()Z

    move-result v0

    return v0
.end method

.method public postFB(I)I
    .locals 1

    .line 59
    invoke-direct {p0}, Lntx/preloading/PreloadingHandler;->checkInitialized()V

    const/4 v0, 0x1

    .line 60
    invoke-static {p1, v0}, Lntx/preloading/PreloadingHandler;->PostPreloadedBitmap(IZ)V

    .line 61
    iget-boolean p1, p0, Lntx/preloading/PreloadingHandler;->isDirty:Z

    if-eqz p1, :cond_0

    const/4 p1, -0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 62
    :goto_0
    iput-boolean v0, p0, Lntx/preloading/PreloadingHandler;->isDirty:Z

    return p1
.end method

.method public setPreloading(Z)V
    .locals 0

    .line 36
    invoke-direct {p0}, Lntx/preloading/PreloadingHandler;->checkInitialized()V

    .line 37
    invoke-static {p1}, Lntx/preloading/PreloadingHandler;->SetPreloading(Z)V

    const/4 p1, 0x1

    .line 38
    iput-boolean p1, p0, Lntx/preloading/PreloadingHandler;->isDirty:Z

    return-void
.end method

.method public setPreloadingBitmap(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 47
    invoke-direct {p0}, Lntx/preloading/PreloadingHandler;->checkInitialized()V

    .line 48
    invoke-static {p1}, Lntx/preloading/PreloadingHandler;->SetPreloadBitmap(Landroid/graphics/Bitmap;)V

    const/4 p1, 0x0

    .line 49
    iput-boolean p1, p0, Lntx/preloading/PreloadingHandler;->isDirty:Z

    return-void
.end method
