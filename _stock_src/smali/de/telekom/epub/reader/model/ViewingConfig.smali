.class public Lde/telekom/epub/reader/model/ViewingConfig;
.super Ljava/lang/Object;
.source "ViewingConfig.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field public bookId:Ljava/lang/Integer;

.field public columnGap:I

.field public fontSize:F

.field public fontType:Ljava/lang/String;

.field public fontWeight:I

.field public id:I

.field public letterSpace:I

.field public lineHeight:F

.field public orientation:I

.field public pageMargin:I

.field public textAlign:Ljava/lang/String;

.field public wordSpace:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/reader/model/ViewingConfig;)V
    .locals 1

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iget v0, p1, Lde/telekom/epub/reader/model/ViewingConfig;->id:I

    iput v0, p0, Lde/telekom/epub/reader/model/ViewingConfig;->id:I

    .line 59
    iget-object v0, p1, Lde/telekom/epub/reader/model/ViewingConfig;->bookId:Ljava/lang/Integer;

    iput-object v0, p0, Lde/telekom/epub/reader/model/ViewingConfig;->bookId:Ljava/lang/Integer;

    .line 60
    iget-object v0, p1, Lde/telekom/epub/reader/model/ViewingConfig;->textAlign:Ljava/lang/String;

    iput-object v0, p0, Lde/telekom/epub/reader/model/ViewingConfig;->textAlign:Ljava/lang/String;

    .line 61
    iget-object v0, p1, Lde/telekom/epub/reader/model/ViewingConfig;->fontType:Ljava/lang/String;

    iput-object v0, p0, Lde/telekom/epub/reader/model/ViewingConfig;->fontType:Ljava/lang/String;

    .line 62
    iget v0, p1, Lde/telekom/epub/reader/model/ViewingConfig;->fontSize:F

    iput v0, p0, Lde/telekom/epub/reader/model/ViewingConfig;->fontSize:F

    .line 63
    iget v0, p1, Lde/telekom/epub/reader/model/ViewingConfig;->lineHeight:F

    iput v0, p0, Lde/telekom/epub/reader/model/ViewingConfig;->lineHeight:F

    .line 64
    iget v0, p1, Lde/telekom/epub/reader/model/ViewingConfig;->fontWeight:I

    iput v0, p0, Lde/telekom/epub/reader/model/ViewingConfig;->fontWeight:I

    .line 65
    iget v0, p1, Lde/telekom/epub/reader/model/ViewingConfig;->letterSpace:I

    iput v0, p0, Lde/telekom/epub/reader/model/ViewingConfig;->letterSpace:I

    .line 66
    iget v0, p1, Lde/telekom/epub/reader/model/ViewingConfig;->wordSpace:I

    iput v0, p0, Lde/telekom/epub/reader/model/ViewingConfig;->wordSpace:I

    .line 67
    iget v0, p1, Lde/telekom/epub/reader/model/ViewingConfig;->columnGap:I

    iput v0, p0, Lde/telekom/epub/reader/model/ViewingConfig;->columnGap:I

    .line 68
    iget v0, p1, Lde/telekom/epub/reader/model/ViewingConfig;->orientation:I

    iput v0, p0, Lde/telekom/epub/reader/model/ViewingConfig;->orientation:I

    .line 69
    iget p1, p1, Lde/telekom/epub/reader/model/ViewingConfig;->pageMargin:I

    iput p1, p0, Lde/telekom/epub/reader/model/ViewingConfig;->pageMargin:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;FFIIIIII)V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, Lde/telekom/epub/reader/model/ViewingConfig;->textAlign:Ljava/lang/String;

    .line 45
    iput-object p2, p0, Lde/telekom/epub/reader/model/ViewingConfig;->fontType:Ljava/lang/String;

    .line 46
    iput p3, p0, Lde/telekom/epub/reader/model/ViewingConfig;->fontSize:F

    .line 47
    iput p4, p0, Lde/telekom/epub/reader/model/ViewingConfig;->lineHeight:F

    .line 48
    iput p5, p0, Lde/telekom/epub/reader/model/ViewingConfig;->fontWeight:I

    .line 49
    iput p6, p0, Lde/telekom/epub/reader/model/ViewingConfig;->letterSpace:I

    .line 50
    iput p7, p0, Lde/telekom/epub/reader/model/ViewingConfig;->wordSpace:I

    .line 51
    iput p8, p0, Lde/telekom/epub/reader/model/ViewingConfig;->columnGap:I

    .line 52
    iput p9, p0, Lde/telekom/epub/reader/model/ViewingConfig;->pageMargin:I

    .line 53
    iput p10, p0, Lde/telekom/epub/reader/model/ViewingConfig;->orientation:I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 85
    instance-of v0, p1, Lde/telekom/epub/reader/model/ViewingConfig;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 86
    check-cast p1, Lde/telekom/epub/reader/model/ViewingConfig;

    .line 87
    iget-object v0, p1, Lde/telekom/epub/reader/model/ViewingConfig;->textAlign:Ljava/lang/String;

    iget-object v2, p0, Lde/telekom/epub/reader/model/ViewingConfig;->textAlign:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p1, Lde/telekom/epub/reader/model/ViewingConfig;->fontType:Ljava/lang/String;

    iget-object v2, p0, Lde/telekom/epub/reader/model/ViewingConfig;->fontType:Ljava/lang/String;

    .line 88
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p1, Lde/telekom/epub/reader/model/ViewingConfig;->fontSize:F

    iget v2, p0, Lde/telekom/epub/reader/model/ViewingConfig;->fontSize:F

    cmpl-float v0, v0, v2

    if-nez v0, :cond_0

    iget v0, p1, Lde/telekom/epub/reader/model/ViewingConfig;->lineHeight:F

    iget v2, p0, Lde/telekom/epub/reader/model/ViewingConfig;->lineHeight:F

    cmpl-float v0, v0, v2

    if-nez v0, :cond_0

    iget v0, p1, Lde/telekom/epub/reader/model/ViewingConfig;->fontWeight:I

    iget v2, p0, Lde/telekom/epub/reader/model/ViewingConfig;->fontWeight:I

    if-ne v0, v2, :cond_0

    iget v0, p1, Lde/telekom/epub/reader/model/ViewingConfig;->letterSpace:I

    iget v2, p0, Lde/telekom/epub/reader/model/ViewingConfig;->letterSpace:I

    if-ne v0, v2, :cond_0

    iget v0, p1, Lde/telekom/epub/reader/model/ViewingConfig;->wordSpace:I

    iget v2, p0, Lde/telekom/epub/reader/model/ViewingConfig;->wordSpace:I

    if-ne v0, v2, :cond_0

    iget v0, p1, Lde/telekom/epub/reader/model/ViewingConfig;->columnGap:I

    iget v2, p0, Lde/telekom/epub/reader/model/ViewingConfig;->columnGap:I

    if-ne v0, v2, :cond_0

    iget v0, p1, Lde/telekom/epub/reader/model/ViewingConfig;->orientation:I

    iget v2, p0, Lde/telekom/epub/reader/model/ViewingConfig;->orientation:I

    if-ne v0, v2, :cond_0

    iget p1, p1, Lde/telekom/epub/reader/model/ViewingConfig;->pageMargin:I

    iget v0, p0, Lde/telekom/epub/reader/model/ViewingConfig;->pageMargin:I

    if-ne p1, v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public getColumnGap()I
    .locals 1

    .line 119
    iget v0, p0, Lde/telekom/epub/reader/model/ViewingConfig;->columnGap:I

    return v0
.end method

.method public getFontSize()F
    .locals 1

    .line 111
    iget v0, p0, Lde/telekom/epub/reader/model/ViewingConfig;->fontSize:F

    return v0
.end method

.method public getFontType()Ljava/lang/String;
    .locals 1

    .line 107
    iget-object v0, p0, Lde/telekom/epub/reader/model/ViewingConfig;->fontType:Ljava/lang/String;

    return-object v0
.end method

.method public getFontWeight()I
    .locals 1

    .line 127
    iget v0, p0, Lde/telekom/epub/reader/model/ViewingConfig;->fontWeight:I

    return v0
.end method

.method public getLetterSpace()I
    .locals 1

    .line 131
    iget v0, p0, Lde/telekom/epub/reader/model/ViewingConfig;->letterSpace:I

    return v0
.end method

.method public getLineHeight()F
    .locals 1

    .line 115
    iget v0, p0, Lde/telekom/epub/reader/model/ViewingConfig;->lineHeight:F

    return v0
.end method

.method public getOrientation()I
    .locals 1

    .line 123
    iget v0, p0, Lde/telekom/epub/reader/model/ViewingConfig;->orientation:I

    return v0
.end method

.method public getPageMargin()I
    .locals 1

    .line 139
    iget v0, p0, Lde/telekom/epub/reader/model/ViewingConfig;->pageMargin:I

    return v0
.end method

.method public getTextAlign()Ljava/lang/String;
    .locals 1

    .line 103
    iget-object v0, p0, Lde/telekom/epub/reader/model/ViewingConfig;->textAlign:Ljava/lang/String;

    return-object v0
.end method

.method public getWordSpace()I
    .locals 1

    .line 135
    iget v0, p0, Lde/telekom/epub/reader/model/ViewingConfig;->wordSpace:I

    return v0
.end method

.method public isDefault()Z
    .locals 1

    .line 80
    iget-object v0, p0, Lde/telekom/epub/reader/model/ViewingConfig;->bookId:Ljava/lang/Integer;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setColumnGap(I)V
    .locals 0

    .line 159
    iput p1, p0, Lde/telekom/epub/reader/model/ViewingConfig;->columnGap:I

    return-void
.end method

.method public setFontSize(F)V
    .locals 0

    .line 151
    iput p1, p0, Lde/telekom/epub/reader/model/ViewingConfig;->fontSize:F

    return-void
.end method

.method public setFontType(Ljava/lang/String;)V
    .locals 0

    .line 147
    iput-object p1, p0, Lde/telekom/epub/reader/model/ViewingConfig;->fontType:Ljava/lang/String;

    return-void
.end method

.method public setFontWeight(I)V
    .locals 0

    .line 167
    iput p1, p0, Lde/telekom/epub/reader/model/ViewingConfig;->fontWeight:I

    return-void
.end method

.method public setLetterSpace(I)V
    .locals 0

    .line 171
    iput p1, p0, Lde/telekom/epub/reader/model/ViewingConfig;->letterSpace:I

    return-void
.end method

.method public setLineHeight(F)V
    .locals 0

    .line 155
    iput p1, p0, Lde/telekom/epub/reader/model/ViewingConfig;->lineHeight:F

    return-void
.end method

.method public setOrientation(I)V
    .locals 0

    .line 163
    iput p1, p0, Lde/telekom/epub/reader/model/ViewingConfig;->orientation:I

    return-void
.end method

.method public setPageMargin(I)V
    .locals 0

    .line 179
    iput p1, p0, Lde/telekom/epub/reader/model/ViewingConfig;->pageMargin:I

    return-void
.end method

.method public setTextAlign(Ljava/lang/String;)V
    .locals 0

    .line 143
    iput-object p1, p0, Lde/telekom/epub/reader/model/ViewingConfig;->textAlign:Ljava/lang/String;

    return-void
.end method

.method public setWordSpace(I)V
    .locals 0

    .line 175
    iput p1, p0, Lde/telekom/epub/reader/model/ViewingConfig;->wordSpace:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 184
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ViewingConfig: \n textAlign: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/reader/model/ViewingConfig;->textAlign:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n fontType: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/reader/model/ViewingConfig;->fontType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n fontSize: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lde/telekom/epub/reader/model/ViewingConfig;->fontSize:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "\n lineHeight: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lde/telekom/epub/reader/model/ViewingConfig;->lineHeight:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "\n fontWeight: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lde/telekom/epub/reader/model/ViewingConfig;->fontWeight:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\n letterSpace: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lde/telekom/epub/reader/model/ViewingConfig;->letterSpace:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\n wordSpace: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lde/telekom/epub/reader/model/ViewingConfig;->wordSpace:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\n columnGap: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lde/telekom/epub/reader/model/ViewingConfig;->columnGap:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\n orientation: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lde/telekom/epub/reader/model/ViewingConfig;->orientation:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\n pageMargin: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lde/telekom/epub/reader/model/ViewingConfig;->pageMargin:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
