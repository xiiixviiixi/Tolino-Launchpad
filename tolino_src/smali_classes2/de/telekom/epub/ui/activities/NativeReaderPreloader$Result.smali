.class final Lde/telekom/epub/ui/activities/NativeReaderPreloader$Result;
.super Ljava/lang/Object;
.source "NativeReaderPreloader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/NativeReaderPreloader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Result"
.end annotation


# instance fields
.field engine:Lde/telekom/epub/ui/activities/NativeEpubEngine;

.field gamma:I

.field pages:I

.field prePage0:I

.field preRgba:[B

.field preloaded:Z


# direct methods
.method constructor <init>()V
    .registers 2

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    const/4 v0, -0x1

    iput v0, p0, Lde/telekom/epub/ui/activities/NativeReaderPreloader$Result;->prePage0:I

    .line 50
    const/16 v0, 0xf

    iput v0, p0, Lde/telekom/epub/ui/activities/NativeReaderPreloader$Result;->gamma:I

    return-void
.end method
