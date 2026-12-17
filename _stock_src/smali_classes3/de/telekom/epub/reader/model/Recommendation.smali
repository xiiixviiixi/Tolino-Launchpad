.class public Lde/telekom/epub/reader/model/Recommendation;
.super Ljava/lang/Object;
.source "Recommendation.java"


# instance fields
.field private author:Ljava/lang/String;

.field private imgUri:Ljava/lang/String;

.field private link:Ljava/lang/String;

.field private title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Lde/telekom/epub/reader/model/Recommendation;->author:Ljava/lang/String;

    .line 16
    iput-object p2, p0, Lde/telekom/epub/reader/model/Recommendation;->title:Ljava/lang/String;

    .line 17
    iput-object p3, p0, Lde/telekom/epub/reader/model/Recommendation;->link:Ljava/lang/String;

    .line 18
    iput-object p4, p0, Lde/telekom/epub/reader/model/Recommendation;->imgUri:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getAuthor()Ljava/lang/String;
    .locals 1

    .line 31
    iget-object v0, p0, Lde/telekom/epub/reader/model/Recommendation;->author:Ljava/lang/String;

    return-object v0
.end method

.method public getCoverAsBitmap()Landroid/graphics/Bitmap;
    .locals 3

    .line 23
    :try_start_0
    invoke-static {}, Lde/telekom/epub/persistence/BitmapManager;->getInstance()Lde/telekom/epub/persistence/BitmapManager;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/model/Recommendation;->imgUri:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/persistence/BitmapManager;->getBitmap(Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 25
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method

.method public getImgUri()Ljava/lang/String;
    .locals 1

    .line 55
    iget-object v0, p0, Lde/telekom/epub/reader/model/Recommendation;->imgUri:Ljava/lang/String;

    return-object v0
.end method

.method public getLink()Ljava/lang/String;
    .locals 1

    .line 47
    iget-object v0, p0, Lde/telekom/epub/reader/model/Recommendation;->link:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 39
    iget-object v0, p0, Lde/telekom/epub/reader/model/Recommendation;->title:Ljava/lang/String;

    return-object v0
.end method

.method public setAuthor(Ljava/lang/String;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lde/telekom/epub/reader/model/Recommendation;->author:Ljava/lang/String;

    return-void
.end method

.method public setImgUri(Ljava/lang/String;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lde/telekom/epub/reader/model/Recommendation;->imgUri:Ljava/lang/String;

    return-void
.end method

.method public setLink(Ljava/lang/String;)V
    .locals 0

    .line 51
    iput-object p1, p0, Lde/telekom/epub/reader/model/Recommendation;->link:Ljava/lang/String;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lde/telekom/epub/reader/model/Recommendation;->title:Ljava/lang/String;

    return-void
.end method
