.class Lde/telekom/epub/ui/manga/AniListDiscover$6;
.super Ljava/lang/Object;
.source "AniListDiscover.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/AniListDiscover;->fetchOneAsync(Ljava/lang/String;Lde/telekom/epub/ui/manga/AniListDiscover$OneCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Lde/telekom/epub/ui/manga/AniListDiscover$OneCallback;

.field final synthetic val$t:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Lde/telekom/epub/ui/manga/AniListDiscover$OneCallback;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 173
    iput-object p1, p0, Lde/telekom/epub/ui/manga/AniListDiscover$6;->val$t:Ljava/lang/String;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/AniListDiscover$6;->val$cb:Lde/telekom/epub/ui/manga/AniListDiscover$OneCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 176
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListDiscover$6;->val$t:Ljava/lang/String;

    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListStore;->getDiscover(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 177
    if-eqz v0, :cond_10

    iget-object v1, p0, Lde/telekom/epub/ui/manga/AniListDiscover$6;->val$t:Ljava/lang/String;

    invoke-static {v1}, Lde/telekom/epub/ui/manga/AniListStore;->needsFetch(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3d

    .line 179
    :cond_10
    :try_start_10
    iget-object v1, p0, Lde/telekom/epub/ui/manga/AniListDiscover$6;->val$t:Ljava/lang/String;

    invoke-static {v1}, Lde/telekom/epub/ui/manga/AniListClient;->searchMeta(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 180
    iget-object v2, p0, Lde/telekom/epub/ui/manga/AniListDiscover$6;->val$t:Ljava/lang/String;

    invoke-static {v2, v1}, Lde/telekom/epub/ui/manga/AniListStore;->putDiscover(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_1c
    .catch Lde/telekom/epub/ui/manga/AniListClient$AniListException; {:try_start_10 .. :try_end_1c} :catch_20

    .line 181
    if-eqz v1, :cond_1f

    move-object v0, v1

    .line 184
    :cond_1f
    goto :goto_3d

    .line 182
    :catch_20
    move-exception v1

    .line 183
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "discover detail fetch failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Lde/telekom/epub/ui/manga/AniListClient$AniListException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TOLINO_ANILIST"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    :cond_3d
    :goto_3d
    iget-object v1, p0, Lde/telekom/epub/ui/manga/AniListDiscover$6;->val$cb:Lde/telekom/epub/ui/manga/AniListDiscover$OneCallback;

    if-eqz v1, :cond_44

    invoke-interface {v1, v0}, Lde/telekom/epub/ui/manga/AniListDiscover$OneCallback;->onResult(Lorg/json/JSONObject;)V

    .line 187
    :cond_44
    return-void
.end method
