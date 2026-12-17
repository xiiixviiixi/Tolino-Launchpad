.class public Lorg/readium/sdk/android/Container;
.super Ljava/lang/Object;
.source "Container.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final __nativePtr:J

.field private mClosed:Z

.field private final mPackages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/readium/sdk/android/Package;",
            ">;"
        }
    .end annotation
.end field

.field private final mPath:Ljava/lang/String;

.field private mVersion:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 51
    const-class v0, Lorg/readium/sdk/android/Container;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/readium/sdk/android/Container;->TAG:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(JLjava/lang/String;)V
    .locals 5

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 72
    iput-boolean v0, p0, Lorg/readium/sdk/android/Container;->mClosed:Z

    .line 87
    sget-object v1, Lorg/readium/sdk/android/Container;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Creating container [ptr:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    aput-object v4, v3, v0

    const-string v0, "%X"

    invoke-static {v0, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", path:"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    iput-wide p1, p0, Lorg/readium/sdk/android/Container;->__nativePtr:J

    .line 91
    iput-object p3, p0, Lorg/readium/sdk/android/Container;->mPath:Ljava/lang/String;

    .line 92
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/readium/sdk/android/Container;->mPackages:Ljava/util/List;

    return-void
.end method

.method private static addPackageToContainer(Lorg/readium/sdk/android/Container;Lorg/readium/sdk/android/Package;)V
    .locals 0

    .line 124
    invoke-virtual {p0, p1}, Lorg/readium/sdk/android/Container;->addPackage(Lorg/readium/sdk/android/Package;)V

    return-void
.end method

.method private static createContainer(JLjava/lang/String;)Lorg/readium/sdk/android/Container;
    .locals 1

    .line 117
    new-instance v0, Lorg/readium/sdk/android/Container;

    invoke-direct {v0, p0, p1, p2}, Lorg/readium/sdk/android/Container;-><init>(JLjava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public addPackage(Lorg/readium/sdk/android/Package;)V
    .locals 1

    .line 180
    invoke-virtual {p1, p0}, Lorg/readium/sdk/android/Package;->setContainer(Lorg/readium/sdk/android/Container;)V

    .line 181
    iget-object v0, p0, Lorg/readium/sdk/android/Container;->mPackages:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public close()V
    .locals 10

    .line 141
    iget-boolean v0, p0, Lorg/readium/sdk/android/Container;->mClosed:Z

    const-string v1, "]"

    const-string v2, ", path:"

    const/4 v3, 0x0

    const-string v4, "%X"

    const/4 v5, 0x1

    if-nez v0, :cond_1

    .line 143
    sget-object v0, Lorg/readium/sdk/android/Container;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Closing container [ptr:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-array v7, v5, [Ljava/lang/Object;

    iget-wide v8, p0, Lorg/readium/sdk/android/Container;->__nativePtr:J

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    aput-object v8, v7, v3

    invoke-static {v4, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/readium/sdk/android/Container;->mPath:Ljava/lang/String;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 151
    iget-wide v0, p0, Lorg/readium/sdk/android/Container;->__nativePtr:J

    invoke-static {v0, v1}, Lorg/readium/sdk/android/EPub3;->releaseNativePointer(J)V

    .line 154
    iget-object v0, p0, Lorg/readium/sdk/android/Container;->mPackages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/readium/sdk/android/Package;

    .line 155
    invoke-virtual {v1}, Lorg/readium/sdk/android/Package;->close()V

    goto :goto_0

    .line 159
    :cond_0
    iput-boolean v5, p0, Lorg/readium/sdk/android/Container;->mClosed:Z

    goto :goto_1

    .line 162
    :cond_1
    sget-object v0, Lorg/readium/sdk/android/Container;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Closing already closed container [ptr:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-array v5, v5, [Ljava/lang/Object;

    iget-wide v7, p0, Lorg/readium/sdk/android/Container;->__nativePtr:J

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    aput-object v7, v5, v3

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/readium/sdk/android/Container;->mPath:Ljava/lang/String;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method protected finalize()V
    .locals 1

    .line 98
    iget-boolean v0, p0, Lorg/readium/sdk/android/Container;->mClosed:Z

    if-nez v0, :cond_0

    .line 99
    invoke-virtual {p0}, Lorg/readium/sdk/android/Container;->close()V

    :cond_0
    return-void
.end method

.method public getDefaultPackage()Lorg/readium/sdk/android/Package;
    .locals 2

    .line 185
    iget-object v0, p0, Lorg/readium/sdk/android/Container;->mPackages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/readium/sdk/android/Container;->mPackages:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/readium/sdk/android/Package;

    :goto_0
    return-object v0
.end method

.method public getInputStream(Ljava/lang/String;)Ljava/io/InputStream;
    .locals 2

    .line 210
    iget-wide v0, p0, Lorg/readium/sdk/android/Container;->__nativePtr:J

    invoke-virtual {p0, v0, v1, p1}, Lorg/readium/sdk/android/Container;->nativeGetInputStream(JLjava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1
.end method

.method public getName()Ljava/lang/String;
    .locals 2

    .line 201
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lorg/readium/sdk/android/Container;->mPath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getNativePtr()J
    .locals 2

    .line 172
    iget-wide v0, p0, Lorg/readium/sdk/android/Container;->__nativePtr:J

    return-wide v0
.end method

.method public getPackages()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/readium/sdk/android/Package;",
            ">;"
        }
    .end annotation

    .line 189
    iget-object v0, p0, Lorg/readium/sdk/android/Container;->mPackages:Ljava/util/List;

    return-object v0
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .line 197
    iget-object v0, p0, Lorg/readium/sdk/android/Container;->mPath:Ljava/lang/String;

    return-object v0
.end method

.method public getVersion()Ljava/lang/String;
    .locals 1

    .line 193
    iget-object v0, p0, Lorg/readium/sdk/android/Container;->mVersion:Ljava/lang/String;

    return-object v0
.end method

.method public native nativeGetInputStream(JLjava/lang/String;)Ljava/io/InputStream;
.end method
