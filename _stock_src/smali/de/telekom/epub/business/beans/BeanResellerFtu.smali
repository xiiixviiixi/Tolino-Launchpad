.class public Lde/telekom/epub/business/beans/BeanResellerFtu;
.super Ljava/lang/Object;
.source "BeanResellerFtu.java"


# instance fields
.field private id:I
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "resellerId"
    .end annotation
.end field

.field private isBitmapRequested:Z

.field private logoBitmap:Landroid/graphics/Bitmap;

.field private logoUrl:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "resellerLogo"
    .end annotation
.end field

.field private name:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "resellerName"
    .end annotation
.end field

.field private resellerDescription:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private showPromotion:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 24
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanResellerFtu;->logoBitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    .line 25
    iput-boolean v1, p0, Lde/telekom/epub/business/beans/BeanResellerFtu;->isBitmapRequested:Z

    .line 30
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanResellerFtu;->resellerDescription:Ljava/util/List;

    const/4 v0, 0x1

    .line 35
    iput-boolean v0, p0, Lde/telekom/epub/business/beans/BeanResellerFtu;->showPromotion:Z

    return-void
.end method


# virtual methods
.method public getId()I
    .locals 1

    .line 42
    iget v0, p0, Lde/telekom/epub/business/beans/BeanResellerFtu;->id:I

    return v0
.end method

.method public getLogoBitmap()Landroid/graphics/Bitmap;
    .locals 1

    .line 47
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanResellerFtu;->logoBitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getLogoUrl()Ljava/lang/String;
    .locals 1

    .line 55
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanResellerFtu;->logoUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 63
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanResellerFtu;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getResellerDescription()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 68
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanResellerFtu;->resellerDescription:Ljava/util/List;

    if-nez v0, :cond_0

    .line 69
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanResellerFtu;->resellerDescription:Ljava/util/List;

    .line 71
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanResellerFtu;->resellerDescription:Ljava/util/List;

    return-object v0
.end method

.method public isBitmapRequested()Z
    .locals 1

    .line 76
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanResellerFtu;->isBitmapRequested:Z

    return v0
.end method

.method public isShowPromotion()Z
    .locals 1

    .line 81
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanResellerFtu;->showPromotion:Z

    return v0
.end method

.method public setBitmapRequested(Z)V
    .locals 0

    .line 86
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanResellerFtu;->isBitmapRequested:Z

    return-void
.end method

.method public setId(I)V
    .locals 0

    .line 95
    iput p1, p0, Lde/telekom/epub/business/beans/BeanResellerFtu;->id:I

    return-void
.end method

.method public setLogoBitmap(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanResellerFtu;->logoBitmap:Landroid/graphics/Bitmap;

    return-void
.end method

.method public setLogoUrl(Ljava/lang/String;)V
    .locals 0

    .line 109
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanResellerFtu;->logoUrl:Ljava/lang/String;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 118
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanResellerFtu;->name:Ljava/lang/String;

    return-void
.end method

.method public setResellerDescription(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 123
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanResellerFtu;->resellerDescription:Ljava/util/List;

    return-void
.end method

.method public setShowPromotion(Z)V
    .locals 0

    .line 128
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanResellerFtu;->showPromotion:Z

    return-void
.end method
