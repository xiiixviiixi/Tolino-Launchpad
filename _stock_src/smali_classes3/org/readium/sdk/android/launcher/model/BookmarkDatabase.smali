.class public Lorg/readium/sdk/android/launcher/model/BookmarkDatabase;
.super Ljava/lang/Object;
.source "BookmarkDatabase.java"


# static fields
.field private static final BOOKMARKS_KEY:Ljava/lang/String; = "bookmarks"

.field private static INSTANCE:Lorg/readium/sdk/android/launcher/model/BookmarkDatabase; = null

.field private static final TAG:Ljava/lang/String; = "BookmarkDatabase"


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/model/BookmarkDatabase;->mContext:Landroid/content/Context;

    return-void
.end method

.method public static getInstance()Lorg/readium/sdk/android/launcher/model/BookmarkDatabase;
    .locals 1

    .line 52
    sget-object v0, Lorg/readium/sdk/android/launcher/model/BookmarkDatabase;->INSTANCE:Lorg/readium/sdk/android/launcher/model/BookmarkDatabase;

    return-object v0
.end method

.method private getPreference(Ljava/lang/String;)Landroid/content/SharedPreferences;
    .locals 2

    .line 87
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/model/BookmarkDatabase;->mContext:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    return-object p1
.end method

.method public static initInstance(Landroid/content/Context;)V
    .locals 1

    .line 48
    new-instance v0, Lorg/readium/sdk/android/launcher/model/BookmarkDatabase;

    invoke-direct {v0, p0}, Lorg/readium/sdk/android/launcher/model/BookmarkDatabase;-><init>(Landroid/content/Context;)V

    sput-object v0, Lorg/readium/sdk/android/launcher/model/BookmarkDatabase;->INSTANCE:Lorg/readium/sdk/android/launcher/model/BookmarkDatabase;

    return-void
.end method


# virtual methods
.method public addBookmark(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 56
    invoke-virtual {p0, p1}, Lorg/readium/sdk/android/launcher/model/BookmarkDatabase;->getBookmarks(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 57
    new-instance v1, Lorg/readium/sdk/android/launcher/model/Bookmark;

    invoke-direct {v1, p2, p3, p4}, Lorg/readium/sdk/android/launcher/model/Bookmark;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 58
    invoke-virtual {p0, p1, v0}, Lorg/readium/sdk/android/launcher/model/BookmarkDatabase;->setBookmarks(Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method public getBookmarks(Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lorg/readium/sdk/android/launcher/model/Bookmark;",
            ">;"
        }
    .end annotation

    .line 71
    invoke-direct {p0, p1}, Lorg/readium/sdk/android/launcher/model/BookmarkDatabase;->getPreference(Ljava/lang/String;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 72
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 75
    :try_start_0
    new-instance v1, Lorg/json/JSONArray;

    const-string v2, "bookmarks"

    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v3}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 76
    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge p1, v2, :cond_0

    .line 77
    invoke-virtual {v1, p1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v2}, Lorg/readium/sdk/android/launcher/model/Bookmark;->fromJSON(Lorg/json/JSONObject;)Lorg/readium/sdk/android/launcher/model/Bookmark;

    move-result-object v2

    .line 78
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 81
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BookmarkDatabase"

    invoke-static {v2, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    return-object v0
.end method

.method public setBookmarks(Ljava/lang/String;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/readium/sdk/android/launcher/model/Bookmark;",
            ">;)V"
        }
    .end annotation

    .line 62
    invoke-direct {p0, p1}, Lorg/readium/sdk/android/launcher/model/BookmarkDatabase;->getPreference(Ljava/lang/String;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 63
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 64
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/readium/sdk/android/launcher/model/Bookmark;

    .line 65
    invoke-virtual {v1}, Lorg/readium/sdk/android/launcher/model/Bookmark;->toJSON()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    .line 67
    :cond_0
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "bookmarks"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method
