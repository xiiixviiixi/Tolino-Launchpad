.class public Lde/telekom/epub/ui/utils/DocumentFontSettings;
.super Ljava/lang/Object;
.source "DocumentFontSettings.java"


# instance fields
.field private fontLineHeightMultiplier:Lde/telekom/epub/ui/types/LineHeightMultiplier;

.field private fontSizeCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

.field private fontType:Lde/telekom/epub/ui/types/FontType;

.field private textAlignType:Lde/telekom/epub/ui/types/TextAlignType;

.field private textFrameSizeType:Lde/telekom/epub/ui/types/FrameSizeType;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDefaultSettings()Lde/telekom/epub/ui/utils/DocumentFontSettings;
    .locals 2

    .line 31
    sget-object v0, Lde/telekom/epub/ui/types/FontType;->PUBLISHERS_DEFAULT:Lde/telekom/epub/ui/types/FontType;

    .line 32
    invoke-static {v0}, Lde/telekom/epub/ui/types/FontType;->refreshFontSizeArray(Lde/telekom/epub/ui/types/FontType;)V

    .line 33
    new-instance v1, Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-direct {v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;-><init>()V

    .line 34
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->setFontType(Lde/telekom/epub/ui/types/FontType;)V

    .line 35
    sget-object v0, Lde/telekom/epub/ui/types/FrameSizeType;->NONE:Lde/telekom/epub/ui/types/FrameSizeType;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->setDocumentFrameSize(Lde/telekom/epub/ui/types/FrameSizeType;)V

    .line 36
    sget-object v0, Lde/telekom/epub/ui/types/TextAlignType;->NONE:Lde/telekom/epub/ui/types/TextAlignType;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->setTextAlignType(Lde/telekom/epub/ui/types/TextAlignType;)V

    .line 37
    sget-object v0, Lde/telekom/epub/ui/types/LineHeightMultiplier;->NONE:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->setFontLineHeightMultiplier(Lde/telekom/epub/ui/types/LineHeightMultiplier;)V

    .line 38
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefEPubReaderFontsize()I

    move-result v0

    .line 39
    invoke-static {v0}, Lde/telekom/epub/ui/types/FontSizeCategory;->getFontSizeCategoryFromPointSize(I)Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object v0

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->setFontSizeCategory(Lde/telekom/epub/ui/types/FontSizeCategory;)V

    return-object v1
.end method

.method public static getDeliverableSettings(Lde/telekom/epub/business/beans/BeanDeliverable;)Lde/telekom/epub/ui/utils/DocumentFontSettings;
    .locals 2

    .line 44
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPreferredFontType()Lde/telekom/epub/ui/types/FontType;

    move-result-object v0

    .line 45
    invoke-static {v0}, Lde/telekom/epub/ui/types/FontType;->refreshFontSizeArray(Lde/telekom/epub/ui/types/FontType;)V

    .line 46
    new-instance v1, Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-direct {v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;-><init>()V

    .line 47
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->setFontType(Lde/telekom/epub/ui/types/FontType;)V

    .line 48
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPreferredFrameSize()Lde/telekom/epub/ui/types/FrameSizeType;

    move-result-object v0

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->setDocumentFrameSize(Lde/telekom/epub/ui/types/FrameSizeType;)V

    .line 49
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPreferredLineHeightMultiplier()Lde/telekom/epub/ui/types/LineHeightMultiplier;

    move-result-object v0

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->setFontLineHeightMultiplier(Lde/telekom/epub/ui/types/LineHeightMultiplier;)V

    .line 51
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPreferredFontSize()I

    move-result v0

    .line 50
    invoke-static {v0}, Lde/telekom/epub/ui/types/FontSizeCategory;->getFontSizeCategoryFromPointSize(I)Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object v0

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->setFontSizeCategory(Lde/telekom/epub/ui/types/FontSizeCategory;)V

    .line 52
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPreferredTextAlignType()Lde/telekom/epub/ui/types/TextAlignType;

    move-result-object p0

    invoke-virtual {v1, p0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->setTextAlignType(Lde/telekom/epub/ui/types/TextAlignType;)V

    return-object v1
.end method


# virtual methods
.method public clone()Lde/telekom/epub/ui/utils/DocumentFontSettings;
    .locals 2

    .line 82
    new-instance v0, Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-direct {v0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;-><init>()V

    .line 83
    iget-object v1, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->textFrameSizeType:Lde/telekom/epub/ui/types/FrameSizeType;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->setDocumentFrameSize(Lde/telekom/epub/ui/types/FrameSizeType;)V

    .line 84
    iget-object v1, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->fontLineHeightMultiplier:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->setFontLineHeightMultiplier(Lde/telekom/epub/ui/types/LineHeightMultiplier;)V

    .line 85
    iget-object v1, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->fontSizeCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->setFontSizeCategory(Lde/telekom/epub/ui/types/FontSizeCategory;)V

    .line 86
    iget-object v1, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->fontType:Lde/telekom/epub/ui/types/FontType;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->setFontType(Lde/telekom/epub/ui/types/FontType;)V

    .line 87
    iget-object v1, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->textAlignType:Lde/telekom/epub/ui/types/TextAlignType;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->setTextAlignType(Lde/telekom/epub/ui/types/TextAlignType;)V

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 22
    invoke-virtual {p0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->clone()Lde/telekom/epub/ui/utils/DocumentFontSettings;

    move-result-object v0

    return-object v0
.end method

.method public equals(Lde/telekom/epub/ui/utils/DocumentFontSettings;)Z
    .locals 3

    .line 93
    iget-object v0, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->fontType:Lde/telekom/epub/ui/types/FontType;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontType()Lde/telekom/epub/ui/types/FontType;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return v1

    .line 95
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->fontSizeCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    invoke-virtual {p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontSizeCategory()Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object v2

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/types/FontSizeCategory;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 97
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->textFrameSizeType:Lde/telekom/epub/ui/types/FrameSizeType;

    invoke-virtual {p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFrameSizeType()Lde/telekom/epub/ui/types/FrameSizeType;

    move-result-object v2

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/types/FrameSizeType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    return v1

    .line 99
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->fontLineHeightMultiplier:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    invoke-virtual {p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontLineHeightMultiplier()Lde/telekom/epub/ui/types/LineHeightMultiplier;

    move-result-object v2

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/types/LineHeightMultiplier;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    return v1

    .line 101
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->textAlignType:Lde/telekom/epub/ui/types/TextAlignType;

    invoke-virtual {p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getTextAlignType()Lde/telekom/epub/ui/types/TextAlignType;

    move-result-object p1

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/types/TextAlignType;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    return v1

    :cond_4
    const/4 p1, 0x1

    return p1
.end method

.method public getFontLineHeightMultiplier()Lde/telekom/epub/ui/types/LineHeightMultiplier;
    .locals 1

    .line 109
    iget-object v0, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->fontLineHeightMultiplier:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    return-object v0
.end method

.method public getFontSizeCategory()Lde/telekom/epub/ui/types/FontSizeCategory;
    .locals 1

    .line 114
    iget-object v0, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->fontSizeCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    return-object v0
.end method

.method public getFontType()Lde/telekom/epub/ui/types/FontType;
    .locals 1

    .line 119
    iget-object v0, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->fontType:Lde/telekom/epub/ui/types/FontType;

    return-object v0
.end method

.method public getFrameSizeType()Lde/telekom/epub/ui/types/FrameSizeType;
    .locals 1

    .line 124
    iget-object v0, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->textFrameSizeType:Lde/telekom/epub/ui/types/FrameSizeType;

    return-object v0
.end method

.method public getTextAlignType()Lde/telekom/epub/ui/types/TextAlignType;
    .locals 1

    .line 129
    iget-object v0, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->textAlignType:Lde/telekom/epub/ui/types/TextAlignType;

    return-object v0
.end method

.method public isDefault()Z
    .locals 3

    .line 139
    iget-object v0, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->fontType:Lde/telekom/epub/ui/types/FontType;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sget-object v0, Lde/telekom/epub/ui/types/FontType;->PUBLISHERS_DEFAULT:Lde/telekom/epub/ui/types/FontType;

    iget-object v2, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->fontType:Lde/telekom/epub/ui/types/FontType;

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return v1

    .line 143
    :cond_0
    sget-object v0, Lde/telekom/epub/ui/types/LineHeightMultiplier;->NONE:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    iget-object v2, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->fontLineHeightMultiplier:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/types/LineHeightMultiplier;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 145
    :cond_1
    sget-object v0, Lde/telekom/epub/ui/types/TextAlignType;->NONE:Lde/telekom/epub/ui/types/TextAlignType;

    iget-object v2, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->textAlignType:Lde/telekom/epub/ui/types/TextAlignType;

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/types/TextAlignType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    return v1

    .line 147
    :cond_2
    sget-object v0, Lde/telekom/epub/ui/types/FrameSizeType;->NONE:Lde/telekom/epub/ui/types/FrameSizeType;

    iget-object v2, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->textFrameSizeType:Lde/telekom/epub/ui/types/FrameSizeType;

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/types/FrameSizeType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    return v1

    :cond_3
    const/4 v0, 0x1

    return v0
.end method

.method public isPublisherDefault()Z
    .locals 3

    .line 161
    invoke-virtual {p0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getTextAlignType()Lde/telekom/epub/ui/types/TextAlignType;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/ui/types/TextAlignType;->NONE:Lde/telekom/epub/ui/types/TextAlignType;

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return v2

    .line 164
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFrameSizeType()Lde/telekom/epub/ui/types/FrameSizeType;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/ui/types/FrameSizeType;->NONE:Lde/telekom/epub/ui/types/FrameSizeType;

    if-eq v0, v1, :cond_1

    return v2

    .line 167
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontLineHeightMultiplier()Lde/telekom/epub/ui/types/LineHeightMultiplier;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/ui/types/LineHeightMultiplier;->NONE:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    if-eq v0, v1, :cond_2

    return v2

    .line 170
    :cond_2
    invoke-virtual {p0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontType()Lde/telekom/epub/ui/types/FontType;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/ui/types/FontType;->PUBLISHERS_DEFAULT:Lde/telekom/epub/ui/types/FontType;

    if-eq v0, v1, :cond_3

    return v2

    :cond_3
    const/4 v0, 0x1

    return v0
.end method

.method public setDocumentFrameSize(Lde/telekom/epub/ui/types/FrameSizeType;)V
    .locals 0

    .line 180
    iput-object p1, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->textFrameSizeType:Lde/telekom/epub/ui/types/FrameSizeType;

    return-void
.end method

.method public setFontLineHeightMultiplier(Lde/telekom/epub/ui/types/LineHeightMultiplier;)V
    .locals 0

    .line 185
    iput-object p1, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->fontLineHeightMultiplier:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    return-void
.end method

.method public setFontSizeCategory(Lde/telekom/epub/ui/types/FontSizeCategory;)V
    .locals 0

    .line 190
    iput-object p1, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->fontSizeCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    return-void
.end method

.method public setFontType(Lde/telekom/epub/ui/types/FontType;)V
    .locals 0

    .line 195
    iput-object p1, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->fontType:Lde/telekom/epub/ui/types/FontType;

    return-void
.end method

.method public setTextAlignType(Lde/telekom/epub/ui/types/TextAlignType;)V
    .locals 0

    .line 200
    iput-object p1, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->textAlignType:Lde/telekom/epub/ui/types/TextAlignType;

    return-void
.end method

.method public toCss()Ljava/lang/String;
    .locals 5

    .line 205
    invoke-static {}, Lde/telekom/epub/ui/utils/CssManager;->getInstance()Lde/telekom/epub/ui/utils/CssManager;

    move-result-object v0

    .line 206
    iget-object v1, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->fontType:Lde/telekom/epub/ui/types/FontType;

    iget-object v2, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->fontSizeCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    iget-object v3, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->fontLineHeightMultiplier:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    iget-object v4, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->textAlignType:Lde/telekom/epub/ui/types/TextAlignType;

    invoke-virtual {v0, v1, v2, v3, v4}, Lde/telekom/epub/ui/utils/CssManager;->getCss(Lde/telekom/epub/ui/types/FontType;Lde/telekom/epub/ui/types/FontSizeCategory;Lde/telekom/epub/ui/types/LineHeightMultiplier;Lde/telekom/epub/ui/types/TextAlignType;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 64
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " ->fontType: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->fontType:Lde/telekom/epub/ui/types/FontType;

    invoke-virtual {v1}, Lde/telekom/epub/ui/types/FontType;->toShortString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 65
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ->fontType displayname: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->fontType:Lde/telekom/epub/ui/types/FontType;

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 66
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ->fontType family: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->fontType:Lde/telekom/epub/ui/types/FontType;

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontType;->toShortString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 67
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ->fontType regular path: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->fontType:Lde/telekom/epub/ui/types/FontType;

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontType;->getFileRegular()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 68
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ->fontType bold path: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->fontType:Lde/telekom/epub/ui/types/FontType;

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontType;->getFileBold()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 69
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ->fontType italic path: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->fontType:Lde/telekom/epub/ui/types/FontType;

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontType;->getFileItalic()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 70
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ->fontType bolditalic path: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->fontType:Lde/telekom/epub/ui/types/FontType;

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontType;->getFileBoldItalic()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 71
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ->fontType fontsizearray: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->fontType:Lde/telekom/epub/ui/types/FontType;

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontType;->getFontSizeArray()[I

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 72
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ->fontType lineheight: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->fontType:Lde/telekom/epub/ui/types/FontType;

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontType;->getLineHeightArray()[I

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 73
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ->fontSizeCategory: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->fontSizeCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontSizeCategory;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 74
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ->fontLineHeightMultiplier: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->fontLineHeightMultiplier:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/LineHeightMultiplier;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 75
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ->textAlignType: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->textAlignType:Lde/telekom/epub/ui/types/TextAlignType;

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/TextAlignType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 76
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ->textFrameSizeType: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lde/telekom/epub/ui/utils/DocumentFontSettings;->textFrameSizeType:Lde/telekom/epub/ui/types/FrameSizeType;

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FrameSizeType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
