.class Lde/telekom/epub/ui/manga/AniListDiscover$7;
.super Ljava/lang/Object;
.source "AniListDiscover.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/AniListDiscover;->loadCoverAsync(Ljava/lang/String;Ljava/lang/String;ILde/telekom/epub/ui/manga/AniListDiscover$CoverCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Lde/telekom/epub/ui/manga/AniListDiscover$CoverCallback;

.field final synthetic val$entry:Lorg/json/JSONObject;

.field final synthetic val$fallbackUrl:Ljava/lang/String;

.field final synthetic val$maxDim:I


# direct methods
.method constructor <init>(Lorg/json/JSONObject;ILjava/lang/String;Lde/telekom/epub/ui/manga/AniListDiscover$CoverCallback;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 195
    iput-object p1, p0, Lde/telekom/epub/ui/manga/AniListDiscover$7;->val$entry:Lorg/json/JSONObject;

    iput p2, p0, Lde/telekom/epub/ui/manga/AniListDiscover$7;->val$maxDim:I

    iput-object p3, p0, Lde/telekom/epub/ui/manga/AniListDiscover$7;->val$fallbackUrl:Ljava/lang/String;

    iput-object p4, p0, Lde/telekom/epub/ui/manga/AniListDiscover$7;->val$cb:Lde/telekom/epub/ui/manga/AniListDiscover$CoverCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 198
    nop

    .line 199
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListDiscover$7;->val$entry:Lorg/json/JSONObject;

    if-eqz v0, :cond_2b

    .line 200
    const-string v1, "cover"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    const-string v2, ""

    if-eqz v0, :cond_10

    goto :goto_16

    :cond_10
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListDiscover$7;->val$entry:Lorg/json/JSONObject;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 201
    :goto_16
    if-eqz v2, :cond_2b

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_2b

    .line 202
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListDiscover$7;->val$entry:Lorg/json/JSONObject;

    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListStore;->coverCacheFile(Lorg/json/JSONObject;)Ljava/io/File;

    move-result-object v0

    .line 203
    iget v1, p0, Lde/telekom/epub/ui/manga/AniListDiscover$7;->val$maxDim:I

    # invokes: Lde/telekom/epub/ui/manga/AniListDiscover;->decodeCached(Ljava/io/File;Ljava/lang/String;I)Landroid/graphics/Bitmap;
    invoke-static {v0, v2, v1}, Lde/telekom/epub/ui/manga/AniListDiscover;->access$100(Ljava/io/File;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_2c

    .line 206
    :cond_2b
    const/4 v0, 0x0

    :goto_2c
    if-nez v0, :cond_4c

    iget-object v1, p0, Lde/telekom/epub/ui/manga/AniListDiscover$7;->val$fallbackUrl:Ljava/lang/String;

    if-eqz v1, :cond_4c

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_4c

    .line 207
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListDiscover$7;->val$fallbackUrl:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 208
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListStore;->sourceCoverCacheFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 209
    iget v2, p0, Lde/telekom/epub/ui/manga/AniListDiscover$7;->val$maxDim:I

    # invokes: Lde/telekom/epub/ui/manga/AniListDiscover;->decodeCached(Ljava/io/File;Ljava/lang/String;I)Landroid/graphics/Bitmap;
    invoke-static {v1, v0, v2}, Lde/telekom/epub/ui/manga/AniListDiscover;->access$100(Ljava/io/File;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 211
    :cond_4c
    iget-object v1, p0, Lde/telekom/epub/ui/manga/AniListDiscover$7;->val$cb:Lde/telekom/epub/ui/manga/AniListDiscover$CoverCallback;

    if-eqz v1, :cond_53

    invoke-interface {v1, v0}, Lde/telekom/epub/ui/manga/AniListDiscover$CoverCallback;->onBitmap(Landroid/graphics/Bitmap;)V

    .line 212
    :cond_53
    return-void
.end method
