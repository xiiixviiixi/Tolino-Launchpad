.class public Lntx/PowerEnhance/DemoPreload;
.super Ljava/lang/Object;
.source "DemoPreload.java"

# interfaces
.implements Lntx/preloading/PreloaderIfc;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "epd"

    .line 13
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    const-string v0, "wmsex"

    .line 14
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private native DrawBitmapToFB(Landroid/graphics/Bitmap;IZ)I
.end method

.method private native IsPreloading()Z
.end method

.method private native PostFB(I)I
.end method

.method private native SetPreloading(Z)V
.end method


# virtual methods
.method public destroy()V
    .locals 0

    return-void
.end method

.method public drawBitmapToFB(Landroid/graphics/Bitmap;IZ)V
    .locals 0

    .line 35
    invoke-direct {p0, p1, p2, p3}, Lntx/PowerEnhance/DemoPreload;->DrawBitmapToFB(Landroid/graphics/Bitmap;IZ)I

    return-void
.end method

.method public isPreloading()Z
    .locals 1

    .line 31
    invoke-direct {p0}, Lntx/PowerEnhance/DemoPreload;->IsPreloading()Z

    move-result v0

    return v0
.end method

.method public postFB(I)I
    .locals 0

    .line 39
    invoke-direct {p0, p1}, Lntx/PowerEnhance/DemoPreload;->PostFB(I)I

    move-result p1

    return p1
.end method

.method public setPreloading(Z)V
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Lntx/PowerEnhance/DemoPreload;->SetPreloading(Z)V

    return-void
.end method
