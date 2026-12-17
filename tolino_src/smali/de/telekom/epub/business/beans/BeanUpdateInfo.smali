.class public Lde/telekom/epub/business/beans/BeanUpdateInfo;
.super Ljava/lang/Object;
.source "BeanUpdateInfo.java"


# static fields
.field public static final CURRENT_VERSION_UP_TO_DATE:I = 0x0

.field public static final MANDATORY_VERSION_AVAILABLE:I = 0x2

.field public static final OPTIONAL_VERSION_AVAILABLE:I = 0x1

.field public static final OPTIONAL_VERSION_AVAILABLE_ON_ACTIVE_SEARCH:I = 0x3


# instance fields
.field private availableUpdateVersion:Ljava/lang/String;

.field private md5:Ljava/lang/String;

.field private updateIndicator:I

.field private updateUrl:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 17
    iput v0, p0, Lde/telekom/epub/business/beans/BeanUpdateInfo;->updateIndicator:I

    const/4 v0, 0x0

    .line 18
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanUpdateInfo;->availableUpdateVersion:Ljava/lang/String;

    const-string v1, ""

    .line 19
    iput-object v1, p0, Lde/telekom/epub/business/beans/BeanUpdateInfo;->updateUrl:Ljava/lang/String;

    .line 20
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanUpdateInfo;->md5:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getAvailableUpdateVersion()Ljava/lang/String;
    .locals 1

    .line 28
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanUpdateInfo;->availableUpdateVersion:Ljava/lang/String;

    return-object v0
.end method

.method public getMd5()Ljava/lang/String;
    .locals 1

    .line 33
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanUpdateInfo;->md5:Ljava/lang/String;

    return-object v0
.end method

.method public getUpdateIndicator()I
    .locals 1

    .line 44
    iget v0, p0, Lde/telekom/epub/business/beans/BeanUpdateInfo;->updateIndicator:I

    return v0
.end method

.method public getUpdateUrl()Ljava/lang/String;
    .locals 1

    .line 49
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanUpdateInfo;->updateUrl:Ljava/lang/String;

    return-object v0
.end method

.method public setAvailableUpdateVersion(Ljava/lang/String;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanUpdateInfo;->availableUpdateVersion:Ljava/lang/String;

    return-void
.end method

.method public setMd5(Ljava/lang/String;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanUpdateInfo;->md5:Ljava/lang/String;

    return-void
.end method

.method public setUpdateIndicator(I)V
    .locals 0

    .line 72
    iput p1, p0, Lde/telekom/epub/business/beans/BeanUpdateInfo;->updateIndicator:I

    return-void
.end method

.method public setUpdateUrl(Ljava/lang/String;)V
    .locals 0

    .line 77
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanUpdateInfo;->updateUrl:Ljava/lang/String;

    return-void
.end method
