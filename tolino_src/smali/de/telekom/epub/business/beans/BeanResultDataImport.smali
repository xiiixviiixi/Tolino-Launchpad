.class public Lde/telekom/epub/business/beans/BeanResultDataImport;
.super Ljava/lang/Object;
.source "BeanResultDataImport.java"


# instance fields
.field private cacheFolderOverSize:Z

.field private errorDueToAddDocument:Z

.field private errorDueToAlreadyAssignedDocument:Z

.field private errorDueToFirewallOrWrongClock:Z

.field private errorDueToMissingAccountActivation:Z

.field private errorDueToMissingInternetConnection:Z

.field private numberOfFailedDeletedFonts:I

.field private numberOfFailedImportedAcsmFiles:I

.field private numberOfFailedImportedFiles:I

.field private numberOfFailedImportedFonts:I

.field private numberOfSuccessfullyDeletedFonts:I

.field private numberOfSuccessfullyImportedAcsmFiles:I

.field private numberOfSuccessfullyImportedFiles:I

.field private numberOfSuccessfullyImportedFonts:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 14
    iput v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->numberOfSuccessfullyImportedFiles:I

    .line 15
    iput v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->numberOfSuccessfullyImportedAcsmFiles:I

    .line 16
    iput v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->numberOfFailedImportedFiles:I

    .line 17
    iput v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->numberOfFailedImportedAcsmFiles:I

    .line 19
    iput v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->numberOfSuccessfullyImportedFonts:I

    .line 20
    iput v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->numberOfSuccessfullyDeletedFonts:I

    .line 21
    iput v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->numberOfFailedImportedFonts:I

    .line 22
    iput v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->numberOfFailedDeletedFonts:I

    .line 24
    iput-boolean v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->errorDueToMissingInternetConnection:Z

    .line 28
    iput-boolean v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->errorDueToMissingAccountActivation:Z

    .line 32
    iput-boolean v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->errorDueToAlreadyAssignedDocument:Z

    .line 36
    iput-boolean v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->errorDueToAddDocument:Z

    .line 41
    iput-boolean v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->cacheFolderOverSize:Z

    .line 142
    iput-boolean v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->errorDueToFirewallOrWrongClock:Z

    return-void
.end method


# virtual methods
.method public getNumberOfFailedDeletedFonts()I
    .locals 1

    .line 177
    iget v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->numberOfFailedDeletedFonts:I

    return v0
.end method

.method public getNumberOfFailedImportedAcsmFiles()I
    .locals 1

    .line 44
    iget v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->numberOfFailedImportedAcsmFiles:I

    return v0
.end method

.method public getNumberOfFailedImportedFiles()I
    .locals 1

    .line 49
    iget v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->numberOfFailedImportedFiles:I

    return v0
.end method

.method public getNumberOfFailedImportedFonts()I
    .locals 1

    .line 169
    iget v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->numberOfFailedImportedFonts:I

    return v0
.end method

.method public getNumberOfSuccessfullyDeletedFonts()I
    .locals 1

    .line 161
    iget v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->numberOfSuccessfullyDeletedFonts:I

    return v0
.end method

.method public getNumberOfSuccessfullyImportedAcsmFiles()I
    .locals 1

    .line 54
    iget v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->numberOfSuccessfullyImportedAcsmFiles:I

    return v0
.end method

.method public getNumberOfSuccessfullyImportedFiles()I
    .locals 1

    .line 59
    iget v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->numberOfSuccessfullyImportedFiles:I

    return v0
.end method

.method public getNumberOfSuccessfullyImportedFonts()I
    .locals 1

    .line 153
    iget v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->numberOfSuccessfullyImportedFonts:I

    return v0
.end method

.method public increaseNumberOfFailedImportedAcsmFiles()V
    .locals 1

    .line 64
    iget v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->numberOfFailedImportedAcsmFiles:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->numberOfFailedImportedAcsmFiles:I

    return-void
.end method

.method public increaseNumberOfFailedImportedFiles()V
    .locals 1

    .line 69
    iget v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->numberOfFailedImportedFiles:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->numberOfFailedImportedFiles:I

    return-void
.end method

.method public increaseNumberOfSuccessfullyImportedAcsmFiles()V
    .locals 1

    .line 74
    iget v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->numberOfSuccessfullyImportedAcsmFiles:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->numberOfSuccessfullyImportedAcsmFiles:I

    return-void
.end method

.method public increaseNumberOfSuccessfullyImportedFiles()V
    .locals 1

    .line 79
    iget v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->numberOfSuccessfullyImportedFiles:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->numberOfSuccessfullyImportedFiles:I

    return-void
.end method

.method public isCacheFolderOverSize()Z
    .locals 1

    .line 185
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->cacheFolderOverSize:Z

    return v0
.end method

.method public isErrorDueToAddDocument()Z
    .locals 1

    .line 84
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->errorDueToAddDocument:Z

    return v0
.end method

.method public isErrorDueToAlreadyAssignedDocument()Z
    .locals 1

    .line 89
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->errorDueToAlreadyAssignedDocument:Z

    return v0
.end method

.method public isErrorDueToFirewallOrWrongClock()Z
    .locals 1

    .line 149
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->errorDueToFirewallOrWrongClock:Z

    return v0
.end method

.method public isErrorDueToMissingAccountActivation()Z
    .locals 1

    .line 94
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->errorDueToMissingAccountActivation:Z

    return v0
.end method

.method public isErrorDueToMissingInternetConnection()Z
    .locals 1

    .line 99
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->errorDueToMissingInternetConnection:Z

    return v0
.end method

.method public setCacheFolderOverSize(Z)V
    .locals 0

    .line 189
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->cacheFolderOverSize:Z

    return-void
.end method

.method public setErrorDueToAddDocument(Z)V
    .locals 0

    .line 104
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->errorDueToAddDocument:Z

    return-void
.end method

.method public setErrorDueToAlreadyAssignedDocument(Z)V
    .locals 0

    .line 109
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->errorDueToAlreadyAssignedDocument:Z

    return-void
.end method

.method public setErrorDueToFirewallOrWrongClock(Z)V
    .locals 0

    .line 145
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->errorDueToFirewallOrWrongClock:Z

    return-void
.end method

.method public setErrorDueToMissingAccountActivation(Z)V
    .locals 0

    .line 114
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->errorDueToMissingAccountActivation:Z

    return-void
.end method

.method public setErrorDueToMissingInternetConnection(Z)V
    .locals 0

    .line 119
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->errorDueToMissingInternetConnection:Z

    return-void
.end method

.method public setNumberOfFailedDeletedFonts(I)V
    .locals 0

    .line 181
    iput p1, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->numberOfFailedDeletedFonts:I

    return-void
.end method

.method public setNumberOfFailedImportedAcsmFiles(I)V
    .locals 0

    .line 124
    iput p1, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->numberOfFailedImportedAcsmFiles:I

    return-void
.end method

.method public setNumberOfFailedImportedFiles(I)V
    .locals 0

    .line 129
    iput p1, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->numberOfFailedImportedFiles:I

    return-void
.end method

.method public setNumberOfFailedImportedFonts(I)V
    .locals 0

    .line 173
    iput p1, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->numberOfFailedImportedFonts:I

    return-void
.end method

.method public setNumberOfSuccessfullyDeletedFonts(I)V
    .locals 0

    .line 165
    iput p1, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->numberOfSuccessfullyDeletedFonts:I

    return-void
.end method

.method public setNumberOfSuccessfullyImportedAcsmFiles(I)V
    .locals 0

    .line 134
    iput p1, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->numberOfSuccessfullyImportedAcsmFiles:I

    return-void
.end method

.method public setNumberOfSuccessfullyImportedFiles(I)V
    .locals 0

    .line 139
    iput p1, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->numberOfSuccessfullyImportedFiles:I

    return-void
.end method

.method public setNumberOfSuccessfullyImportedFonts(I)V
    .locals 0

    .line 157
    iput p1, p0, Lde/telekom/epub/business/beans/BeanResultDataImport;->numberOfSuccessfullyImportedFonts:I

    return-void
.end method
