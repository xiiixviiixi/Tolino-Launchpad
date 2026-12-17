.class public Lde/telekom/epub/business/beans/BeanTocEntry;
.super Ljava/lang/Object;
.source "BeanTocEntry.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = -0x47aa4b959b309713L


# instance fields
.field private tocLevel:I

.field private tocPage:D

.field private tocText:Ljava/lang/String;

.field private tocUrl:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .locals 6

    const-wide/high16 v4, -0x4010000000000000L    # -1.0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    .line 42
    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/business/beans/BeanTocEntry;-><init>(ILjava/lang/String;Ljava/lang/String;D)V

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;D)V
    .locals 2

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 21
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanTocEntry;->tocText:Ljava/lang/String;

    .line 22
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanTocEntry;->tocUrl:Ljava/lang/String;

    const/4 v0, 0x0

    .line 23
    iput v0, p0, Lde/telekom/epub/business/beans/BeanTocEntry;->tocLevel:I

    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    .line 24
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanTocEntry;->tocPage:D

    .line 60
    iput p1, p0, Lde/telekom/epub/business/beans/BeanTocEntry;->tocLevel:I

    .line 61
    iput-object p2, p0, Lde/telekom/epub/business/beans/BeanTocEntry;->tocText:Ljava/lang/String;

    .line 62
    iput-object p3, p0, Lde/telekom/epub/business/beans/BeanTocEntry;->tocUrl:Ljava/lang/String;

    .line 63
    iput-wide p4, p0, Lde/telekom/epub/business/beans/BeanTocEntry;->tocPage:D

    return-void
.end method


# virtual methods
.method public getTocLevel()I
    .locals 1

    .line 68
    iget v0, p0, Lde/telekom/epub/business/beans/BeanTocEntry;->tocLevel:I

    return v0
.end method

.method public getTocPage()D
    .locals 5

    .line 88
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanTocEntry;->tocPage:D

    const-wide/high16 v2, -0x4010000000000000L    # -1.0

    cmpl-double v4, v0, v2

    if-eqz v4, :cond_0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getTocPage(Lde/telekom/epub/dom/rmsdk/RMDocument;)D
    .locals 5

    .line 76
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanTocEntry;->tocPage:D

    const-wide/high16 v2, -0x4010000000000000L    # -1.0

    cmpl-double v4, v0, v2

    if-nez v4, :cond_0

    .line 77
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanTocEntry;->tocUrl:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lde/telekom/epub/dom/rmsdk/RMDocument;->calculatePageNumber(Ljava/lang/String;)D

    move-result-wide v0

    :cond_0
    return-wide v0
.end method

.method public getTocText()Ljava/lang/String;
    .locals 1

    .line 96
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanTocEntry;->tocText:Ljava/lang/String;

    return-object v0
.end method

.method public getTocUrl()Ljava/lang/String;
    .locals 1

    .line 101
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanTocEntry;->tocUrl:Ljava/lang/String;

    return-object v0
.end method

.method public setTocLevel(I)V
    .locals 0

    .line 106
    iput p1, p0, Lde/telekom/epub/business/beans/BeanTocEntry;->tocLevel:I

    return-void
.end method

.method public setTocPage(D)V
    .locals 0

    .line 115
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanTocEntry;->tocPage:D

    return-void
.end method

.method public setTocText(Ljava/lang/String;)V
    .locals 0

    .line 120
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanTocEntry;->tocText:Ljava/lang/String;

    return-void
.end method

.method public setTocUrl(Ljava/lang/String;)V
    .locals 0

    .line 125
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanTocEntry;->tocUrl:Ljava/lang/String;

    return-void
.end method
