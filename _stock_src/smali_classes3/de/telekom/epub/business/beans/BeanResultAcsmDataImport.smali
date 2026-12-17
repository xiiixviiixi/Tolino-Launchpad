.class public Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;
.super Ljava/lang/Object;
.source "BeanResultAcsmDataImport.java"


# instance fields
.field private acsmErrorType:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

.field private localPath:Ljava/lang/String;

.field private uri:Landroid/net/Uri;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 10
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;->localPath:Ljava/lang/String;

    .line 12
    sget-object v0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_ACCOUT_MISSING_ACTIVATION:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;->acsmErrorType:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    return-void
.end method


# virtual methods
.method public getAcsmErrorType()Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;
    .locals 1

    .line 16
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;->acsmErrorType:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    return-object v0
.end method

.method public getLocalPath()Ljava/lang/String;
    .locals 1

    .line 21
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;->localPath:Ljava/lang/String;

    return-object v0
.end method

.method public getUri()Landroid/net/Uri;
    .locals 1

    .line 26
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;->uri:Landroid/net/Uri;

    return-object v0
.end method

.method public setAcsmErrorType(Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;)V
    .locals 0

    .line 31
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;->acsmErrorType:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    return-void
.end method

.method public setEncodedUrl(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 37
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;->uri:Landroid/net/Uri;

    .line 38
    invoke-static {p1}, Landroid/net/Uri;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;->localPath:Ljava/lang/String;

    if-eqz p1, :cond_0

    const-string v0, "file://"

    .line 39
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 40
    iget-object p1, p0, Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;->localPath:Ljava/lang/String;

    const/4 v0, 0x7

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;->localPath:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 48
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 49
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, " | localPath = "

    .line 50
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;->localPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, " | uri = "

    .line 51
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;->uri:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string v1, " | acsmErrorType = "

    .line 52
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;->acsmErrorType:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    .line 53
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
