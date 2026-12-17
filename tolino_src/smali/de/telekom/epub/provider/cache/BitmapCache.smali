.class public final Lde/telekom/epub/provider/cache/BitmapCache;
.super Lde/telekom/epub/provider/cache/ImageCache;
.source "BitmapCache.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lde/telekom/epub/provider/cache/ImageCache<",
        "Ljava/lang/Object;",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# static fields
.field private static final INSTANCE:Lde/telekom/epub/provider/cache/BitmapCache;

.field private static final NUMBER_OF_COLOR_CHANNELS:I = 0x4

.field private static final NUMBER_OF_SCREENS_CAPACITY:I = 0x6


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 14
    new-instance v0, Lde/telekom/epub/provider/cache/BitmapCache;

    invoke-direct {v0}, Lde/telekom/epub/provider/cache/BitmapCache;-><init>()V

    sput-object v0, Lde/telekom/epub/provider/cache/BitmapCache;->INSTANCE:Lde/telekom/epub/provider/cache/BitmapCache;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 21
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v0

    mul-int/lit8 v0, v0, 0x18

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v1

    mul-int v0, v0, v1

    invoke-direct {p0, v0}, Lde/telekom/epub/provider/cache/ImageCache;-><init>(I)V

    return-void
.end method

.method public static getInstance()Lde/telekom/epub/provider/cache/BitmapCache;
    .locals 1

    .line 17
    sget-object v0, Lde/telekom/epub/provider/cache/BitmapCache;->INSTANCE:Lde/telekom/epub/provider/cache/BitmapCache;

    return-object v0
.end method
