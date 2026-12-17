.class public Lorg/readium/sdk/android/launcher/model/OpenPageRequest;
.super Ljava/lang/Object;
.source "OpenPageRequest.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;
    }
.end annotation


# instance fields
.field private final contentRefUrl:Ljava/lang/String;

.field private final elementCfi:Ljava/lang/String;

.field private final elementId:Ljava/lang/String;

.field private final idref:Ljava/lang/String;

.field private final sourceFileHref:Ljava/lang/String;

.field private final spineItemPageIndex:Ljava/lang/Integer;


# direct methods
.method private constructor <init>(Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;)V
    .locals 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    invoke-static {p1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->access$000(Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->idref:Ljava/lang/String;

    .line 40
    invoke-static {p1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->access$100(Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->spineItemPageIndex:Ljava/lang/Integer;

    .line 41
    invoke-static {p1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->access$200(Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->elementCfi:Ljava/lang/String;

    .line 42
    invoke-static {p1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->access$300(Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->contentRefUrl:Ljava/lang/String;

    .line 43
    invoke-static {p1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->access$400(Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->sourceFileHref:Ljava/lang/String;

    .line 44
    invoke-static {p1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->access$500(Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->elementId:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;Lorg/readium/sdk/android/launcher/model/OpenPageRequest$1;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;-><init>(Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;)V

    return-void
.end method

.method public static fromJSON(Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 59
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "spineItemPageIndex"

    .line 60
    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    goto :goto_0

    :cond_0
    move-object p0, v2

    .line 61
    :goto_0
    new-instance v1, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;

    invoke-direct {v1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;-><init>()V

    const-string v3, "idref"

    .line 62
    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->fromIdref(Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;

    move-result-object v1

    .line 63
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {v1, p0}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->spineItemPageIndex(I)Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;

    move-result-object p0

    const-string v1, "contentCFI"

    .line 64
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "elementCfi"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->elementCfi(Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;

    move-result-object p0

    const-string v1, "contentRefUrl"

    .line 65
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->contentRefUrl(Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;

    move-result-object p0

    const-string v1, "sourceFileHref"

    .line 66
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->sourceFileHref(Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;

    move-result-object p0

    const-string v1, "elementId"

    .line 67
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->elementId(Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;

    move-result-object p0

    .line 68
    invoke-virtual {p0}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->build()Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getContentRefUrl()Ljava/lang/String;
    .locals 1

    .line 198
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->contentRefUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getElementCfi()Ljava/lang/String;
    .locals 1

    .line 190
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->elementCfi:Ljava/lang/String;

    return-object v0
.end method

.method public getElementId()Ljava/lang/String;
    .locals 1

    .line 206
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->elementId:Ljava/lang/String;

    return-object v0
.end method

.method public getIdref()Ljava/lang/String;
    .locals 1

    .line 186
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->idref:Ljava/lang/String;

    return-object v0
.end method

.method public getSourceFileHref()Ljava/lang/String;
    .locals 1

    .line 202
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->sourceFileHref:Ljava/lang/String;

    return-object v0
.end method

.method public getSpineItemPageIndex()Ljava/lang/Integer;
    .locals 1

    .line 194
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->spineItemPageIndex:Ljava/lang/Integer;

    return-object v0
.end method

.method public toBookmarkString()Ljava/lang/String;
    .locals 3

    .line 81
    invoke-virtual {p0}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\\"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toJSON()Lorg/json/JSONObject;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 48
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 49
    iget-object v1, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->idref:Ljava/lang/String;

    const-string v2, "idref"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 50
    iget-object v1, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->spineItemPageIndex:Ljava/lang/Integer;

    const-string v2, "spineItemPageIndex"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 51
    iget-object v1, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->elementCfi:Ljava/lang/String;

    const-string v2, "elementCfi"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 52
    iget-object v1, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->contentRefUrl:Ljava/lang/String;

    const-string v2, "contentRefUrl"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 53
    iget-object v1, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->sourceFileHref:Ljava/lang/String;

    const-string v2, "sourceFileHref"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 54
    iget-object v1, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->elementId:Ljava/lang/String;

    const-string v2, "elementId"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 73
    :try_start_0
    invoke-virtual {p0}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->toJSON()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 75
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    const-string v0, "{}"

    return-object v0
.end method
