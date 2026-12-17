.class public Lorg/readium/sdk/android/SpineItem;
.super Ljava/lang/Object;
.source "SpineItem.java"


# instance fields
.field private endPage:I

.field private href:Ljava/lang/String;

.field private idRef:Ljava/lang/String;

.field private linear:Z

.field private mediaOverlayId:Ljava/lang/String;

.field private mediaType:Ljava/lang/String;

.field private pageSpread:Ljava/lang/String;

.field private renditionFlow:Ljava/lang/String;

.field private renditionLayout:Ljava/lang/String;

.field private renditionOrientation:Ljava/lang/String;

.field private renditionSpread:Ljava/lang/String;

.field private startPage:I

.field private title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;II)V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Lorg/readium/sdk/android/SpineItem;->idRef:Ljava/lang/String;

    .line 46
    iput-object p2, p0, Lorg/readium/sdk/android/SpineItem;->title:Ljava/lang/String;

    .line 47
    iput-object p3, p0, Lorg/readium/sdk/android/SpineItem;->href:Ljava/lang/String;

    .line 48
    iput-object p4, p0, Lorg/readium/sdk/android/SpineItem;->mediaType:Ljava/lang/String;

    .line 49
    iput-object p5, p0, Lorg/readium/sdk/android/SpineItem;->pageSpread:Ljava/lang/String;

    .line 50
    iput-object p6, p0, Lorg/readium/sdk/android/SpineItem;->renditionLayout:Ljava/lang/String;

    .line 51
    iput-object p7, p0, Lorg/readium/sdk/android/SpineItem;->renditionFlow:Ljava/lang/String;

    .line 52
    iput-object p8, p0, Lorg/readium/sdk/android/SpineItem;->renditionOrientation:Ljava/lang/String;

    .line 53
    iput-object p9, p0, Lorg/readium/sdk/android/SpineItem;->renditionSpread:Ljava/lang/String;

    .line 54
    iput-boolean p10, p0, Lorg/readium/sdk/android/SpineItem;->linear:Z

    .line 55
    iput-object p11, p0, Lorg/readium/sdk/android/SpineItem;->mediaOverlayId:Ljava/lang/String;

    .line 56
    iput p12, p0, Lorg/readium/sdk/android/SpineItem;->startPage:I

    .line 57
    iput p13, p0, Lorg/readium/sdk/android/SpineItem;->endPage:I

    return-void
.end method


# virtual methods
.method public getEndPage()I
    .locals 1

    .line 142
    iget v0, p0, Lorg/readium/sdk/android/SpineItem;->endPage:I

    return v0
.end method

.method public getHref()Ljava/lang/String;
    .locals 1

    .line 69
    iget-object v0, p0, Lorg/readium/sdk/android/SpineItem;->href:Ljava/lang/String;

    return-object v0
.end method

.method public getIdRef()Ljava/lang/String;
    .locals 1

    .line 61
    iget-object v0, p0, Lorg/readium/sdk/android/SpineItem;->idRef:Ljava/lang/String;

    return-object v0
.end method

.method public getMediaType()Ljava/lang/String;
    .locals 1

    .line 73
    iget-object v0, p0, Lorg/readium/sdk/android/SpineItem;->mediaType:Ljava/lang/String;

    return-object v0
.end method

.method public getPageSpread()Ljava/lang/String;
    .locals 1

    .line 77
    iget-object v0, p0, Lorg/readium/sdk/android/SpineItem;->pageSpread:Ljava/lang/String;

    return-object v0
.end method

.method public getRenditionFlow(Lorg/readium/sdk/android/Package;)Ljava/lang/String;
    .locals 2

    .line 89
    iget-object v0, p0, Lorg/readium/sdk/android/SpineItem;->renditionFlow:Ljava/lang/String;

    if-eqz p1, :cond_1

    if-eqz v0, :cond_0

    .line 90
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    .line 91
    :cond_0
    invoke-virtual {p1}, Lorg/readium/sdk/android/Package;->getRenditionFlow()Ljava/lang/String;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method public getRenditionLayout(Lorg/readium/sdk/android/Package;)Ljava/lang/String;
    .locals 2

    .line 81
    iget-object v0, p0, Lorg/readium/sdk/android/SpineItem;->renditionLayout:Ljava/lang/String;

    if-eqz p1, :cond_1

    if-eqz v0, :cond_0

    .line 82
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    .line 83
    :cond_0
    invoke-virtual {p1}, Lorg/readium/sdk/android/Package;->getRenditionLayout()Ljava/lang/String;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method public getRenditionOrientation(Lorg/readium/sdk/android/Package;)Ljava/lang/String;
    .locals 2

    .line 97
    iget-object v0, p0, Lorg/readium/sdk/android/SpineItem;->renditionOrientation:Ljava/lang/String;

    if-eqz p1, :cond_1

    if-eqz v0, :cond_0

    .line 98
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    .line 99
    :cond_0
    invoke-virtual {p1}, Lorg/readium/sdk/android/Package;->getRenditionOrientation()Ljava/lang/String;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method public getRenditionSpread(Lorg/readium/sdk/android/Package;)Ljava/lang/String;
    .locals 2

    .line 105
    iget-object v0, p0, Lorg/readium/sdk/android/SpineItem;->renditionSpread:Ljava/lang/String;

    if-eqz p1, :cond_1

    if-eqz v0, :cond_0

    .line 106
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    .line 107
    :cond_0
    invoke-virtual {p1}, Lorg/readium/sdk/android/Package;->getRenditionSpread()Ljava/lang/String;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method public getStartPage()I
    .locals 1

    .line 138
    iget v0, p0, Lorg/readium/sdk/android/SpineItem;->startPage:I

    return v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 65
    iget-object v0, p0, Lorg/readium/sdk/android/SpineItem;->title:Ljava/lang/String;

    return-object v0
.end method

.method public isFixedLayout(Lorg/readium/sdk/android/Package;)Z
    .locals 1

    .line 117
    invoke-virtual {p0, p1}, Lorg/readium/sdk/android/SpineItem;->getRenditionLayout(Lorg/readium/sdk/android/Package;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "pre-paginated"

    .line 118
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public isLinear()Z
    .locals 1

    .line 113
    iget-boolean v0, p0, Lorg/readium/sdk/android/SpineItem;->linear:Z

    return v0
.end method

.method public toJSON()Lorg/json/JSONObject;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 122
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iget-object v1, p0, Lorg/readium/sdk/android/SpineItem;->href:Ljava/lang/String;

    const-string v2, "href"

    .line 123
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    iget-object v1, p0, Lorg/readium/sdk/android/SpineItem;->mediaType:Ljava/lang/String;

    const-string v2, "media_type"

    .line 124
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    iget-object v1, p0, Lorg/readium/sdk/android/SpineItem;->pageSpread:Ljava/lang/String;

    const-string v2, "page_spread"

    .line 125
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    iget-object v1, p0, Lorg/readium/sdk/android/SpineItem;->idRef:Ljava/lang/String;

    const-string v2, "idref"

    .line 126
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    iget-object v1, p0, Lorg/readium/sdk/android/SpineItem;->renditionLayout:Ljava/lang/String;

    const-string v2, "rendition_layout"

    .line 127
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    iget-object v1, p0, Lorg/readium/sdk/android/SpineItem;->renditionFlow:Ljava/lang/String;

    const-string v2, "rendition_flow"

    .line 128
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    iget-object v1, p0, Lorg/readium/sdk/android/SpineItem;->renditionOrientation:Ljava/lang/String;

    const-string v2, "rendition_orientation"

    .line 129
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    iget-object v1, p0, Lorg/readium/sdk/android/SpineItem;->renditionSpread:Ljava/lang/String;

    const-string v2, "rendition_spread"

    .line 130
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    iget-boolean v1, p0, Lorg/readium/sdk/android/SpineItem;->linear:Z

    if-eqz v1, :cond_0

    const-string v1, "yes"

    goto :goto_0

    :cond_0
    const-string v1, "no"

    :goto_0
    const-string v2, "linear"

    .line 131
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    iget-object v1, p0, Lorg/readium/sdk/android/SpineItem;->mediaOverlayId:Ljava/lang/String;

    const-string v2, "media_overlay_id"

    .line 132
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    iget v1, p0, Lorg/readium/sdk/android/SpineItem;->startPage:I

    .line 133
    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "start_page"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    iget v1, p0, Lorg/readium/sdk/android/SpineItem;->endPage:I

    .line 134
    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "end_page"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method
