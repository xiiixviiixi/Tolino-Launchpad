.class public Lorg/readium/sdk/android/Package;
.super Ljava/lang/Object;
.source "Package.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "Package"


# instance fields
.field private final __nativePtr:J

.field private _rootUrl:Ljava/lang/String;

.field private _rootUrlMO:Ljava/lang/String;

.field private authorList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private authors:Ljava/lang/String;

.field private basePath:Ljava/lang/String;

.field private collectionTitle:Ljava/lang/String;

.field private container:Lorg/readium/sdk/android/Container;

.field private copyrightOwner:Ljava/lang/String;

.field private coverManifestItem:Lorg/readium/sdk/android/ManifestItem;

.field private editionTitle:Ljava/lang/String;

.field private expandedTitle:Ljava/lang/String;

.field private fullTitle:Ljava/lang/String;

.field private isbn:Ljava/lang/String;

.field private language:Ljava/lang/String;

.field private listOfFigures:Lorg/readium/sdk/android/components/navigation/NavigationTable;

.field private listOfIllustrations:Lorg/readium/sdk/android/components/navigation/NavigationTable;

.field private listOfLandmarks:Lorg/readium/sdk/android/components/navigation/NavigationTable;

.field private listOfTables:Lorg/readium/sdk/android/components/navigation/NavigationTable;

.field private mClosed:Z

.field private manifestTable:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/readium/sdk/android/ManifestItem;",
            ">;"
        }
    .end annotation
.end field

.field private modificationDate:Ljava/lang/String;

.field private packageID:Ljava/lang/String;

.field private pageList:Lorg/readium/sdk/android/components/navigation/NavigationTable;

.field private pageProgressionDirection:Ljava/lang/String;

.field private publisher:Ljava/lang/String;

.field private rendition_flow:Ljava/lang/String;

.field private rendition_layout:Ljava/lang/String;

.field private rendition_orientation:Ljava/lang/String;

.field private rendition_spread:Ljava/lang/String;

.field private shortTitle:Ljava/lang/String;

.field private smilDataJson:Ljava/lang/String;

.field private source:Ljava/lang/String;

.field private spineItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/readium/sdk/android/SpineItem;",
            ">;"
        }
    .end annotation
.end field

.field private subjects:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private subtitle:Ljava/lang/String;

.field private tableOfContents:Lorg/readium/sdk/android/components/navigation/NavigationTable;

.field private title:Ljava/lang/String;

.field private type:Ljava/lang/String;

.field private uniqueID:Ljava/lang/String;

.field private urlSafeUniqueID:Ljava/lang/String;

.field private version:Ljava/lang/String;


# direct methods
.method private constructor <init>(J)V
    .locals 4

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 55
    iput-boolean v0, p0, Lorg/readium/sdk/android/Package;->mClosed:Z

    const-string v1, "/"

    .line 490
    iput-object v1, p0, Lorg/readium/sdk/android/Package;->_rootUrl:Ljava/lang/String;

    const-string v1, "http://127.0.0.1:8080/"

    .line 491
    iput-object v1, p0, Lorg/readium/sdk/android/Package;->_rootUrlMO:Ljava/lang/String;

    .line 100
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Creating package [ptr:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v2, v0

    const-string v0, "%X"

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Package"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    iput-wide p1, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    .line 103
    invoke-direct {p0}, Lorg/readium/sdk/android/Package;->loadData()V

    return-void
.end method

.method private static createPackage(J)Lorg/readium/sdk/android/Package;
    .locals 1

    .line 115
    new-instance v0, Lorg/readium/sdk/android/Package;

    invoke-direct {v0, p0, p1}, Lorg/readium/sdk/android/Package;-><init>(J)V

    return-object v0
.end method

.method private loadData()V
    .locals 4

    .line 147
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/Package;->nativeGetTitle(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->title:Ljava/lang/String;

    .line 148
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/Package;->nativeGetSubtitle(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->subtitle:Ljava/lang/String;

    .line 149
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/Package;->nativeGetShortTitle(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->shortTitle:Ljava/lang/String;

    .line 150
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/Package;->nativeGetCollectionTitle(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->collectionTitle:Ljava/lang/String;

    .line 151
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/Package;->nativeGetEditionTitle(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->editionTitle:Ljava/lang/String;

    .line 152
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/Package;->nativeGetExpandedTitle(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->expandedTitle:Ljava/lang/String;

    .line 153
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/Package;->nativeGetFullTitle(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->fullTitle:Ljava/lang/String;

    .line 154
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/Package;->nativeGetUniqueID(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->uniqueID:Ljava/lang/String;

    .line 155
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/Package;->nativeGetURLSafeUniqueID(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->urlSafeUniqueID:Ljava/lang/String;

    .line 156
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/Package;->nativeGetPackageID(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->packageID:Ljava/lang/String;

    .line 157
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/Package;->nativeGetBasePath(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->basePath:Ljava/lang/String;

    .line 158
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/Package;->nativeGetType(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->type:Ljava/lang/String;

    .line 159
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/Package;->nativeGetVersion(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->version:Ljava/lang/String;

    .line 160
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/Package;->nativeGetISBN(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->isbn:Ljava/lang/String;

    .line 161
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/Package;->nativeGetPublisher(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->publisher:Ljava/lang/String;

    .line 162
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/Package;->nativeGetLanguage(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->language:Ljava/lang/String;

    .line 163
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/Package;->nativeGetCopyrightOwner(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->copyrightOwner:Ljava/lang/String;

    .line 164
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/Package;->nativeGetSource(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->source:Ljava/lang/String;

    .line 165
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/Package;->nativeGetAuthors(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->authors:Ljava/lang/String;

    .line 166
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/Package;->nativeGetModificationDate(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->modificationDate:Ljava/lang/String;

    .line 167
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/Package;->nativeGetPageProgressionDirection(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->pageProgressionDirection:Ljava/lang/String;

    .line 168
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/Package;->nativeGetAuthorList(J)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->authorList:Ljava/util/List;

    .line 169
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/Package;->nativeGetSubjects(J)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->subjects:Ljava/util/List;

    .line 170
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/Package;->nativeGetSpineItems(J)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->spineItems:Ljava/util/List;

    .line 171
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/Package;->nativeGetCoverManifestItem(J)Lorg/readium/sdk/android/ManifestItem;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->coverManifestItem:Lorg/readium/sdk/android/ManifestItem;

    .line 172
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/Package;->nativeGetManifestTable(J)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->manifestTable:Ljava/util/List;

    .line 173
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/Package;->nativeGetSmilDataAsJson(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->smilDataJson:Ljava/lang/String;

    .line 174
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    const-string v2, "layout"

    const-string v3, "rendition"

    invoke-direct {p0, v0, v1, v2, v3}, Lorg/readium/sdk/android/Package;->nativeGetProperty(JLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->rendition_layout:Ljava/lang/String;

    .line 175
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    const-string v2, "flow"

    invoke-direct {p0, v0, v1, v2, v3}, Lorg/readium/sdk/android/Package;->nativeGetProperty(JLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->rendition_flow:Ljava/lang/String;

    .line 176
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    const-string v2, "orientation"

    invoke-direct {p0, v0, v1, v2, v3}, Lorg/readium/sdk/android/Package;->nativeGetProperty(JLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->rendition_orientation:Ljava/lang/String;

    .line 177
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    const-string v2, "spread"

    invoke-direct {p0, v0, v1, v2, v3}, Lorg/readium/sdk/android/Package;->nativeGetProperty(JLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->rendition_spread:Ljava/lang/String;

    .line 178
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "package nativePtr: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Package"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 179
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "title: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/readium/sdk/android/Package;->title:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "subtitle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/readium/sdk/android/Package;->subtitle:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "shortTitle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/readium/sdk/android/Package;->shortTitle:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 182
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "collectionTitle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/readium/sdk/android/Package;->collectionTitle:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "editionTitle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/readium/sdk/android/Package;->editionTitle:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "expandedTitle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/readium/sdk/android/Package;->expandedTitle:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 185
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "fullTitle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/readium/sdk/android/Package;->fullTitle:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "uniqueID: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/readium/sdk/android/Package;->uniqueID:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 187
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "urlSafeUniqueID: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/readium/sdk/android/Package;->urlSafeUniqueID:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "packageID: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/readium/sdk/android/Package;->packageID:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 189
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "basePath: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/readium/sdk/android/Package;->basePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 190
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "type: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/readium/sdk/android/Package;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "version: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/readium/sdk/android/Package;->version:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 192
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isbn: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/readium/sdk/android/Package;->isbn:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "publisher:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/readium/sdk/android/Package;->publisher:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 194
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "language: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/readium/sdk/android/Package;->language:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "copyrightOwner: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/readium/sdk/android/Package;->copyrightOwner:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 196
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "source: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/readium/sdk/android/Package;->source:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "authors: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/readium/sdk/android/Package;->authors:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "authorList: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/readium/sdk/android/Package;->authorList:Ljava/util/List;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "modificationDate: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/readium/sdk/android/Package;->modificationDate:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pageProgressionDirection: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/readium/sdk/android/Package;->pageProgressionDirection:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 201
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "subjects: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/readium/sdk/android/Package;->subjects:Ljava/util/List;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "spineItems: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/readium/sdk/android/Package;->spineItems:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 203
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "manifestTable: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/readium/sdk/android/Package;->manifestTable:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 204
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "rendition_layout: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/readium/sdk/android/Package;->rendition_layout:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "rendition_flow: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/readium/sdk/android/Package;->rendition_flow:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 206
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "rendition_orientation: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/readium/sdk/android/Package;->rendition_orientation:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 207
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "rendition_spread: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/readium/sdk/android/Package;->rendition_spread:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private native nativeGetArchiveInfoSize(JJLjava/lang/String;)I
.end method

.method private native nativeGetAuthorList(J)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method private native nativeGetAuthors(J)Ljava/lang/String;
.end method

.method private native nativeGetBasePath(J)Ljava/lang/String;
.end method

.method private native nativeGetCollectionTitle(J)Ljava/lang/String;
.end method

.method private native nativeGetCopyrightOwner(J)Ljava/lang/String;
.end method

.method private native nativeGetCoverManifestItem(J)Lorg/readium/sdk/android/ManifestItem;
.end method

.method private native nativeGetEditionTitle(J)Ljava/lang/String;
.end method

.method private native nativeGetExpandedTitle(J)Ljava/lang/String;
.end method

.method private native nativeGetFullTitle(J)Ljava/lang/String;
.end method

.method private native nativeGetISBN(J)Ljava/lang/String;
.end method

.method private native nativeGetLanguage(J)Ljava/lang/String;
.end method

.method private native nativeGetListOfFigures(J)Lorg/readium/sdk/android/components/navigation/NavigationTable;
.end method

.method private native nativeGetListOfIllustrations(J)Lorg/readium/sdk/android/components/navigation/NavigationTable;
.end method

.method private native nativeGetListOfLandmarks(J)Lorg/readium/sdk/android/components/navigation/NavigationTable;
.end method

.method private native nativeGetListOfTables(J)Lorg/readium/sdk/android/components/navigation/NavigationTable;
.end method

.method private native nativeGetManifestTable(J)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "Lorg/readium/sdk/android/ManifestItem;",
            ">;"
        }
    .end annotation
.end method

.method private native nativeGetModificationDate(J)Ljava/lang/String;
.end method

.method private native nativeGetPackageID(J)Ljava/lang/String;
.end method

.method private native nativeGetPageList(J)Lorg/readium/sdk/android/components/navigation/NavigationTable;
.end method

.method private native nativeGetPageProgressionDirection(J)Ljava/lang/String;
.end method

.method private native nativeGetProperty(JLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end method

.method private native nativeGetPublisher(J)Ljava/lang/String;
.end method

.method private native nativeGetShortTitle(J)Ljava/lang/String;
.end method

.method private native nativeGetSmilDataAsJson(J)Ljava/lang/String;
.end method

.method private native nativeGetSource(J)Ljava/lang/String;
.end method

.method private native nativeGetSpineItems(J)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "Lorg/readium/sdk/android/SpineItem;",
            ">;"
        }
    .end annotation
.end method

.method private native nativeGetSubjects(J)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method private native nativeGetSubtitle(J)Ljava/lang/String;
.end method

.method private native nativeGetTableOfContents(J)Lorg/readium/sdk/android/components/navigation/NavigationTable;
.end method

.method private native nativeGetTitle(J)Ljava/lang/String;
.end method

.method private native nativeGetType(J)Ljava/lang/String;
.end method

.method private native nativeGetURLSafeUniqueID(J)Ljava/lang/String;
.end method

.method private native nativeGetUniqueID(J)Ljava/lang/String;
.end method

.method private native nativeGetVersion(J)Ljava/lang/String;
.end method

.method private native nativeInputStreamForRelativePath(JJLjava/lang/String;IZ)Ljava/io/InputStream;
.end method

.method private native nativeRawInputStreamForRelativePath(JJLjava/lang/String;I)Ljava/io/InputStream;
.end method


# virtual methods
.method public close()V
    .locals 9

    .line 124
    iget-boolean v0, p0, Lorg/readium/sdk/android/Package;->mClosed:Z

    const-string v1, "]"

    const/4 v2, 0x0

    const-string v3, "%X"

    const-string v4, "Package"

    const/4 v5, 0x1

    if-nez v0, :cond_0

    .line 126
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Closing package [ptr:"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-array v6, v5, [Ljava/lang/Object;

    iget-wide v7, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    aput-object v7, v6, v2

    invoke-static {v3, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-static {v0, v1}, Lorg/readium/sdk/android/EPub3;->releaseNativePointer(J)V

    .line 134
    iput-boolean v5, p0, Lorg/readium/sdk/android/Package;->mClosed:Z

    goto :goto_0

    .line 137
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Closing already closed package [ptr:"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-array v5, v5, [Ljava/lang/Object;

    iget-wide v6, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    aput-object v6, v5, v2

    invoke-static {v3, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method protected finalize()V
    .locals 1

    .line 109
    iget-boolean v0, p0, Lorg/readium/sdk/android/Package;->mClosed:Z

    if-nez v0, :cond_0

    .line 110
    invoke-virtual {p0}, Lorg/readium/sdk/android/Package;->close()V

    :cond_0
    return-void
.end method

.method public getArchiveInfoSize(Ljava/lang/String;)I
    .locals 6

    .line 486
    iget-wide v1, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    iget-object v0, p0, Lorg/readium/sdk/android/Package;->container:Lorg/readium/sdk/android/Container;

    invoke-virtual {v0}, Lorg/readium/sdk/android/Container;->getNativePtr()J

    move-result-wide v3

    move-object v0, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lorg/readium/sdk/android/Package;->nativeGetArchiveInfoSize(JJLjava/lang/String;)I

    move-result p1

    return p1
.end method

.method public getAuthorList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 292
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->authorList:Ljava/util/List;

    return-object v0
.end method

.method public getAuthors()Ljava/lang/String;
    .locals 1

    .line 288
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->authors:Ljava/lang/String;

    return-object v0
.end method

.method public getBasePath()Ljava/lang/String;
    .locals 1

    .line 256
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->basePath:Ljava/lang/String;

    return-object v0
.end method

.method public getCollectionTitle()Ljava/lang/String;
    .locals 1

    .line 228
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->collectionTitle:Ljava/lang/String;

    return-object v0
.end method

.method public getCopyrightOwner()Ljava/lang/String;
    .locals 1

    .line 280
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->copyrightOwner:Ljava/lang/String;

    return-object v0
.end method

.method public getCoverManifestItem()Lorg/readium/sdk/android/ManifestItem;
    .locals 1

    .line 434
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->coverManifestItem:Lorg/readium/sdk/android/ManifestItem;

    return-object v0
.end method

.method public getEditionTitle()Ljava/lang/String;
    .locals 1

    .line 232
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->editionTitle:Ljava/lang/String;

    return-object v0
.end method

.method public getExpandedTitle()Ljava/lang/String;
    .locals 1

    .line 236
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->expandedTitle:Ljava/lang/String;

    return-object v0
.end method

.method public getFullTitle()Ljava/lang/String;
    .locals 1

    .line 240
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->fullTitle:Ljava/lang/String;

    return-object v0
.end method

.method public getInputStream(Ljava/lang/String;IZ)Ljava/io/InputStream;
    .locals 8

    .line 467
    iget-wide v1, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    iget-object v0, p0, Lorg/readium/sdk/android/Package;->container:Lorg/readium/sdk/android/Container;

    invoke-virtual {v0}, Lorg/readium/sdk/android/Container;->getNativePtr()J

    move-result-wide v3

    move-object v0, p0

    move-object v5, p1

    move v6, p2

    move v7, p3

    invoke-direct/range {v0 .. v7}, Lorg/readium/sdk/android/Package;->nativeInputStreamForRelativePath(JJLjava/lang/String;IZ)Ljava/io/InputStream;

    move-result-object p1

    return-object p1
.end method

.method public getInputStream(Ljava/lang/String;Z)Ljava/io/InputStream;
    .locals 1

    const/4 v0, 0x0

    .line 448
    invoke-virtual {p0, p1, v0, p2}, Lorg/readium/sdk/android/Package;->getInputStream(Ljava/lang/String;IZ)Ljava/io/InputStream;

    move-result-object p1

    return-object p1
.end method

.method public getIsbn()Ljava/lang/String;
    .locals 1

    .line 268
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->isbn:Ljava/lang/String;

    return-object v0
.end method

.method public getLanguage()Ljava/lang/String;
    .locals 1

    .line 276
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->language:Ljava/lang/String;

    return-object v0
.end method

.method public getListOfFigures()Lorg/readium/sdk/android/components/navigation/NavigationTable;
    .locals 2

    .line 361
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->listOfFigures:Lorg/readium/sdk/android/components/navigation/NavigationTable;

    if-nez v0, :cond_0

    .line 362
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/Package;->nativeGetListOfFigures(J)Lorg/readium/sdk/android/components/navigation/NavigationTable;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->listOfFigures:Lorg/readium/sdk/android/components/navigation/NavigationTable;

    .line 363
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "listOfFigures: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/readium/sdk/android/Package;->listOfFigures:Lorg/readium/sdk/android/components/navigation/NavigationTable;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Package"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 365
    :cond_0
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->listOfFigures:Lorg/readium/sdk/android/components/navigation/NavigationTable;

    return-object v0
.end method

.method public getListOfIllustrations()Lorg/readium/sdk/android/components/navigation/NavigationTable;
    .locals 2

    .line 378
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->listOfIllustrations:Lorg/readium/sdk/android/components/navigation/NavigationTable;

    if-nez v0, :cond_0

    .line 379
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/Package;->nativeGetListOfIllustrations(J)Lorg/readium/sdk/android/components/navigation/NavigationTable;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->listOfIllustrations:Lorg/readium/sdk/android/components/navigation/NavigationTable;

    .line 380
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "listOfIllustrations: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/readium/sdk/android/Package;->listOfIllustrations:Lorg/readium/sdk/android/components/navigation/NavigationTable;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Package"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 382
    :cond_0
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->listOfIllustrations:Lorg/readium/sdk/android/components/navigation/NavigationTable;

    return-object v0
.end method

.method public getListOfLandmarks()Lorg/readium/sdk/android/components/navigation/NavigationTable;
    .locals 2

    .line 370
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->listOfLandmarks:Lorg/readium/sdk/android/components/navigation/NavigationTable;

    if-nez v0, :cond_0

    .line 371
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/Package;->nativeGetListOfLandmarks(J)Lorg/readium/sdk/android/components/navigation/NavigationTable;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->listOfLandmarks:Lorg/readium/sdk/android/components/navigation/NavigationTable;

    .line 372
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "listOfLandmarks: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/readium/sdk/android/Package;->listOfLandmarks:Lorg/readium/sdk/android/components/navigation/NavigationTable;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Package"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 374
    :cond_0
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->listOfLandmarks:Lorg/readium/sdk/android/components/navigation/NavigationTable;

    return-object v0
.end method

.method public getListOfTables()Lorg/readium/sdk/android/components/navigation/NavigationTable;
    .locals 2

    .line 386
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->listOfTables:Lorg/readium/sdk/android/components/navigation/NavigationTable;

    if-nez v0, :cond_0

    .line 387
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/Package;->nativeGetListOfTables(J)Lorg/readium/sdk/android/components/navigation/NavigationTable;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->listOfTables:Lorg/readium/sdk/android/components/navigation/NavigationTable;

    .line 388
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "listOfTables: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/readium/sdk/android/Package;->listOfTables:Lorg/readium/sdk/android/components/navigation/NavigationTable;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Package"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 390
    :cond_0
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->listOfTables:Lorg/readium/sdk/android/components/navigation/NavigationTable;

    return-object v0
.end method

.method public getManifestItem(Ljava/lang/String;)Lorg/readium/sdk/android/ManifestItem;
    .locals 3

    .line 422
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->manifestTable:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/readium/sdk/android/ManifestItem;

    .line 423
    invoke-virtual {v1}, Lorg/readium/sdk/android/ManifestItem;->getHref()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public getModificationDate()Ljava/lang/String;
    .locals 1

    .line 296
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->modificationDate:Ljava/lang/String;

    return-object v0
.end method

.method public getNativePtr()J
    .locals 2

    .line 212
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    return-wide v0
.end method

.method public getPackageID()Ljava/lang/String;
    .locals 1

    .line 252
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->packageID:Ljava/lang/String;

    return-object v0
.end method

.method public getPageCount()I
    .locals 2

    .line 325
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->spineItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/readium/sdk/android/SpineItem;

    invoke-virtual {v0}, Lorg/readium/sdk/android/SpineItem;->getEndPage()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public getPageList()Lorg/readium/sdk/android/components/navigation/NavigationTable;
    .locals 2

    .line 394
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->pageList:Lorg/readium/sdk/android/components/navigation/NavigationTable;

    if-nez v0, :cond_0

    .line 395
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/Package;->nativeGetPageList(J)Lorg/readium/sdk/android/components/navigation/NavigationTable;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->pageList:Lorg/readium/sdk/android/components/navigation/NavigationTable;

    .line 396
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "pageList: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/readium/sdk/android/Package;->pageList:Lorg/readium/sdk/android/components/navigation/NavigationTable;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Package"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 398
    :cond_0
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->pageList:Lorg/readium/sdk/android/components/navigation/NavigationTable;

    return-object v0
.end method

.method public getPageProgressionDirection()Ljava/lang/String;
    .locals 1

    .line 300
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->pageProgressionDirection:Ljava/lang/String;

    return-object v0
.end method

.method public getPublisher()Ljava/lang/String;
    .locals 1

    .line 272
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->publisher:Ljava/lang/String;

    return-object v0
.end method

.method public getRawInputStream(Ljava/lang/String;)Ljava/io/InputStream;
    .locals 1

    const/4 v0, 0x0

    .line 457
    invoke-virtual {p0, p1, v0}, Lorg/readium/sdk/android/Package;->getRawInputStream(Ljava/lang/String;I)Ljava/io/InputStream;

    move-result-object p1

    return-object p1
.end method

.method public getRawInputStream(Ljava/lang/String;I)Ljava/io/InputStream;
    .locals 7

    .line 476
    iget-wide v1, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    iget-object v0, p0, Lorg/readium/sdk/android/Package;->container:Lorg/readium/sdk/android/Container;

    invoke-virtual {v0}, Lorg/readium/sdk/android/Container;->getNativePtr()J

    move-result-wide v3

    move-object v0, p0

    move-object v5, p1

    move v6, p2

    invoke-direct/range {v0 .. v6}, Lorg/readium/sdk/android/Package;->nativeRawInputStreamForRelativePath(JJLjava/lang/String;I)Ljava/io/InputStream;

    move-result-object p1

    return-object p1
.end method

.method public getRenditionFlow()Ljava/lang/String;
    .locals 1

    .line 308
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->rendition_flow:Ljava/lang/String;

    return-object v0
.end method

.method public getRenditionLayout()Ljava/lang/String;
    .locals 1

    .line 304
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->rendition_layout:Ljava/lang/String;

    return-object v0
.end method

.method public getRenditionOrientation()Ljava/lang/String;
    .locals 1

    .line 312
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->rendition_orientation:Ljava/lang/String;

    return-object v0
.end method

.method public getRenditionSpread()Ljava/lang/String;
    .locals 1

    .line 316
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->rendition_spread:Ljava/lang/String;

    return-object v0
.end method

.method public getResourceAtRelativePath(Ljava/lang/String;)Lorg/readium/sdk/android/PackageResource;
    .locals 1

    .line 438
    new-instance v0, Lorg/readium/sdk/android/PackageResource;

    invoke-direct {v0, p0, p1}, Lorg/readium/sdk/android/PackageResource;-><init>(Lorg/readium/sdk/android/Package;Ljava/lang/String;)V

    return-object v0
.end method

.method public getShortTitle()Ljava/lang/String;
    .locals 1

    .line 224
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->shortTitle:Ljava/lang/String;

    return-object v0
.end method

.method public getSource()Ljava/lang/String;
    .locals 1

    .line 284
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->source:Ljava/lang/String;

    return-object v0
.end method

.method public getSpineItem(Ljava/lang/String;)Lorg/readium/sdk/android/SpineItem;
    .locals 3

    .line 333
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->spineItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/readium/sdk/android/SpineItem;

    .line 334
    invoke-virtual {v1}, Lorg/readium/sdk/android/SpineItem;->getIdRef()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public getSpineItemByContentUrl(Ljava/lang/String;)Lorg/readium/sdk/android/SpineItem;
    .locals 4

    .line 342
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->spineItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/readium/sdk/android/SpineItem;

    const-string v2, "%20"

    const-string v3, " "

    .line 344
    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 345
    invoke-virtual {v1}, Lorg/readium/sdk/android/SpineItem;->getHref()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public getSpineItems()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/readium/sdk/android/SpineItem;",
            ">;"
        }
    .end annotation

    .line 329
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->spineItems:Ljava/util/List;

    return-object v0
.end method

.method public getSubjects()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 320
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->subjects:Ljava/util/List;

    return-object v0
.end method

.method public getSubtitle()Ljava/lang/String;
    .locals 1

    .line 220
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->subtitle:Ljava/lang/String;

    return-object v0
.end method

.method public getTableOfContents()Lorg/readium/sdk/android/components/navigation/NavigationTable;
    .locals 2

    .line 353
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->tableOfContents:Lorg/readium/sdk/android/components/navigation/NavigationTable;

    if-nez v0, :cond_0

    .line 354
    iget-wide v0, p0, Lorg/readium/sdk/android/Package;->__nativePtr:J

    invoke-direct {p0, v0, v1}, Lorg/readium/sdk/android/Package;->nativeGetTableOfContents(J)Lorg/readium/sdk/android/components/navigation/NavigationTable;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/Package;->tableOfContents:Lorg/readium/sdk/android/components/navigation/NavigationTable;

    .line 355
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "tableOfContents: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/readium/sdk/android/Package;->tableOfContents:Lorg/readium/sdk/android/components/navigation/NavigationTable;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Package"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 357
    :cond_0
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->tableOfContents:Lorg/readium/sdk/android/components/navigation/NavigationTable;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 216
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    .line 260
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->type:Ljava/lang/String;

    return-object v0
.end method

.method public getUniqueID()Ljava/lang/String;
    .locals 1

    .line 244
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->uniqueID:Ljava/lang/String;

    return-object v0
.end method

.method public getUrlSafeUniqueID()Ljava/lang/String;
    .locals 1

    .line 248
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->urlSafeUniqueID:Ljava/lang/String;

    return-object v0
.end method

.method public getVersion()Ljava/lang/String;
    .locals 1

    .line 264
    iget-object v0, p0, Lorg/readium/sdk/android/Package;->version:Ljava/lang/String;

    return-object v0
.end method

.method public isHtml(Ljava/lang/String;)Z
    .locals 0

    .line 408
    invoke-virtual {p0, p1}, Lorg/readium/sdk/android/Package;->getManifestItem(Ljava/lang/String;)Lorg/readium/sdk/android/ManifestItem;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 410
    invoke-virtual {p1}, Lorg/readium/sdk/android/ManifestItem;->isHtml()Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public setContainer(Lorg/readium/sdk/android/Container;)V
    .locals 0

    .line 142
    iput-object p1, p0, Lorg/readium/sdk/android/Package;->container:Lorg/readium/sdk/android/Container;

    return-void
.end method

.method public setRootUrls(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 494
    iput-object p1, p0, Lorg/readium/sdk/android/Package;->_rootUrl:Ljava/lang/String;

    .line 495
    iput-object p2, p0, Lorg/readium/sdk/android/Package;->_rootUrlMO:Ljava/lang/String;

    return-void
.end method

.method public toJSON()Lorg/json/JSONObject;
    .locals 4

    .line 503
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "rootUrl"

    .line 505
    iget-object v2, p0, Lorg/readium/sdk/android/Package;->_rootUrl:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 506
    iget-object v1, p0, Lorg/readium/sdk/android/Package;->_rootUrlMO:Ljava/lang/String;

    if-eqz v1, :cond_0

    const-string v1, "rootUrlMO"

    .line 507
    iget-object v2, p0, Lorg/readium/sdk/android/Package;->_rootUrlMO:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_0
    const-string v1, "rendition_layout"

    .line 510
    iget-object v2, p0, Lorg/readium/sdk/android/Package;->rendition_layout:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "rendition_flow"

    .line 511
    iget-object v2, p0, Lorg/readium/sdk/android/Package;->rendition_flow:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "rendition_orientation"

    .line 512
    iget-object v2, p0, Lorg/readium/sdk/android/Package;->rendition_orientation:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "rendition_spread"

    .line 513
    iget-object v2, p0, Lorg/readium/sdk/android/Package;->rendition_spread:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 514
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 515
    iget-object v2, p0, Lorg/readium/sdk/android/Package;->spineItems:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/readium/sdk/android/SpineItem;

    .line 516
    invoke-virtual {v3}, Lorg/readium/sdk/android/SpineItem;->toJSON()Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    .line 518
    :cond_1
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "items"

    .line 519
    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "direction"

    .line 520
    iget-object v3, p0, Lorg/readium/sdk/android/Package;->pageProgressionDirection:Ljava/lang/String;

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "spine"

    .line 521
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 523
    new-instance v1, Lorg/json/JSONObject;

    iget-object v2, p0, Lorg/readium/sdk/android/Package;->smilDataJson:Ljava/lang/String;

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v2, "media_overlay"

    .line 524
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 528
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Package"

    invoke-static {v3, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1
    return-object v0
.end method
