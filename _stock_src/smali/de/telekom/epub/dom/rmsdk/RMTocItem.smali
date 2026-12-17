.class public Lde/telekom/epub/dom/rmsdk/RMTocItem;
.super Ljava/lang/Object;
.source "RMTocItem.java"

# interfaces
.implements Lde/telekom/epub/dom/interfaces/TocItem;


# instance fields
.field private childCount:I

.field private hashCode:I

.field private location:Lde/telekom/epub/dom/rmsdk/RMLocation;

.field private peerAddress:J

.field private title:Ljava/lang/String;


# direct methods
.method private constructor <init>(J)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 34
    new-instance v0, Lde/telekom/epub/dom/rmsdk/NativePointer;

    invoke-direct {v0, p1, p2}, Lde/telekom/epub/dom/rmsdk/NativePointer;-><init>(J)V

    invoke-direct {p0, v0}, Lde/telekom/epub/dom/rmsdk/RMTocItem;-><init>(Lde/telekom/epub/dom/rmsdk/NativePointer;)V

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/dom/rmsdk/NativePointer;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 15
    iput-wide v0, p0, Lde/telekom/epub/dom/rmsdk/RMTocItem;->peerAddress:J

    const/4 v2, 0x0

    .line 18
    iput v2, p0, Lde/telekom/epub/dom/rmsdk/RMTocItem;->hashCode:I

    const/4 v2, 0x0

    .line 20
    iput-object v2, p0, Lde/telekom/epub/dom/rmsdk/RMTocItem;->title:Ljava/lang/String;

    const/16 v3, -0x2a

    .line 21
    iput v3, p0, Lde/telekom/epub/dom/rmsdk/RMTocItem;->childCount:I

    .line 22
    iput-object v2, p0, Lde/telekom/epub/dom/rmsdk/RMTocItem;->location:Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-eqz p1, :cond_0

    .line 47
    iget-wide v2, p1, Lde/telekom/epub/dom/rmsdk/NativePointer;->address:J

    cmp-long v4, v2, v0

    if-eqz v4, :cond_0

    .line 50
    iget-wide v0, p1, Lde/telekom/epub/dom/rmsdk/NativePointer;->address:J

    iput-wide v0, p0, Lde/telekom/epub/dom/rmsdk/RMTocItem;->peerAddress:J

    return-void

    .line 48
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Pointer not valid!"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private native nativeGetChild(I)Lde/telekom/epub/dom/rmsdk/RMTocItem;
.end method

.method private native nativeGetChildCount()I
.end method

.method private native nativeGetLocation()Lde/telekom/epub/dom/rmsdk/RMLocation;
.end method

.method private native nativeGetTitle()Ljava/lang/String;
.end method

.method private native nativeRelease()V
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    if-ne p0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    .line 63
    :cond_0
    instance-of v0, p1, Lde/telekom/epub/dom/rmsdk/RMTocItem;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    return v1

    .line 67
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/dom/rmsdk/RMTocItem;->getTitle()Ljava/lang/String;

    move-result-object v0

    .line 68
    check-cast p1, Lde/telekom/epub/dom/rmsdk/RMTocItem;

    invoke-virtual {p1}, Lde/telekom/epub/dom/rmsdk/RMTocItem;->getTitle()Ljava/lang/String;

    move-result-object v2

    if-eqz v0, :cond_2

    .line 70
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    return v1

    .line 75
    :cond_2
    invoke-virtual {p0}, Lde/telekom/epub/dom/rmsdk/RMTocItem;->getLocation()Lde/telekom/epub/dom/rmsdk/RMLocation;

    move-result-object v0

    .line 76
    invoke-virtual {p1}, Lde/telekom/epub/dom/rmsdk/RMTocItem;->getLocation()Lde/telekom/epub/dom/rmsdk/RMLocation;

    move-result-object p1

    if-eqz v0, :cond_3

    if-eqz p1, :cond_3

    .line 80
    invoke-virtual {v0, p1}, Lde/telekom/epub/dom/rmsdk/RMLocation;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 81
    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMLocation;->release()V

    .line 82
    invoke-virtual {p1}, Lde/telekom/epub/dom/rmsdk/RMLocation;->release()V

    :cond_3
    return v1
.end method

.method public bridge synthetic getChild(I)Lde/telekom/epub/dom/interfaces/TocItem;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IndexOutOfBoundsException;
        }
    .end annotation

    .line 13
    invoke-virtual {p0, p1}, Lde/telekom/epub/dom/rmsdk/RMTocItem;->getChild(I)Lde/telekom/epub/dom/rmsdk/RMTocItem;

    move-result-object p1

    return-object p1
.end method

.method public getChild(I)Lde/telekom/epub/dom/rmsdk/RMTocItem;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IndexOutOfBoundsException;
        }
    .end annotation

    if-ltz p1, :cond_0

    .line 94
    invoke-virtual {p0}, Lde/telekom/epub/dom/rmsdk/RMTocItem;->getChildCount()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 97
    invoke-direct {p0, p1}, Lde/telekom/epub/dom/rmsdk/RMTocItem;->nativeGetChild(I)Lde/telekom/epub/dom/rmsdk/RMTocItem;

    move-result-object p1

    return-object p1

    .line 95
    :cond_0
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "index: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getChildCount()I
    .locals 1

    .line 106
    iget v0, p0, Lde/telekom/epub/dom/rmsdk/RMTocItem;->childCount:I

    if-gtz v0, :cond_0

    .line 107
    invoke-direct {p0}, Lde/telekom/epub/dom/rmsdk/RMTocItem;->nativeGetChildCount()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/dom/rmsdk/RMTocItem;->childCount:I

    .line 109
    :cond_0
    iget v0, p0, Lde/telekom/epub/dom/rmsdk/RMTocItem;->childCount:I

    return v0
.end method

.method public bridge synthetic getLocation()Lde/telekom/epub/dom/interfaces/Location;
    .locals 1

    .line 13
    invoke-virtual {p0}, Lde/telekom/epub/dom/rmsdk/RMTocItem;->getLocation()Lde/telekom/epub/dom/rmsdk/RMLocation;

    move-result-object v0

    return-object v0
.end method

.method public getLocation()Lde/telekom/epub/dom/rmsdk/RMLocation;
    .locals 1

    .line 118
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMTocItem;->location:Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-nez v0, :cond_0

    .line 119
    invoke-direct {p0}, Lde/telekom/epub/dom/rmsdk/RMTocItem;->nativeGetLocation()Lde/telekom/epub/dom/rmsdk/RMLocation;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMTocItem;->location:Lde/telekom/epub/dom/rmsdk/RMLocation;

    .line 121
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMTocItem;->location:Lde/telekom/epub/dom/rmsdk/RMLocation;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 130
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMTocItem;->title:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 131
    invoke-direct {p0}, Lde/telekom/epub/dom/rmsdk/RMTocItem;->nativeGetTitle()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMTocItem;->title:Ljava/lang/String;

    .line 133
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMTocItem;->title:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    .line 143
    iget v0, p0, Lde/telekom/epub/dom/rmsdk/RMTocItem;->hashCode:I

    if-nez v0, :cond_2

    .line 148
    invoke-virtual {p0}, Lde/telekom/epub/dom/rmsdk/RMTocItem;->getLocation()Lde/telekom/epub/dom/rmsdk/RMLocation;

    move-result-object v0

    const/16 v1, 0x12b

    if-eqz v0, :cond_0

    .line 150
    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMLocation;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    .line 151
    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMLocation;->release()V

    .line 156
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/dom/rmsdk/RMTocItem;->getTitle()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    mul-int/lit8 v1, v1, 0x17

    .line 158
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    add-int/2addr v1, v0

    goto :goto_0

    :cond_1
    mul-int/lit8 v1, v1, 0x17

    .line 163
    :goto_0
    iput v1, p0, Lde/telekom/epub/dom/rmsdk/RMTocItem;->hashCode:I

    .line 166
    :cond_2
    iget v0, p0, Lde/telekom/epub/dom/rmsdk/RMTocItem;->hashCode:I

    return v0
.end method

.method public declared-synchronized release()V
    .locals 1

    monitor-enter p0

    .line 195
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMTocItem;->location:Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-eqz v0, :cond_0

    .line 196
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMTocItem;->location:Lde/telekom/epub/dom/rmsdk/RMLocation;

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMLocation;->release()V

    .line 198
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/dom/rmsdk/RMTocItem;->nativeRelease()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 199
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 209
    invoke-virtual {p0}, Lde/telekom/epub/dom/rmsdk/RMTocItem;->getTitle()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 210
    :cond_0
    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method
