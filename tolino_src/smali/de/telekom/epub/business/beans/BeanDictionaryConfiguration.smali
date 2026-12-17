.class public Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;
.super Ljava/lang/Object;
.source "BeanDictionaryConfiguration.java"


# instance fields
.field private fkeyDeliverable:J

.field private isDictionaryLanguageSwapped:Z

.field private primaryKey:J

.field private selectedDictionary:Ljava/lang/String;

.field private selectedWordbook:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 6
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->primaryKey:J

    .line 7
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->fkeyDeliverable:J

    const/4 v0, 0x0

    .line 8
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->selectedDictionary:Ljava/lang/String;

    .line 9
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->selectedWordbook:Ljava/lang/String;

    const/4 v0, 0x0

    .line 10
    iput-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->isDictionaryLanguageSwapped:Z

    return-void
.end method


# virtual methods
.method public getFkeyDeliverable()J
    .locals 2

    .line 14
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->fkeyDeliverable:J

    return-wide v0
.end method

.method public getPrimaryKey()J
    .locals 2

    .line 19
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->primaryKey:J

    return-wide v0
.end method

.method public getSelectedDictionary()Ljava/lang/String;
    .locals 1

    .line 24
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->selectedDictionary:Ljava/lang/String;

    return-object v0
.end method

.method public getSelectedWordbook()Ljava/lang/String;
    .locals 1

    .line 29
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->selectedWordbook:Ljava/lang/String;

    return-object v0
.end method

.method public isDictionaryLanguageSwapped()Z
    .locals 1

    .line 34
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->isDictionaryLanguageSwapped:Z

    return v0
.end method

.method public isValid()Z
    .locals 5

    .line 43
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->fkeyDeliverable:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_2

    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->selectedDictionary:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->selectedWordbook:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 44
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    :cond_1
    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setDictionaryLanguageSwapped(Z)V
    .locals 0

    .line 49
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->isDictionaryLanguageSwapped:Z

    return-void
.end method

.method public setFkeyDeliverable(J)V
    .locals 0

    .line 54
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->fkeyDeliverable:J

    return-void
.end method

.method public setPrimaryKey(J)V
    .locals 0

    .line 59
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->primaryKey:J

    return-void
.end method

.method public setSelectedDictionary(Ljava/lang/String;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->selectedDictionary:Ljava/lang/String;

    return-void
.end method

.method public setSelectedWordbook(Ljava/lang/String;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->selectedWordbook:Ljava/lang/String;

    return-void
.end method

.method public toggleSwapping()V
    .locals 1

    .line 74
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->isDictionaryLanguageSwapped:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->isDictionaryLanguageSwapped:Z

    return-void
.end method
