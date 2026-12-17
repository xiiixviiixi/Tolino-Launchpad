.class public Lorg/readium/sdk/android/Library;
.super Ljava/lang/Object;
.source "Library.java"


# static fields
.field protected static final TAG:Ljava/lang/String;

.field protected static singleton:Lorg/readium/sdk/android/Library;


# instance fields
.field protected mContainers:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lorg/readium/sdk/android/Container;",
            ">;"
        }
    .end annotation
.end field

.field protected mPackages:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Lorg/readium/sdk/android/Package;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 54
    const-class v0, Lorg/readium/sdk/android/Container;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/readium/sdk/android/Library;->TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 59
    sput-object v0, Lorg/readium/sdk/android/Library;->singleton:Lorg/readium/sdk/android/Library;

    return-void
.end method

.method protected constructor <init>()V
    .locals 1

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/readium/sdk/android/Library;->mContainers:Ljava/util/HashMap;

    .line 77
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/readium/sdk/android/Library;->mPackages:Ljava/util/HashMap;

    return-void
.end method

.method protected constructor <init>(Ljava/lang/String;)V
    .locals 3

    .line 85
    invoke-direct {p0}, Lorg/readium/sdk/android/Library;-><init>()V

    .line 87
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 88
    invoke-virtual {p0, p1}, Lorg/readium/sdk/android/Library;->load(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 89
    sget-object v0, Lorg/readium/sdk/android/Library;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Library(): error loading the library from \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\'"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public static getMainLibrary()Lorg/readium/sdk/android/Library;
    .locals 1

    const-string v0, ""

    .line 116
    invoke-static {v0}, Lorg/readium/sdk/android/Library;->getMainLibrary(Ljava/lang/String;)Lorg/readium/sdk/android/Library;

    move-result-object v0

    return-object v0
.end method

.method public static getMainLibrary(Ljava/lang/String;)Lorg/readium/sdk/android/Library;
    .locals 1

    .line 106
    sget-object v0, Lorg/readium/sdk/android/Library;->singleton:Lorg/readium/sdk/android/Library;

    if-nez v0, :cond_0

    .line 107
    new-instance v0, Lorg/readium/sdk/android/Library;

    invoke-direct {v0, p0}, Lorg/readium/sdk/android/Library;-><init>(Ljava/lang/String;)V

    sput-object v0, Lorg/readium/sdk/android/Library;->singleton:Lorg/readium/sdk/android/Library;

    .line 109
    :cond_0
    sget-object p0, Lorg/readium/sdk/android/Library;->singleton:Lorg/readium/sdk/android/Library;

    return-object p0
.end method


# virtual methods
.method public addPublicationsInContainer(Lorg/readium/sdk/android/Container;Ljava/lang/String;)V
    .locals 4

    .line 159
    iget-object v0, p0, Lorg/readium/sdk/android/Library;->mContainers:Ljava/util/HashMap;

    invoke-virtual {v0, p2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 160
    iget-object v0, p0, Lorg/readium/sdk/android/Library;->mContainers:Ljava/util/HashMap;

    invoke-virtual {v0, p2, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 162
    :cond_0
    invoke-virtual {p1}, Lorg/readium/sdk/android/Container;->getPackages()Ljava/util/List;

    move-result-object p1

    .line 164
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/readium/sdk/android/Package;

    .line 165
    iget-object v1, p0, Lorg/readium/sdk/android/Library;->mPackages:Ljava/util/HashMap;

    invoke-virtual {v0}, Lorg/readium/sdk/android/Package;->getUniqueID()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Landroid/util/Pair;

    invoke-direct {v3, p2, v0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    return-void
.end method

.method public getEPubCFIURLForManifestItem(Lorg/readium/sdk/android/ManifestItem;)Lorg/readium/sdk/android/IRI;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public getEPubURLForPublication(Lorg/readium/sdk/android/Package;)Lorg/readium/sdk/android/IRI;
    .locals 0

    .line 186
    invoke-virtual {p1}, Lorg/readium/sdk/android/Package;->getUniqueID()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/readium/sdk/android/Library;->getEPubURLForPublicationID(Ljava/lang/String;)Lorg/readium/sdk/android/IRI;

    move-result-object p1

    return-object p1
.end method

.method public getEPubURLForPublicationID(Ljava/lang/String;)Lorg/readium/sdk/android/IRI;
    .locals 3

    .line 195
    new-instance v0, Lorg/readium/sdk/android/IRI;

    const-string v1, "epub3"

    const-string v2, "/"

    invoke-direct {v0, v1, p1, v2}, Lorg/readium/sdk/android/IRI;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method getManifestItemForCFI(Lorg/readium/sdk/android/IRI;Lorg/readium/sdk/android/CFI;)Lorg/readium/sdk/android/ManifestItem;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public getPathForEPubWithPackageID(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 138
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "@"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 140
    iget-object v1, p0, Lorg/readium/sdk/android/Library;->mPackages:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 142
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 143
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 144
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 145
    :cond_1
    iget-object p1, p0, Lorg/readium/sdk/android/Library;->mPackages:Ljava/util/HashMap;

    invoke-virtual {p1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/util/Pair;

    iget-object p1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_2
    const-string p1, ""

    return-object p1
.end method

.method public getPathForEPubWithUniqueID(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 124
    iget-object v0, p0, Lorg/readium/sdk/android/Library;->mPackages:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/util/Pair;

    if-eqz p1, :cond_0

    .line 126
    iget-object p1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_0
    const-string p1, ""

    return-object p1
.end method

.method protected load(Ljava/lang/String;)Z
    .locals 1

    .line 276
    sget-object p1, Lorg/readium/sdk/android/Library;->TAG:Ljava/lang/String;

    const-string v0, "load(): this method needs to be overrided in a derived Library class."

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return p1
.end method

.method public save(Ljava/lang/String;)Z
    .locals 1

    .line 287
    sget-object p1, Lorg/readium/sdk/android/Library;->TAG:Ljava/lang/String;

    const-string v0, "save(): this method needs to be overrided in a derived Library class."

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return p1
.end method
