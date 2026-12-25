.class final Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "RenderResult"
.end annotation


# instance fields
.field bitmap:Landroid/graphics/Bitmap;

.field fullRefreshAfter:Z

.field h:I

.field page0:I

.field pageTurn:Z

.field pages:I

.field renderMs:J

.field rgba:[B

.field style:Lde/telekom/epub/ui/activities/NativeReaderActivity$Style;

.field toc:Ljava/lang/String;

.field w:I


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 223
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity$1;)V
    .registers 2

    .line 223
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity$RenderResult;-><init>()V

    return-void
.end method
