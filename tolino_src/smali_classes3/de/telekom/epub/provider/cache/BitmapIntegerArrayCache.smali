.class public final Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;
.super Lde/telekom/epub/provider/cache/ImageCache;
.source "BitmapIntegerArrayCache.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lde/telekom/epub/provider/cache/ImageCache<",
        "Ljava/lang/Object;",
        "Lde/telekom/epub/provider/beans/BitmapIntegerArray;",
        ">;"
    }
.end annotation


# static fields
.field private static final INSTANCE:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

.field private static final NUMBER_OF_COLOR_CHANNELS:I = 0x4

.field private static final NUMBER_OF_SCREENS_CAPACITY:I = 0x3


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 27
    new-instance v0, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    invoke-direct {v0}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;-><init>()V

    sput-object v0, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;->INSTANCE:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 39
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v0

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v1

    mul-int v0, v0, v1

    mul-int/lit8 v0, v0, 0x4

    mul-int/lit8 v0, v0, 0x3

    invoke-direct {p0, v0}, Lde/telekom/epub/provider/cache/ImageCache;-><init>(I)V

    return-void
.end method

.method public static getInstance()Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;
    .locals 1

    .line 34
    sget-object v0, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;->INSTANCE:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    return-object v0
.end method
