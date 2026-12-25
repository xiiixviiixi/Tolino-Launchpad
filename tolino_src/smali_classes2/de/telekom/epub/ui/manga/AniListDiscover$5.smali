.class Lde/telekom/epub/ui/manga/AniListDiscover$5;
.super Ljava/lang/Object;
.source "AniListDiscover.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/AniListDiscover;->enrichAsync(Ljava/util/List;Lde/telekom/epub/ui/manga/AniListDiscover$EnrichCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Lde/telekom/epub/ui/manga/AniListDiscover$EnrichCallback;

.field final synthetic val$need:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Ljava/util/ArrayList;Lde/telekom/epub/ui/manga/AniListDiscover$EnrichCallback;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 130
    iput-object p1, p0, Lde/telekom/epub/ui/manga/AniListDiscover$5;->val$need:Ljava/util/ArrayList;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/AniListDiscover$5;->val$cb:Lde/telekom/epub/ui/manga/AniListDiscover$EnrichCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .line 133
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 134
    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 135
    :goto_7
    iget-object v3, p0, Lde/telekom/epub/ui/manga/AniListDiscover$5;->val$need:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_8d

    .line 136
    iget-object v3, p0, Lde/telekom/epub/ui/manga/AniListDiscover$5;->val$need:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    add-int/lit8 v4, v2, 0x5

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 137
    sub-int v4, v3, v2

    new-array v5, v4, [Ljava/lang/String;

    .line 138
    move v6, v2

    :goto_20
    if-ge v6, v3, :cond_31

    sub-int v7, v6, v2

    iget-object v8, p0, Lde/telekom/epub/ui/manga/AniListDiscover$5;->val$need:Ljava/util/ArrayList;

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    aput-object v8, v5, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_20

    .line 140
    :cond_31
    :try_start_31
    invoke-static {v5}, Lde/telekom/epub/ui/manga/AniListClient;->searchMetaBatch([Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 141
    const/4 v6, 0x0

    :goto_36
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_6b

    if-ge v6, v4, :cond_6b

    .line 142
    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->isNull(I)Z

    move-result v7

    const/4 v8, 0x0

    if-eqz v7, :cond_4b

    .line 143
    aget-object v7, v5, v6

    invoke-static {v7, v8}, Lde/telekom/epub/ui/manga/AniListStore;->putDiscover(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    .line 144
    goto :goto_68

    .line 146
    :cond_4b
    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    .line 147
    if-nez v7, :cond_57

    .line 148
    aget-object v7, v5, v6

    invoke-static {v7, v8}, Lde/telekom/epub/ui/manga/AniListStore;->putDiscover(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    .line 149
    goto :goto_68

    .line 151
    :cond_57
    aget-object v8, v5, v6

    invoke-static {v8, v7}, Lde/telekom/epub/ui/manga/AniListStore;->putDiscover(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v7

    .line 152
    if-eqz v7, :cond_68

    .line 153
    aget-object v8, v5, v6

    invoke-static {v8}, Lde/telekom/epub/ui/manga/AniListStore;->normTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_68
    .catch Lde/telekom/epub/ui/manga/AniListClient$AniListException; {:try_start_31 .. :try_end_68} :catch_6f

    .line 141
    :cond_68
    :goto_68
    add-int/lit8 v6, v6, 0x1

    goto :goto_36

    .line 159
    :cond_6b
    nop

    .line 160
    nop

    .line 161
    move v2, v3

    goto :goto_7

    .line 156
    :catch_6f
    move-exception v1

    .line 157
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "discover enrich failed: "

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

    .line 158
    nop

    .line 162
    :cond_8d
    iget-object v1, p0, Lde/telekom/epub/ui/manga/AniListDiscover$5;->val$cb:Lde/telekom/epub/ui/manga/AniListDiscover$EnrichCallback;

    if-eqz v1, :cond_9c

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_9c

    iget-object v1, p0, Lde/telekom/epub/ui/manga/AniListDiscover$5;->val$cb:Lde/telekom/epub/ui/manga/AniListDiscover$EnrichCallback;

    invoke-interface {v1, v0}, Lde/telekom/epub/ui/manga/AniListDiscover$EnrichCallback;->onResult(Ljava/util/HashMap;)V

    .line 163
    :cond_9c
    return-void
.end method
