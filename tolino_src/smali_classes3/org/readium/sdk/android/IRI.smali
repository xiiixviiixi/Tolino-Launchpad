.class public Lorg/readium/sdk/android/IRI;
.super Ljava/lang/Object;
.source "IRI.java"


# static fields
.field public static final EPUBScheme:Ljava/lang/String; = "epub3"

.field protected static final TAG:Ljava/lang/String;


# instance fields
.field private final __nativePtr:J

.field private mDestroyed:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 44
    const-class v0, Lorg/readium/sdk/android/IRI;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/readium/sdk/android/IRI;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 61
    iput-boolean v0, p0, Lorg/readium/sdk/android/IRI;->mDestroyed:Z

    .line 69
    invoke-direct {p0}, Lorg/readium/sdk/android/IRI;->createNativeIRIempty()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/readium/sdk/android/IRI;->__nativePtr:J

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 61
    iput-boolean v0, p0, Lorg/readium/sdk/android/IRI;->mDestroyed:Z

    .line 78
    invoke-direct {p0, p1}, Lorg/readium/sdk/android/IRI;->createNativeIRIstring(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/readium/sdk/android/IRI;->__nativePtr:J

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 61
    iput-boolean v0, p0, Lorg/readium/sdk/android/IRI;->mDestroyed:Z

    .line 90
    invoke-direct {p0, p1, p2}, Lorg/readium/sdk/android/IRI;->createNativeIRIurn(Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide p1

    iput-wide p1, p0, Lorg/readium/sdk/android/IRI;->__nativePtr:J

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    const-string v4, ""

    const-string v5, ""

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    .line 117
    invoke-direct/range {v0 .. v5}, Lorg/readium/sdk/android/IRI;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    const-string v5, ""

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 114
    invoke-direct/range {v0 .. v5}, Lorg/readium/sdk/android/IRI;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 61
    iput-boolean v0, p0, Lorg/readium/sdk/android/IRI;->mDestroyed:Z

    .line 111
    invoke-direct/range {p0 .. p5}, Lorg/readium/sdk/android/IRI;->createNativeIRIurl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide p1

    iput-wide p1, p0, Lorg/readium/sdk/android/IRI;->__nativePtr:J

    return-void
.end method

.method public static native IDNEncodeHostname(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public static native PercentEncodeUCS(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public static native URLEncodeComponent(Ljava/lang/String;)Ljava/lang/String;
.end method

.method private static createIRIempty()Lorg/readium/sdk/android/IRI;
    .locals 1

    .line 154
    new-instance v0, Lorg/readium/sdk/android/IRI;

    invoke-direct {v0}, Lorg/readium/sdk/android/IRI;-><init>()V

    return-object v0
.end method

.method private static createIRIstring(Ljava/lang/String;)Lorg/readium/sdk/android/IRI;
    .locals 1

    .line 165
    new-instance v0, Lorg/readium/sdk/android/IRI;

    invoke-direct {v0, p0}, Lorg/readium/sdk/android/IRI;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private static createIRIurl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/readium/sdk/android/IRI;
    .locals 7

    .line 193
    new-instance v6, Lorg/readium/sdk/android/IRI;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lorg/readium/sdk/android/IRI;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v6
.end method

.method private static createIRIurn(Ljava/lang/String;Ljava/lang/String;)Lorg/readium/sdk/android/IRI;
    .locals 1

    .line 177
    new-instance v0, Lorg/readium/sdk/android/IRI;

    invoke-direct {v0, p0, p1}, Lorg/readium/sdk/android/IRI;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private native createNativeIRIempty()J
.end method

.method private native createNativeIRIstring(Ljava/lang/String;)J
.end method

.method private native createNativeIRIurl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)J
.end method

.method private native createNativeIRIurn(Ljava/lang/String;Ljava/lang/String;)J
.end method

.method private native getCredentialsPWD()Ljava/lang/String;
.end method

.method private native getCredentialsUID()Ljava/lang/String;
.end method


# virtual methods
.method public native addPathComponent(Ljava/lang/String;)V
.end method

.method public destroy()V
    .locals 8

    .line 124
    iget-boolean v0, p0, Lorg/readium/sdk/android/IRI;->mDestroyed:Z

    const-string v1, "]"

    const/4 v2, 0x0

    const/4 v3, 0x1

    const-string v4, "%X"

    if-nez v0, :cond_0

    .line 126
    sget-object v0, Lorg/readium/sdk/android/IRI;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Destroying IRI [ptr:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-array v3, v3, [Ljava/lang/Object;

    iget-wide v6, p0, Lorg/readium/sdk/android/IRI;->__nativePtr:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    aput-object v6, v3, v2

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    iget-wide v0, p0, Lorg/readium/sdk/android/IRI;->__nativePtr:J

    invoke-static {v0, v1}, Lorg/readium/sdk/android/EPub3;->releaseNativePointer(J)V

    goto :goto_0

    .line 132
    :cond_0
    sget-object v0, Lorg/readium/sdk/android/IRI;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Destroying already destroyed IRI [ptr:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-array v3, v3, [Ljava/lang/Object;

    iget-wide v6, p0, Lorg/readium/sdk/android/IRI;->__nativePtr:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    aput-object v6, v3, v2

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method protected finalize()V
    .locals 1

    .line 139
    iget-boolean v0, p0, Lorg/readium/sdk/android/IRI;->mDestroyed:Z

    if-nez v0, :cond_0

    .line 140
    invoke-virtual {p0}, Lorg/readium/sdk/android/IRI;->destroy()V

    :cond_0
    return-void
.end method

.method public native getContentFragmentIdentifier()Lorg/readium/sdk/android/CFI;
.end method

.method public getCredentials()Landroid/util/Pair;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 290
    invoke-direct {p0}, Lorg/readium/sdk/android/IRI;->getCredentialsUID()Ljava/lang/String;

    move-result-object v0

    .line 291
    invoke-direct {p0}, Lorg/readium/sdk/android/IRI;->getCredentialsPWD()Ljava/lang/String;

    move-result-object v1

    .line 292
    new-instance v2, Landroid/util/Pair;

    invoke-direct {v2, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v2
.end method

.method public native getFragment()Ljava/lang/String;
.end method

.method public native getHost()Ljava/lang/String;
.end method

.method public native getLastPathComponent()Ljava/lang/String;
.end method

.method public native getNameID()Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation
.end method

.method public native getNamespacedString()Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    .line 316
    invoke-virtual {p0, v0}, Lorg/readium/sdk/android/IRI;->getPath(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public native getPath(Z)Ljava/lang/String;
.end method

.method public native getPort()I
.end method

.method public native getQuery()Ljava/lang/String;
.end method

.method public native getScheme()Ljava/lang/String;
.end method

.method public native isEmpty()Z
.end method

.method public native isRelative()Z
.end method

.method public native isURN()Z
.end method

.method public native setContentFragmentIdentifier(Lorg/readium/sdk/android/CFI;)V
.end method

.method public native setCredentials(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public native setFragment(Ljava/lang/String;)V
.end method

.method public native setHost(Ljava/lang/String;)V
.end method

.method public native setQuery(Ljava/lang/String;)V
.end method

.method public native setScheme(Ljava/lang/String;)V
.end method

.method public native toIRIString()Ljava/lang/String;
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 422
    invoke-virtual {p0}, Lorg/readium/sdk/android/IRI;->isURN()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 423
    invoke-virtual {p0}, Lorg/readium/sdk/android/IRI;->toIRIString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 425
    :cond_0
    invoke-virtual {p0}, Lorg/readium/sdk/android/IRI;->toURIString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public native toURIString()Ljava/lang/String;
.end method
