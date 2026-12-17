.class public Lorg/readium/sdk/android/launcher/model/ViewerSettings;
.super Ljava/lang/Object;
.source "ViewerSettings.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/readium/sdk/android/launcher/model/ViewerSettings$ScrollMode;,
        Lorg/readium/sdk/android/launcher/model/ViewerSettings$SyntheticSpreadMode;
    }
.end annotation


# instance fields
.field private final fontWeight:I

.field private final letterSpace:I

.field private final mColumnGap:I

.field private final mFontSize:F

.field private final mFontType:Ljava/lang/String;

.field private final mLineHeight:F

.field private final mScrollMode:Lorg/readium/sdk/android/launcher/model/ViewerSettings$ScrollMode;

.field private final mSyntheticSpreadMode:Lorg/readium/sdk/android/launcher/model/ViewerSettings$SyntheticSpreadMode;

.field private final mTextAlign:Ljava/lang/String;

.field private final wordSpace:I


# direct methods
.method public constructor <init>(Lorg/readium/sdk/android/launcher/model/ViewerSettings$SyntheticSpreadMode;Lorg/readium/sdk/android/launcher/model/ViewerSettings$ScrollMode;FIFIIILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->mSyntheticSpreadMode:Lorg/readium/sdk/android/launcher/model/ViewerSettings$SyntheticSpreadMode;

    .line 57
    iput-object p2, p0, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->mScrollMode:Lorg/readium/sdk/android/launcher/model/ViewerSettings$ScrollMode;

    .line 58
    iput p3, p0, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->mFontSize:F

    .line 59
    iput p4, p0, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->mColumnGap:I

    .line 60
    iput p5, p0, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->mLineHeight:F

    .line 61
    iput p6, p0, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->fontWeight:I

    .line 62
    iput p7, p0, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->letterSpace:I

    .line 63
    iput p8, p0, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->wordSpace:I

    .line 64
    iput-object p9, p0, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->mFontType:Ljava/lang/String;

    .line 65
    iput-object p10, p0, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->mTextAlign:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getColumnGap()I
    .locals 1

    .line 82
    iget v0, p0, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->mColumnGap:I

    return v0
.end method

.method public getFontSize()F
    .locals 1

    .line 78
    iget v0, p0, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->mFontSize:F

    return v0
.end method

.method public getScrollMode()Lorg/readium/sdk/android/launcher/model/ViewerSettings$ScrollMode;
    .locals 1

    .line 74
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->mScrollMode:Lorg/readium/sdk/android/launcher/model/ViewerSettings$ScrollMode;

    return-object v0
.end method

.method public getSyntheticSpreadMode()Lorg/readium/sdk/android/launcher/model/ViewerSettings$SyntheticSpreadMode;
    .locals 1

    .line 70
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->mSyntheticSpreadMode:Lorg/readium/sdk/android/launcher/model/ViewerSettings$SyntheticSpreadMode;

    return-object v0
.end method

.method public toJSON()Lorg/json/JSONObject;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 86
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 89
    sget-object v1, Lorg/readium/sdk/android/launcher/model/ViewerSettings$1;->$SwitchMap$org$readium$sdk$android$launcher$model$ViewerSettings$SyntheticSpreadMode:[I

    iget-object v2, p0, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->mSyntheticSpreadMode:Lorg/readium/sdk/android/launcher/model/ViewerSettings$SyntheticSpreadMode;

    invoke-virtual {v2}, Lorg/readium/sdk/android/launcher/model/ViewerSettings$SyntheticSpreadMode;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const-string v2, "auto"

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    const-string v6, ""

    if-eq v1, v5, :cond_2

    if-eq v1, v4, :cond_1

    if-eq v1, v3, :cond_0

    move-object v1, v6

    goto :goto_0

    :cond_0
    const-string v1, "single"

    goto :goto_0

    :cond_1
    const-string v1, "double"

    goto :goto_0

    :cond_2
    move-object v1, v2

    :goto_0
    const-string v7, "syntheticSpread"

    .line 100
    invoke-virtual {v0, v7, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 103
    sget-object v1, Lorg/readium/sdk/android/launcher/model/ViewerSettings$1;->$SwitchMap$org$readium$sdk$android$launcher$model$ViewerSettings$ScrollMode:[I

    iget-object v7, p0, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->mScrollMode:Lorg/readium/sdk/android/launcher/model/ViewerSettings$ScrollMode;

    invoke-virtual {v7}, Lorg/readium/sdk/android/launcher/model/ViewerSettings$ScrollMode;->ordinal()I

    move-result v7

    aget v1, v1, v7

    if-eq v1, v5, :cond_5

    if-eq v1, v4, :cond_4

    if-eq v1, v3, :cond_3

    move-object v2, v6

    goto :goto_1

    :cond_3
    const-string v2, "scroll-continuous"

    goto :goto_1

    :cond_4
    const-string v2, "scroll-doc"

    :cond_5
    :goto_1
    const-string v1, "scroll"

    .line 115
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 117
    iget v1, p0, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->mFontSize:F

    float-to-double v1, v1

    const-string v3, "fontSize"

    invoke-virtual {v0, v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 118
    iget v1, p0, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->mColumnGap:I

    const-string v2, "columnGap"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 119
    iget v1, p0, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->mLineHeight:F

    float-to-double v1, v1

    const-string v3, "lineHeight"

    invoke-virtual {v0, v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 120
    iget v1, p0, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->fontWeight:I

    const-string v2, "fontWeight"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 121
    iget v1, p0, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->letterSpace:I

    const-string v2, "letterSpace"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 122
    iget v1, p0, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->wordSpace:I

    const-string v2, "wordSpace"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 123
    iget-object v1, p0, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->mFontType:Ljava/lang/String;

    const-string v2, "fontType"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 124
    iget-object v1, p0, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->mTextAlign:Ljava/lang/String;

    const-string v2, "textAlign"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 130
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ViewerSettings{mSyntheticSpreadMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->mSyntheticSpreadMode:Lorg/readium/sdk/android/launcher/model/ViewerSettings$SyntheticSpreadMode;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mScrollMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->mScrollMode:Lorg/readium/sdk/android/launcher/model/ViewerSettings$ScrollMode;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mFontSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->mFontSize:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", mColumnGap="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->mColumnGap:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mLineHeight="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->mLineHeight:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", fontWeight="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->fontWeight:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", letterSpace="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->letterSpace:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", wordSpace="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->wordSpace:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mFontType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->mFontType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mTextAlign="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->mTextAlign:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
