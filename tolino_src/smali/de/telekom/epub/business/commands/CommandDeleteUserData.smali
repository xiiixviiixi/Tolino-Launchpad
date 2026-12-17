.class public Lde/telekom/epub/business/commands/CommandDeleteUserData;
.super Ljava/lang/Object;
.source "CommandDeleteUserData.java"

# interfaces
.implements Lde/telekom/epub/business/commands/ServiceCommand;


# static fields
.field private static final UNIQUE_IDENTIFIER:Ljava/lang/String;


# instance fields
.field private final mPreferencesManager:Lde/telekom/epub/application/ApplicationPreferencesManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 35
    const-class v0, Lde/telekom/epub/business/commands/CommandDeleteUserData;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/commands/CommandDeleteUserData;->UNIQUE_IDENTIFIER:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/commands/CommandDeleteUserData;->mPreferencesManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    return-void
.end method

.method private addStartContent()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 214
    iget-object v0, p0, Lde/telekom/epub/business/commands/CommandDeleteUserData;->mPreferencesManager:Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefFirstTimeUsage()Z

    move-result v0

    if-nez v0, :cond_0

    .line 215
    new-instance v0, Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;-><init>(Ljava/util/Locale;ZZ)V

    invoke-virtual {v0}, Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;->executeCommand()Ljava/lang/Boolean;

    :cond_0
    return-void
.end method

.method private deleteDocuments()V
    .locals 1

    .line 69
    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_DOCUMENTS:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 70
    invoke-static {v0}, Lde/telekom/epub/utils/Utils;->deleteFolderEntries(Ljava/lang/String;)Z

    .line 71
    invoke-static {}, Lde/telekom/epub/utils/SDCardChecker;->isExternalMemoryAvailable()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 72
    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_DOCUMENTS_EXT:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 73
    invoke-static {v0}, Lde/telekom/epub/utils/Utils;->deleteFolderEntries(Ljava/lang/String;)Z

    :cond_0
    return-void
.end method

.method private deleteEPubContent()V
    .locals 1

    .line 79
    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_EPUBDIR:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 80
    invoke-static {v0}, Lde/telekom/epub/utils/Utils;->deleteFolderEntries(Ljava/lang/String;)Z

    .line 81
    invoke-static {}, Lde/telekom/epub/utils/SDCardChecker;->isExternalMemoryAvailable()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 82
    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_EPUBDIR_EXT:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 83
    invoke-static {v0}, Lde/telekom/epub/utils/Utils;->deleteFolderEntries(Ljava/lang/String;)Z

    :cond_0
    return-void
.end method

.method private deleteExtracts()V
    .locals 1

    .line 89
    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_EXTRACTS:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 90
    invoke-static {v0}, Lde/telekom/epub/utils/Utils;->deleteFolderEntries(Ljava/lang/String;)Z

    .line 91
    invoke-static {}, Lde/telekom/epub/utils/SDCardChecker;->isExternalMemoryAvailable()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 92
    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_EXTRACTS_EXT:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 93
    invoke-static {v0}, Lde/telekom/epub/utils/Utils;->deleteFolderEntries(Ljava/lang/String;)Z

    :cond_0
    return-void
.end method

.method private deleteImageData()V
    .locals 1

    .line 99
    invoke-static {}, Lde/telekom/epub/persistence/BitmapManager;->getInstance()Lde/telekom/epub/persistence/BitmapManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/BitmapManager;->clearLocalCache()V

    return-void
.end method

.method private deleteLocalSideloadedContent()V
    .locals 1

    .line 107
    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_USER_CONTENT_BOOKS:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 108
    invoke-static {v0}, Lde/telekom/epub/utils/Utils;->deleteFolderEntries(Ljava/lang/String;)Z

    .line 109
    invoke-static {}, Lde/telekom/epub/utils/SDCardChecker;->isExternalMemoryAvailable()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 110
    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_USER_CONTENT_BOOKS_EXT:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 111
    invoke-static {v0}, Lde/telekom/epub/utils/Utils;->deleteFolderEntries(Ljava/lang/String;)Z

    :cond_0
    return-void
.end method

.method private deleteMetaData()V
    .locals 2

    .line 117
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    const/4 v1, 0x0

    .line 118
    invoke-virtual {v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->dropAndRecreateAllTables(Landroid/database/sqlite/SQLiteDatabase;)V

    return-void
.end method

.method private deletePdfContent()V
    .locals 1

    .line 123
    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_PDFDIR:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 124
    invoke-static {v0}, Lde/telekom/epub/utils/Utils;->deleteFolderEntries(Ljava/lang/String;)Z

    .line 125
    invoke-static {}, Lde/telekom/epub/utils/SDCardChecker;->isExternalMemoryAvailable()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 126
    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_PDFDIR_EXT:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 127
    invoke-static {v0}, Lde/telekom/epub/utils/Utils;->deleteFolderEntries(Ljava/lang/String;)Z

    :cond_0
    return-void
.end method

.method private deletePreferences()V
    .locals 5

    .line 133
    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->removeAllTimestamps()V

    .line 134
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    .line 135
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePrefEPubReaderFontsize()V

    .line 136
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePrefLastScreenOrientationReader()V

    .line 137
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePrefLastScreenOrientationBrowser()V

    .line 138
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePrefSortingOptionAll()V

    .line 139
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePrefApplicationViewModeAll()V

    .line 141
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePrefLibraryTab()V

    .line 142
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePrefCurrentPageAllTabs()V

    .line 143
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePrefLibraryShowFinishedReadings()V

    .line 144
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePrefReaderShowInfo()V

    .line 145
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePrefReaderAlwaysOpenExternalLink()V

    .line 146
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePrefCollectionDeleteInfo()V

    .line 147
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePrefCollectionRemoveTitleInfo()V

    .line 148
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePrefRefreshrate()V

    .line 149
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePrefHomeButtonSettingReader()V

    .line 150
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePrefRenderingEngineSelection()V

    .line 152
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 154
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "screen_off_timeout"

    const v4, 0x493e0

    invoke-static {v2, v3, v4}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 156
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_GSENSOR_DEVICE()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 157
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePrefIsTap2FlipEnabled()V

    .line 158
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsTap2FlipEnabled()Z

    .line 160
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_AUTO_SHUTDOWN()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 161
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePrefIsPageAutoShutdownEnabled()V

    .line 162
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsPageAutoshutdownEnabled()Z

    move-result v2

    .line 163
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-static {v3, v2}, Lde/telekom/epub/utils/ScreenHelper;->setAutoShutdown(Landroid/content/ContentResolver;Z)V

    .line 166
    :cond_1
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_CTM_DEVICE()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 167
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePrefCTMDay()V

    .line 168
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePrefIsAutoColor()V

    .line 169
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsAutoColor()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 171
    invoke-static {}, Lde/telekom/epub/utils/CTMUtil;->getAutoColorTemperature()I

    move-result v0

    invoke-static {v1, v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->setFrontLightTemperature(Landroid/content/Context;I)V

    goto :goto_0

    .line 173
    :cond_2
    invoke-static {v1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->getCurrentFrontLightTemperature(Landroid/content/Context;)I

    move-result v0

    .line 174
    invoke-static {v1, v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->setFrontLightTemperature(Landroid/content/Context;I)V

    :cond_3
    :goto_0
    return-void
.end method

.method private deleteScreenshots()V
    .locals 1

    .line 187
    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_SCREENSHOTS:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 188
    invoke-static {v0}, Lde/telekom/epub/utils/Utils;->deleteFolderEntries(Ljava/lang/String;)Z

    return-void
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public execute()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 199
    invoke-direct {p0}, Lde/telekom/epub/business/commands/CommandDeleteUserData;->deleteImageData()V

    .line 200
    invoke-direct {p0}, Lde/telekom/epub/business/commands/CommandDeleteUserData;->deleteScreenshots()V

    .line 201
    invoke-direct {p0}, Lde/telekom/epub/business/commands/CommandDeleteUserData;->deleteMetaData()V

    .line 202
    invoke-direct {p0}, Lde/telekom/epub/business/commands/CommandDeleteUserData;->deletePdfContent()V

    .line 203
    invoke-direct {p0}, Lde/telekom/epub/business/commands/CommandDeleteUserData;->deleteEPubContent()V

    .line 204
    invoke-direct {p0}, Lde/telekom/epub/business/commands/CommandDeleteUserData;->deleteDocuments()V

    .line 205
    invoke-direct {p0}, Lde/telekom/epub/business/commands/CommandDeleteUserData;->deleteLocalSideloadedContent()V

    .line 206
    invoke-direct {p0}, Lde/telekom/epub/business/commands/CommandDeleteUserData;->deleteExtracts()V

    .line 208
    invoke-direct {p0}, Lde/telekom/epub/business/commands/CommandDeleteUserData;->deletePreferences()V

    .line 210
    invoke-direct {p0}, Lde/telekom/epub/business/commands/CommandDeleteUserData;->addStartContent()V

    return-void
.end method

.method public getUniqueIdentifier()Ljava/lang/String;
    .locals 1

    .line 224
    sget-object v0, Lde/telekom/epub/business/commands/CommandDeleteUserData;->UNIQUE_IDENTIFIER:Ljava/lang/String;

    return-object v0
.end method
