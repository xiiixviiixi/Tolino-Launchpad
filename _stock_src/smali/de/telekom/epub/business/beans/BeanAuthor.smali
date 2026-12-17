.class public Lde/telekom/epub/business/beans/BeanAuthor;
.super Ljava/lang/Object;
.source "BeanAuthor.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field public static final PRIMARY_KEY_OF_UNKOWN_AUTHOR:I = -0x2

.field private static final serialVersionUID:J = 0x60b335563d9012a1L


# instance fields
.field private firstName:Ljava/lang/String;

.field private lastName:Ljava/lang/String;

.field private name:Ljava/lang/String;

.field private nameSortable:Ljava/lang/String;

.field private numberOfDocuments:I

.field private primaryKey:J

.field private primaryKeysOfAggregatedAuthors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 23
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->name:Ljava/lang/String;

    .line 24
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->firstName:Ljava/lang/String;

    .line 25
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->lastName:Ljava/lang/String;

    const-wide/16 v1, -0x1

    .line 26
    iput-wide v1, p0, Lde/telekom/epub/business/beans/BeanAuthor;->primaryKey:J

    const/4 v1, -0x1

    .line 30
    iput v1, p0, Lde/telekom/epub/business/beans/BeanAuthor;->numberOfDocuments:I

    .line 31
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->nameSortable:Ljava/lang/String;

    const-string v0, ""

    .line 38
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->name:Ljava/lang/String;

    .line 39
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->firstName:Ljava/lang/String;

    .line 40
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->lastName:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 3

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 23
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->name:Ljava/lang/String;

    .line 24
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->firstName:Ljava/lang/String;

    .line 25
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->lastName:Ljava/lang/String;

    const-wide/16 v1, -0x1

    .line 26
    iput-wide v1, p0, Lde/telekom/epub/business/beans/BeanAuthor;->primaryKey:J

    const/4 v1, -0x1

    .line 30
    iput v1, p0, Lde/telekom/epub/business/beans/BeanAuthor;->numberOfDocuments:I

    .line 31
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->nameSortable:Ljava/lang/String;

    .line 50
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanAuthor;->name:Ljava/lang/String;

    const-string p1, ""

    .line 51
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanAuthor;->firstName:Ljava/lang/String;

    .line 52
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanAuthor;->lastName:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 23
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->name:Ljava/lang/String;

    .line 24
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->firstName:Ljava/lang/String;

    .line 25
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->lastName:Ljava/lang/String;

    const-wide/16 v1, -0x1

    .line 26
    iput-wide v1, p0, Lde/telekom/epub/business/beans/BeanAuthor;->primaryKey:J

    const/4 v1, -0x1

    .line 30
    iput v1, p0, Lde/telekom/epub/business/beans/BeanAuthor;->numberOfDocuments:I

    .line 31
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->nameSortable:Ljava/lang/String;

    .line 64
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanAuthor;->name:Ljava/lang/String;

    .line 65
    iput-object p2, p0, Lde/telekom/epub/business/beans/BeanAuthor;->firstName:Ljava/lang/String;

    .line 66
    iput-object p3, p0, Lde/telekom/epub/business/beans/BeanAuthor;->lastName:Ljava/lang/String;

    return-void
.end method

.method private countDownloadsAuthors()I
    .locals 4

    .line 75
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanAuthor;->isAggregatedAuthor()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->primaryKeysOfAggregatedAuthors:Ljava/util/List;

    .line 76
    invoke-static {v0, v1}, Lde/telekom/epub/business/DataFacade;->getNumberOfAuthorsDocuments(Ljava/util/List;I)I

    move-result v0

    goto :goto_0

    :cond_0
    iget-wide v2, p0, Lde/telekom/epub/business/beans/BeanAuthor;->primaryKey:J

    .line 77
    invoke-static {v2, v3, v1}, Lde/telekom/epub/business/DataFacade;->getNumberOfAuthorDocuments(JI)I

    move-result v0

    :goto_0
    return v0
.end method

.method private countDownloadsNoAuthor()I
    .locals 1

    const/4 v0, 0x1

    .line 71
    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->getNumberOfDocumentsWithoutAuthor(I)I

    move-result v0

    return v0
.end method

.method private countUploadsAuthors()I
    .locals 4

    .line 85
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanAuthor;->isAggregatedAuthor()Z

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->primaryKeysOfAggregatedAuthors:Ljava/util/List;

    .line 86
    invoke-static {v0, v1}, Lde/telekom/epub/business/DataFacade;->getNumberOfAuthorsDocuments(Ljava/util/List;I)I

    move-result v0

    goto :goto_0

    :cond_0
    iget-wide v2, p0, Lde/telekom/epub/business/beans/BeanAuthor;->primaryKey:J

    .line 87
    invoke-static {v2, v3, v1}, Lde/telekom/epub/business/DataFacade;->getNumberOfAuthorDocuments(JI)I

    move-result v0

    :goto_0
    return v0
.end method

.method private countUploadsNoAuthor()I
    .locals 1

    const/4 v0, 0x2

    .line 81
    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->getNumberOfDocumentsWithoutAuthor(I)I

    move-result v0

    return v0
.end method


# virtual methods
.method public aggregateAuthorWithSameName(Lde/telekom/epub/business/beans/BeanAuthor;)V
    .locals 3

    .line 229
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->primaryKeysOfAggregatedAuthors:Ljava/util/List;

    if-nez v0, :cond_0

    .line 230
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->primaryKeysOfAggregatedAuthors:Ljava/util/List;

    .line 231
    iget-wide v1, p0, Lde/telekom/epub/business/beans/BeanAuthor;->primaryKey:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 233
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->primaryKeysOfAggregatedAuthors:Ljava/util/List;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanAuthor;->getPrimaryKey()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 234
    iget v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->numberOfDocuments:I

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanAuthor;->getNumberOfDocuments()I

    move-result p1

    add-int/2addr v0, p1

    iput v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->numberOfDocuments:I

    return-void
.end method

.method public countDownloadableDeliverables()I
    .locals 5

    .line 99
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->primaryKey:J

    const-wide/16 v2, -0x2

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 100
    invoke-direct {p0}, Lde/telekom/epub/business/beans/BeanAuthor;->countDownloadsNoAuthor()I

    move-result v0

    goto :goto_0

    .line 101
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/business/beans/BeanAuthor;->countDownloadsAuthors()I

    move-result v0

    :goto_0
    return v0
.end method

.method public countUploadableDeliverables()I
    .locals 5

    .line 105
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->primaryKey:J

    const-wide/16 v2, -0x2

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 106
    invoke-direct {p0}, Lde/telekom/epub/business/beans/BeanAuthor;->countUploadsNoAuthor()I

    move-result v0

    goto :goto_0

    .line 107
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/business/beans/BeanAuthor;->countUploadsAuthors()I

    move-result v0

    :goto_0
    return v0
.end method

.method public getFirstName()Ljava/lang/String;
    .locals 1

    .line 116
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->firstName:Ljava/lang/String;

    return-object v0
.end method

.method public getLastName()Ljava/lang/String;
    .locals 1

    .line 126
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->lastName:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 135
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getNameSortable()Ljava/lang/String;
    .locals 5

    .line 192
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->nameSortable:Ljava/lang/String;

    if-nez v0, :cond_1

    .line 193
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->primaryKey:J

    const-wide/16 v2, -0x2

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 194
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0e00cd

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->nameSortable:Ljava/lang/String;

    goto :goto_0

    .line 196
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->name:Ljava/lang/String;

    iget-object v1, p0, Lde/telekom/epub/business/beans/BeanAuthor;->lastName:Ljava/lang/String;

    iget-object v2, p0, Lde/telekom/epub/business/beans/BeanAuthor;->firstName:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lde/telekom/epub/utils/Utils;->getAuthorString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->nameSortable:Ljava/lang/String;

    .line 199
    :cond_1
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->nameSortable:Ljava/lang/String;

    return-object v0
.end method

.method public getNumberOfDocuments()I
    .locals 3

    .line 208
    iget v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->numberOfDocuments:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 209
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->primaryKey:J

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lde/telekom/epub/business/DataFacade;->getNumberOfAuthorDocuments(JI)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->numberOfDocuments:I

    .line 211
    :cond_0
    iget v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->numberOfDocuments:I

    return v0
.end method

.method public getPrimaryKey()J
    .locals 2

    .line 144
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->primaryKey:J

    return-wide v0
.end method

.method public getPrimaryKeysOfAggregatedAuthors()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 242
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->primaryKeysOfAggregatedAuthors:Ljava/util/List;

    return-object v0
.end method

.method public hasDownloadableDeliverables()Z
    .locals 1

    .line 91
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanAuthor;->countDownloadableDeliverables()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public hasUploadableDeliverables()Z
    .locals 1

    .line 95
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanAuthor;->countUploadableDeliverables()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isAggregatedAuthor()Z
    .locals 1

    .line 238
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanAuthor;->primaryKeysOfAggregatedAuthors:Ljava/util/List;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setFirstName(Ljava/lang/String;)V
    .locals 0

    .line 153
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanAuthor;->firstName:Ljava/lang/String;

    return-void
.end method

.method public setLastName(Ljava/lang/String;)V
    .locals 0

    .line 162
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanAuthor;->lastName:Ljava/lang/String;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 172
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanAuthor;->name:Ljava/lang/String;

    return-void
.end method

.method public setNameSortable(Ljava/lang/String;)V
    .locals 0

    .line 176
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanAuthor;->nameSortable:Ljava/lang/String;

    return-void
.end method

.method public setNumberOfDocuments(I)V
    .locals 0

    .line 219
    iput p1, p0, Lde/telekom/epub/business/beans/BeanAuthor;->numberOfDocuments:I

    return-void
.end method

.method public setPrimaryKey(J)V
    .locals 0

    .line 185
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanAuthor;->primaryKey:J

    return-void
.end method

.method public setPrimaryKeysOfAggregatedAuthors(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .line 246
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanAuthor;->primaryKeysOfAggregatedAuthors:Ljava/util/List;

    return-void
.end method
