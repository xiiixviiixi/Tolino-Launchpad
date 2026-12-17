.class public abstract Lde/telekom/epub/provider/cache/ImageCacheValue;
.super Ljava/lang/Object;
.source "ImageCacheValue.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<ImageType:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field protected lastAccess:J

.field protected value:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TImageType;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TImageType;)V"
        }
    .end annotation

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput-object p1, p0, Lde/telekom/epub/provider/cache/ImageCacheValue;->value:Ljava/lang/Object;

    .line 13
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/provider/cache/ImageCacheValue;->lastAccess:J

    return-void
.end method


# virtual methods
.method public abstract clear()V
.end method

.method public getLastAccess()J
    .locals 2

    .line 19
    iget-wide v0, p0, Lde/telekom/epub/provider/cache/ImageCacheValue;->lastAccess:J

    return-wide v0
.end method

.method public getValue()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TImageType;"
        }
    .end annotation

    .line 24
    iget-object v0, p0, Lde/telekom/epub/provider/cache/ImageCacheValue;->value:Ljava/lang/Object;

    return-object v0
.end method

.method public abstract getValueSize()I
.end method

.method public setLastAccess(J)V
    .locals 0

    .line 36
    iput-wide p1, p0, Lde/telekom/epub/provider/cache/ImageCacheValue;->lastAccess:J

    return-void
.end method

.method public setValue(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TImageType;)V"
        }
    .end annotation

    .line 41
    iput-object p1, p0, Lde/telekom/epub/provider/cache/ImageCacheValue;->value:Ljava/lang/Object;

    return-void
.end method
