.class public Lorg/readium/sdk/android/launcher/model/Bookmark;
.super Ljava/lang/Object;
.source "Bookmark.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "Bookmark"


# instance fields
.field private final mContentCfi:Ljava/lang/String;

.field private final mIdref:Ljava/lang/String;

.field private final mTitle:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/model/Bookmark;->mTitle:Ljava/lang/String;

    .line 40
    iput-object p2, p0, Lorg/readium/sdk/android/launcher/model/Bookmark;->mIdref:Ljava/lang/String;

    .line 41
    iput-object p3, p0, Lorg/readium/sdk/android/launcher/model/Bookmark;->mContentCfi:Ljava/lang/String;

    return-void
.end method

.method public static fromJSON(Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/Bookmark;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 69
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lorg/readium/sdk/android/launcher/model/Bookmark;->fromJSON(Lorg/json/JSONObject;)Lorg/readium/sdk/android/launcher/model/Bookmark;

    move-result-object p0

    return-object p0
.end method

.method public static fromJSON(Lorg/json/JSONObject;)Lorg/readium/sdk/android/launcher/model/Bookmark;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 73
    new-instance v0, Lorg/readium/sdk/android/launcher/model/Bookmark;

    const-string v1, "title"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "idref"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "contentCFI"

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, v2, p0}, Lorg/readium/sdk/android/launcher/model/Bookmark;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public getContentCfi()Ljava/lang/String;
    .locals 1

    .line 53
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/model/Bookmark;->mContentCfi:Ljava/lang/String;

    return-object v0
.end method

.method public getIdref()Ljava/lang/String;
    .locals 1

    .line 49
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/model/Bookmark;->mIdref:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 45
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/model/Bookmark;->mTitle:Ljava/lang/String;

    return-object v0
.end method

.method public toJSON()Lorg/json/JSONObject;
    .locals 4

    .line 57
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "title"

    .line 59
    iget-object v2, p0, Lorg/readium/sdk/android/launcher/model/Bookmark;->mTitle:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "idref"

    .line 60
    iget-object v2, p0, Lorg/readium/sdk/android/launcher/model/Bookmark;->mIdref:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "contentCFI"

    .line 61
    iget-object v2, p0, Lorg/readium/sdk/android/launcher/model/Bookmark;->mContentCfi:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 63
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Bookmark"

    invoke-static {v3, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-object v0
.end method
