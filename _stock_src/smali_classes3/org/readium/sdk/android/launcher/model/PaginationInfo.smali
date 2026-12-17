.class public Lorg/readium/sdk/android/launcher/model/PaginationInfo;
.super Ljava/lang/Object;
.source "PaginationInfo.java"


# instance fields
.field private final isFixedLayout:Z

.field private final openPages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/readium/sdk/android/launcher/model/Page;",
            ">;"
        }
    .end annotation
.end field

.field private final pageProgressionDirection:Ljava/lang/String;

.field private final spineItemCount:I


# direct methods
.method public constructor <init>(Ljava/lang/String;ZI)V
    .locals 0

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/model/PaginationInfo;->pageProgressionDirection:Ljava/lang/String;

    .line 51
    iput-boolean p2, p0, Lorg/readium/sdk/android/launcher/model/PaginationInfo;->isFixedLayout:Z

    .line 52
    iput p3, p0, Lorg/readium/sdk/android/launcher/model/PaginationInfo;->spineItemCount:I

    .line 53
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/readium/sdk/android/launcher/model/PaginationInfo;->openPages:Ljava/util/List;

    return-void
.end method

.method public static fromJson(Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/PaginationInfo;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 73
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 74
    new-instance p0, Lorg/readium/sdk/android/launcher/model/PaginationInfo;

    const-string v1, "pageProgressionDirection"

    const-string v2, "ltr"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "isFixedLayout"

    .line 75
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    const-string v3, "spineItemCount"

    .line 76
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    invoke-direct {p0, v1, v2, v3}, Lorg/readium/sdk/android/launcher/model/PaginationInfo;-><init>(Ljava/lang/String;ZI)V

    const-string v1, "openPages"

    .line 77
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    const/4 v1, 0x0

    .line 78
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 79
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 80
    new-instance v3, Lorg/readium/sdk/android/launcher/model/Page;

    const-string v4, "spineItemPageIndex"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    const-string v5, "spineItemPageCount"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    const-string v6, "idref"

    .line 81
    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "spineItemIndex"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v3, v4, v5, v6, v2}, Lorg/readium/sdk/android/launcher/model/Page;-><init>(IILjava/lang/String;I)V

    .line 82
    iget-object v2, p0, Lorg/readium/sdk/android/launcher/model/PaginationInfo;->openPages:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object p0
.end method


# virtual methods
.method public getOpenPages()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/readium/sdk/android/launcher/model/Page;",
            ">;"
        }
    .end annotation

    .line 69
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/model/PaginationInfo;->openPages:Ljava/util/List;

    return-object v0
.end method

.method public getPageProgressionDirection()Ljava/lang/String;
    .locals 1

    .line 57
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/model/PaginationInfo;->pageProgressionDirection:Ljava/lang/String;

    return-object v0
.end method

.method public getSpineItemCount()I
    .locals 1

    .line 65
    iget v0, p0, Lorg/readium/sdk/android/launcher/model/PaginationInfo;->spineItemCount:I

    return v0
.end method

.method public isFixedLayout()Z
    .locals 1

    .line 61
    iget-boolean v0, p0, Lorg/readium/sdk/android/launcher/model/PaginationInfo;->isFixedLayout:Z

    return v0
.end method
