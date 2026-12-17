.class public Lde/telekom/epub/application/ApplicationPreferencesManager;
.super Ljava/lang/Object;
.source "ApplicationPreferencesManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;
    }
.end annotation


# static fields
.field private static final INSTANCE:Lde/telekom/epub/application/ApplicationPreferencesManager;

.field private static final PREFS_APPLICATION_VIEW_MODE:Ljava/lang/String; = "de.telekom.epub.PREFS_APPLICATION_VIEW_MODE"

.field private static final PREFS_APPLICATION_VIEW_MODE_AUTHOR_CONTENT:Ljava/lang/String; = "de.telekom.epub.PREFS_APPLICATION_VIEW_MODE_AUTHOR_CONTENT"

.field private static final PREFS_APPLICATION_VIEW_MODE_COLLECTIONS_OVERVIEW:Ljava/lang/String; = "de.telekom.epub.PREFS_APPLICATION_VIEW_MODE_COLLECTIONS_OVERVIEW"

.field private static final PREFS_APPLICATION_VIEW_MODE_COLLECTION_CONTENT:Ljava/lang/String; = "de.telekom.epub.PREFS_APPLICATION_VIEW_MODE_COLLECTION_CONTENT"

.field public static final PREFS_APPLICATION_VIEW_MODE_GRID:I = 0x2

.field public static final PREFS_APPLICATION_VIEW_MODE_LIST:I = 0x1

.field private static final PREFS_APP_PROPERTIES:Ljava/lang/String; = "de.telekom.epub.PREFS_APP_PROPERTES"

.field private static final PREFS_ASTERIX_TIMESTAMP:Ljava/lang/String; = "de.telekom.epub.PREFS_ASTERIX_TIMESTAMP"

.field private static final PREFS_AUTO_PAGING_INTERVAL_SECONDS:Ljava/lang/String; = "de.telekom.epub.PREFS_AUTO_PAGING_INTERVAL_SECONDS"

.field private static final PREFS_BATTERY_LOG_ENABLED_BY_CUSTOMER:Ljava/lang/String; = "de.telekom.epub.PREFS_BATTERY_LOG_ENABLED_BY_CUSTOMER"

.field private static final PREFS_CLOUD_SYNC_OPTION:Ljava/lang/String; = "de.telekom.epub.PREFS_CLOUD_SYNC_OPTION"

.field private static final PREFS_COLLECTION_DELETE_INFO:Ljava/lang/String; = "de.telekom.epub.PREFS_COLLECTION_DELETE_INFO"

.field private static final PREFS_COLLECTION_REMOVE_TITLE_INFO:Ljava/lang/String; = "de.telekom.epub.PREFS_COLLECTION_REMOVE_TITLE_INFO"

.field private static final PREFS_COUNTY_SELECTION:Ljava/lang/String; = "de.telekom.epub.PREFS_COUNTY_SELECTION"

.field private static final PREFS_CTM_DAY:Ljava/lang/String; = "de.telekom.epub.PREFS_CTM_DAY"

.field private static final PREFS_CURRENT_PAGE_AUTHORS:Ljava/lang/String; = "de.telekom.epub.PREFS_CURRENT_PAGE_AUTHORS"

.field private static final PREFS_CURRENT_PAGE_COLLECTIONS:Ljava/lang/String; = "de.telekom.epub.PREFS_CURRENT_PAGE_COLLECTIONS"

.field private static final PREFS_CURRENT_PAGE_TITLES:Ljava/lang/String; = "de.telekom.epub.PREFS_CURRENT_PAGE_TITLES"

.field private static final PREFS_DEBUG_DIALOG_MODE_ENABLED:Ljava/lang/String; = "de.telekom.epub.PREFS_DEBUG_DIALOG_MODE_ENABLED"

.field private static final PREFS_DEBUG_DIALOG_QUICK_ACCESS:Ljava/lang/String; = "de.telekom.epub.PREFS_DEBUG_DIALOG_QUICK_ACCESS"

.field private static final PREFS_DEBUG_DIALOG_TOUCH_LOG:Ljava/lang/String; = "de.telekom.epub.PREFS_DEBUG_DIALOG_TOUCH_LOG"

.field private static final PREFS_DEBUG_HOMESCREEN_STRING:Ljava/lang/String; = "de.telekom.epub.PREFS_DEBUG_HOMESCREEN_STRING"

.field private static final PREFS_DEBUG_LAST_OPEN_CODE:Ljava/lang/String; = "de.telekom.epub.PREFS_DEBUG_DIALOG_LAST_OPEN_CODE"

.field private static final PREFS_DEBUG_SHOW_BATTERY_LOW:Ljava/lang/String; = "de.telekom.epub.PREFS_DEBUG_SHOW_BATTERY_LOW"

.field private static final PREFS_DICTIONARY_REFRESH_FROM_BACKEND:Ljava/lang/String; = "de.telekom.epub.PREFS_DICTIONARY_REFRESH_FROM_BACKEND"

.field private static final PREFS_DICTIONARY_RESUME_DOWNLOAD_CHECKSUM:Ljava/lang/String; = "de.telekom.epub.PREFS_RESUME_DOWNLOAD_CHECKSUM"

.field private static final PREFS_DICTIONARY_RESUME_DOWNLOAD_LASTMODIFIED:Ljava/lang/String; = "de.telekom.epub.PREFS_RESUME_DOWNLOAD_LASTMODIFIED"

.field private static final PREFS_ENDLESS_READ_MODE:Ljava/lang/String; = "de.telekom.epub.PREFS_ENDLESS_READ_MODE"

.field private static final PREFS_EPUB_APPLICATION_VERSION_CODE_STORE:Ljava/lang/String; = "de.telekom.epub.PREFS_EPUB_APPLICATION_VERSION_CODE_STORE"

.field private static final PREFS_EPUB_READER_FONTSIZE:Ljava/lang/String; = "de.telekom.epub.PREFS_EPUB_READER_FONTSIZE"

.field private static final PREFS_EXTERNAL_SD_MOUNTED_WITH_PC:Ljava/lang/String; = "de.telekom.epub.PREFS_EXTERNAL_SD_MOUNTED_WITH_PC"

.field private static final PREFS_FIRST_TIME_USAGE:Ljava/lang/String; = "de.telekom.epub.PREFS_FIRST_TIME_USAGE"

.field private static final PREFS_FORCED_SYNC_FINISHED:Ljava/lang/String; = "de.telekom.epub.PREFS_FORCED_SYNC_FINISHED_REPEAT"

.field private static final PREFS_HOMESCREEN_CLEANUP_METADATA_TIMESTAMP:Ljava/lang/String; = "de.telekom.epub.PREFS_HOMESCREEN_CLEANUP_METADATA_TIMESTAMP"

.field private static final PREFS_HOMESCREEN_DICTIONARY_CHECK_TIMESTAMP:Ljava/lang/String; = "de.telekom.epub.PREFS_HOMESCREEN_DICTIONARY_CHECK_TIMESTAMP"

.field private static final PREFS_HOMESCREEN_SYNC_TIMESTAMP:Ljava/lang/String; = "de.telekom.epub.PREFS_HOMESCREEN_SYNC_TIMESTAMP"

.field private static final PREFS_HOMESCREEN_UPDATE_CHECK_TIMESTAMP:Ljava/lang/String; = "de.telekom.epub.PREFS_HOMESCREEN_UPDATE_CHECK_TIMESTAMP"

.field private static final PREFS_HOME_BUTTON_SETTING_READER:Ljava/lang/String; = "de.telekom.epub.PREFS_HOME_BUTTON_SETTING_READER"

.field private static final PREFS_HOME_GESTURE:Ljava/lang/String; = "de.telekom.epub.PREFS_HOME_GESTURE"

.field private static final PREFS_IS_AUTO_COLOR:Ljava/lang/String; = "de.telekom.epub.PREFS_IS_AUTO_COLOR"

.field private static final PREFS_IS_INVERTED_PAGING_BUTTONS_ENABLED:Ljava/lang/String; = "de.telekom.epub.PREFS_IS_INVERTED_PAGING_BUTTONS"

.field private static final PREFS_IS_LOGGED_OUT_DEVICE:Ljava/lang/String; = "de.telekom.epub.PREFS_IS_LOGGED_OUT_DEVICE"

.field private static final PREFS_IS_NIGHTMODEENABLED:Ljava/lang/String; = "de.telekom.epub.PREFS_IS_NIGHTMODEENABLED"

.field private static final PREFS_IS_REBRANDABLE_DEVICE:Ljava/lang/String; = "de.telekom.epub.PREFS_IS_REBRANDABLE_DEVICE"

.field private static final PREFS_IS_REBRANDABLE_DEVICE_RESELLER_CONFIG:Ljava/lang/String; = "de.telekom.epub.PREFS_IS_REBRANDABLE_DEVICE_RESELLER_CONFIG"

.field private static final PREFS_IS_TAP2FLIPENABLED:Ljava/lang/String; = "de.telekom.epub.PREFS_IS_TAP2FLIPENABLED"

.field private static final PREFS_IS_UPDATE_RESUME:Ljava/lang/String; = "de.telekom.epub.PREFS_UPDATE_RESUME"

.field private static final PREFS_IS_XLREADERENABLED:Ljava/lang/String; = "de.telekom.epub.PREFS_IS_XLREADERENABLED"

.field private static final PREFS_LAST_CONN_CHECK:Ljava/lang/String; = "de.telekom.epub.PREFS_LAST_CONN_CHECK"

.field private static final PREFS_LAST_DELETE_THROTTLE_MILLIS:Ljava/lang/String; = "de.telekom.epub.PREFS_LAST_DELETE_THROTTLE_MILLIS"

.field private static final PREFS_LAST_OPEN_BOOK_INFO:Ljava/lang/String; = "de.telekom.epub.PREFS_LAST_OPEND_BOOK_INFO"

.field private static final PREFS_LAST_OTA_MILLIS:Ljava/lang/String; = "de.telekom.epub.PREFS_LAST_OTA_MILLIS"

.field private static final PREFS_LAST_READER_OPEN_TIMESTAMP:Ljava/lang/String; = "de.telekom.epub.PREFS_LAST_READER_OPEN_TIMESTAMP"

.field private static final PREFS_LAST_SCREEN_ORIENTATION_BROWSER:Ljava/lang/String; = "de.telekom.epub.PREFS_LAST_SCREEN_ORIENTATION_BROWSER"

.field private static final PREFS_LAST_SCREEN_ORIENTATION_READER:Ljava/lang/String; = "de.telekom.epub.PREFS_LAST_SCREEN_ORIENTATION_READER"

.field private static final PREFS_LAST_USED_DEBUG_DIALOG_ID:Ljava/lang/String; = "de.telekom.epub.PREFS_LAST_USED_DEBUG_DIALOG_ID"

.field private static final PREFS_LAST_USED_ENGINE_SELECTION:Ljava/lang/String; = "de.telekom.epub.PREFS_LAST_USED_ENGINE_SELECTION"

.field private static final PREFS_LCP_ALWAYS_LITES:Ljava/lang/String; = "de.telekom.epub.PREFS_LCP_ALWAYS_LITES"

.field private static final PREFS_LCP_LITES_ASKED:Ljava/lang/String; = "de.telekom.epub.PREFS_LCP_LITES_ASKED"

.field private static final PREFS_LIBRARAY_SHOW_FINISHED_READINGS:Ljava/lang/String; = "de.telekom.epub.PREFS_LIBRARAY_SHOW_FINISHED_READINGS"

.field private static final PREFS_LIBRARY_TAB:Ljava/lang/String; = "de.telekom.epub.PREFS_LIBRARY_TAB"

.field private static final PREFS_LIGHT_GESTURE:Ljava/lang/String; = "de.telekom.epub.PREFS_LIGHT_GESTURE"

.field private static final PREFS_LOWER_PAGING_BUTTON_FUNCTION:Ljava/lang/String; = "de.telekom.epub.PREFS_LOWER_PAGING_BUTTON_FUNCTION"

.field private static final PREFS_METADATA_SYNC_DIALOG_SHOWN_TIMES:Ljava/lang/String; = "de.telekom.epub.PREFS_METADATA_SYNC_DIALOG_SHOWN_TIMES"

.field private static final PREFS_METADATA_SYNC_FINISHED:Ljava/lang/String; = "de.telekom.epub.PREFS_METADATA_SYNC_FINISHED"

.field private static final PREFS_MTP_SHOW_INFO:Ljava/lang/String; = "de.telekom.epub.PREFS_MTP_SHOW_INFO"

.field private static final PREFS_NON_LCP_ALWAYS_LITES:Ljava/lang/String; = "de.telekom.epub.PREFS_NON_LCP_ALWAYS_LITES"

.field private static final PREFS_NPS_LAST_SHOWN_TST_MILLIS:Ljava/lang/String; = "de.telekom.epub.PREFS_NPS_LAST_SHOWN_TST_MILLIS"

.field private static final PREFS_NPS_RATING_SHOW_STATE:Ljava/lang/String; = "de.telekom.epub.PREFS_NPS_RATING_SHOW_STATE"

.field private static final PREFS_OTA_GROUP:Ljava/lang/String; = "de.telekom.epub.PREFS_OTA_GROUP"

.field private static final PREFS_POS_MODE:Ljava/lang/String; = "de.telekom.epub.PREFS_POS_MODE"

.field private static final PREFS_READER_ALWAYS_OPEN_EXTERNAL_LINK:Ljava/lang/String; = "de.telekom.epub.PREFS_READER_ALWAYS_OPEN_EXTERNAL_LINK"

.field private static final PREFS_READER_SHOW_INFO:Ljava/lang/String; = "de.telekom.epub.PREFS_READER_SHOW_INFO"

.field private static final PREFS_REFRESHRATE:Ljava/lang/String; = "de.telekom.epub.PREFS_REFRESHRATE"

.field private static final PREFS_RENDERING_ENGINE_SELECTION:Ljava/lang/String; = "de.telekom.epub.PREFS_RENDERING_ENGINE_SELECTION"

.field private static final PREFS_RESELLER_CONFIGURATION_FROM_FILE:Ljava/lang/String; = "de.telekom.epub.PREFS_RESELLER_CONFIGURATION_FROM_FILE"

.field private static final PREFS_RESELLER_CONFIGURATION_JSON:Ljava/lang/String; = "de.telekom.epub.PREFS_APPLICATION_PROPERTIES_JSON"

.field private static final PREFS_SELECTED_RESELLER_ID:Ljava/lang/String; = "de.telekom.epub.PREFS_SELECTED_RESELLER_ID"

.field private static final PREFS_SETTINGS_IS_BATTERY_LOG_ENABLED:Ljava/lang/String; = "de.telekom.epub.PREFS_SETTINGS_IS_BATTERY_LOG_ENABLED"

.field private static final PREFS_SETTINGS_IS_BRIGHTNESS_SCALA_EXTENDED:Ljava/lang/String; = "de.telekom.epub.PREFS_SETTINGS_IS_BRIGHTNESS_SCALA_EXTENDED"

.field private static final PREFS_SETTINGS_IS_SERVER_TIME_REQUESTED:Ljava/lang/String; = "de.telekom.epub.PREFS_SETTINGS_IS_SERVER_TIME_REQUESTED"

.field private static final PREFS_SETTINGS_LAST_FAILED_WIFI_CONNECTION:Ljava/lang/String; = "de.telekom.epub.PREFS_SETTINGS_LAST_FAILED_WIFI_CONNECTION"

.field private static final PREFS_SETTINGS_LAST_SERVER_TIME_REQUEST:Ljava/lang/String; = "de.telekom.epub.PREFS_SETTINGS_LAST_SERVER_TIME_REQUEST"

.field private static final PREFS_SETTINGS_LEFT_HAND_MODE:Ljava/lang/String; = "de.telekom.epub.PREFS_SETTINGS_LEFT_HAND_MODE"

.field private static final PREFS_SETTINGS_PAGE_AUTO_SHUTDOWN_ENABLED:Ljava/lang/String; = "de.telekom.epub.PREFS_SETTINGS_PAGE_AUTO_SHUTDOWN_ENABLED"

.field private static final PREFS_SETTINGS_USE_TIME_AUTO:Ljava/lang/String; = "de.telekom.epub.PREFS_SETTINGS_USE_TIME_AUTO"

.field private static final PREFS_SETTINGS_WIFI_IS_ACTIVE:Ljava/lang/String; = "de.telekom.epub.PREFS_SETTINGS_WIFI_IS_ACTIVE"

.field private static final PREFS_SETTINGS_WIFI_IS_CONNECTED:Ljava/lang/String; = "de.telekom.epub.PREFS_SETTINGS_WIFI_IS_CONNECTED"

.field private static final PREFS_SETTING_DATA_RECOVERY_COMPLETED_SUCCESSFULLY:Ljava/lang/String; = "de.telekom.epub.SETTING_DATA_RECOVERY_COMPLETED_SUCCESSFULLY_REPEAT"

.field private static final PREFS_SETTING_DATA_RECOVERY_UPLOADED_LIST:Ljava/lang/String; = "de.telekom.epub.SETTING_DATA_RECOVERY_UPLOADED_LIST_REPEAT"

.field private static final PREFS_SETTING_FAMILY_SHARING_MINIMAL_SETUP_DONE:Ljava/lang/String; = "de.telekom.epub.SETTING_FAMILY_SHARING_SETUP_DONE"

.field private static final PREFS_SETTING_FAMILY_SHARING_OWNER:Ljava/lang/String; = "de.telekom.epub.SETTING_FAMILY_SHARING_NICK"

.field private static final PREFS_SETTING_FAMILY_SHARING_OWNER_ID:Ljava/lang/String; = "de.telekom.epub.SETTING_FAMILY_SHARING_NICK_ID"

.field private static final PREFS_SETTING_NEW_FEATURE_AUTO_SYNC_DIALOG_SHOWN:Ljava/lang/String; = "de.telekom.epub.PREFS_SETTING_NEW_FEATURE_AUTOSYNC_DIALOG_SHOWN"

.field private static final PREFS_SKOTI_REG_SKIPPED:Ljava/lang/String; = "de.telekom.epub.PREFS_SKOTI_REG_SKIPPED"

.field private static final PREFS_SKOTI_SYNC_PENDING:Ljava/lang/String; = "de.telekom.epub.PREFS_SKOTI_SYNC_PENDING"

.field private static final PREFS_SLEEP_SCREEN:Ljava/lang/String; = "de.telekom.epub.PREFS_SLEEP_SCREEN"

.field private static final PREFS_SLEEP_SCREEN_CUSTOM_IMG_PATH:Ljava/lang/String; = "de.telekom.epub.PREFS_SLEEP_SCREEN_CUSTOM_IMG_PATH"

.field private static final PREFS_SLEEP_SCREEN_LAST_CUSTOM_IMG_PATH:Ljava/lang/String; = "de.telekom.epub.PREFS_SLEEP_SCREEN_LAST_CUSTOM_IMG_PATH"

.field private static final PREFS_SLEEP_SCREEN_LAST_DEFAULT_SLEEPSCREEN_LANGUAGE:Ljava/lang/String; = "de.telekom.epub.PREFS_SLEEP_SCREEN_LAST_DEFAULT_SLEEPSCREEN_LANGUAGE"

.field private static final PREFS_SLEEP_SCREEN_LAST_LASTREADBOOK:Ljava/lang/String; = "de.telekom.epub.PREFS_SLEEP_SCREEN_LAST_LASTREADBOOK"

.field private static final PREFS_SORTING_OPTION:Ljava/lang/String; = "de.telekom.epub.PREFS_SORTING_OPTION"

.field private static final PREFS_SORTING_OPTION_AUTHOR_CONTENT:Ljava/lang/String; = "de.telekom.epub.PREFS_SORTING_OPTION_AUTHOR_CONTENT"

.field private static final PREFS_SORTING_OPTION_COLLECTIONS_OVERVIEW:Ljava/lang/String; = "de.telekom.epub.PREFS_SORTING_OPTION_COLLECTIONS_OVERVIEW"

.field private static final PREFS_SORTING_OPTION_COLLECTION_CONTENT:Ljava/lang/String; = "de.telekom.epub.PREFS_SORTING_OPTION_COLLECTION_CONTENT"

.field private static final PREFS_UPDATE_MD5:Ljava/lang/String; = "de.telekom.epub.PREFS_UPDATE_MD5"

.field private static final PREFS_UPDATE_REMINDER_TIMESTAMP:Ljava/lang/String; = "de.telekom.epub.PREFS_UPDATE_REMINDER_TIMESTAMP"

.field private static final PREFS_UPDATE_TYPE:Ljava/lang/String; = "de.telekom.epub.PREFS_UPDATE_TYPE"

.field private static final PREFS_UPDATE_URL:Ljava/lang/String; = "de.telekom.epub.PREFS_UPDATE_URL"

.field private static final PREFS_UPDATE_VERSION_NAME:Ljava/lang/String; = "de.telekom.epub.PREFS_UPDATE_VERSION_NAME"

.field private static final PREFS_UPPER_PAGING_BUTTON_FUNCTION:Ljava/lang/String; = "de.telekom.epub.PREFS_UPPER_PAGING_BUTTON_FUNCTION"


# instance fields
.field private editor:Landroid/content/SharedPreferences$Editor;

.field encu:Lde/telekom/epub/utils/EncryptionUtil;

.field idMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private isDeviceLoggedOut:Ljava/lang/Boolean;

.field private isServerTimeRequested:Ljava/lang/Boolean;

.field private lastServerTimeRequested:J

.field private sharedPreferences:Landroid/content/SharedPreferences;

.field private useAutoTime:Ljava/lang/Boolean;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 31
    new-instance v0, Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-direct {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;-><init>()V

    sput-object v0, Lde/telekom/epub/application/ApplicationPreferencesManager;->INSTANCE:Lde/telekom/epub/application/ApplicationPreferencesManager;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 249
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 237
    iput-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->isServerTimeRequested:Ljava/lang/Boolean;

    const-wide/16 v1, 0x0

    .line 238
    iput-wide v1, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->lastServerTimeRequested:J

    .line 239
    iput-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->isDeviceLoggedOut:Ljava/lang/Boolean;

    .line 241
    iput-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->useAutoTime:Ljava/lang/Boolean;

    .line 242
    iput-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->sharedPreferences:Landroid/content/SharedPreferences;

    .line 243
    iput-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->editor:Landroid/content/SharedPreferences$Editor;

    .line 246
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->idMap:Ljava/util/HashMap;

    .line 250
    invoke-static {}, Lde/telekom/epub/utils/Utils;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->sharedPreferences:Landroid/content/SharedPreferences;

    .line 251
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->editor:Landroid/content/SharedPreferences$Editor;

    .line 252
    invoke-direct {p0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->initIdMap()V

    .line 253
    new-instance v0, Lde/telekom/epub/utils/EncryptionUtil;

    const-string v1, "securitybyobscuritythisisaliboom"

    invoke-direct {v0, v1}, Lde/telekom/epub/utils/EncryptionUtil;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->encu:Lde/telekom/epub/utils/EncryptionUtil;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/application/ApplicationPreferencesManager;)Landroid/content/SharedPreferences$Editor;
    .locals 0

    .line 29
    iget-object p0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->editor:Landroid/content/SharedPreferences$Editor;

    return-object p0
.end method

.method public static getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;
    .locals 1

    .line 266
    sget-object v0, Lde/telekom/epub/application/ApplicationPreferencesManager;->INSTANCE:Lde/telekom/epub/application/ApplicationPreferencesManager;

    return-object v0
.end method

.method private getPrefBoolean(Ljava/lang/String;Z)Z
    .locals 1

    .line 309
    iget-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->sharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method private getPrefInt(Ljava/lang/String;I)I
    .locals 1

    .line 402
    iget-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->sharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method private getPrefLong(Ljava/lang/String;J)J
    .locals 1

    .line 547
    iget-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->sharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0, p1, p2, p3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide p1

    return-wide p1
.end method

.method private getPrefString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 624
    iget-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->sharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private initIdMap()V
    .locals 3

    .line 257
    iget-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->idMap:Ljava/util/HashMap;

    const-string v1, "onleihe.de"

    const-string v2, "loginForm,userName,password,libraryId"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 258
    iget-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->idMap:Ljava/util/HashMap;

    const-string v1, "ereader-integration.onleihe.de"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private setPrefBoolean(Ljava/lang/String;Z)V
    .locals 2

    .line 824
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lde/telekom/epub/application/ApplicationPreferencesManager$1;

    invoke-direct {v1, p0, p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager$1;-><init>(Lde/telekom/epub/application/ApplicationPreferencesManager;Ljava/lang/String;Z)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 831
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private setPrefBooleanSynchronously(Ljava/lang/String;Z)V
    .locals 1

    .line 843
    iget-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->editor:Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 844
    iget-object p1, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->editor:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method private setPrefInt(Ljava/lang/String;I)V
    .locals 2

    .line 951
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lde/telekom/epub/application/ApplicationPreferencesManager$2;

    invoke-direct {v1, p0, p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager$2;-><init>(Lde/telekom/epub/application/ApplicationPreferencesManager;Ljava/lang/String;I)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 958
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private setPrefIntSyncronously(Ljava/lang/String;I)V
    .locals 1

    .line 963
    iget-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->editor:Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 964
    iget-object p1, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->editor:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method private setPrefLong(Ljava/lang/String;J)V
    .locals 2

    .line 1118
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lde/telekom/epub/application/ApplicationPreferencesManager$3;

    invoke-direct {v1, p0, p1, p2, p3}, Lde/telekom/epub/application/ApplicationPreferencesManager$3;-><init>(Lde/telekom/epub/application/ApplicationPreferencesManager;Ljava/lang/String;J)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1125
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private setPrefLongSynchronously(Ljava/lang/String;J)V
    .locals 1

    .line 1130
    iget-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->editor:Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0, p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 1131
    iget-object p1, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->editor:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method private setPrefString(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 1200
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lde/telekom/epub/application/ApplicationPreferencesManager$4;

    invoke-direct {v1, p0, p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager$4;-><init>(Lde/telekom/epub/application/ApplicationPreferencesManager;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1207
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private setPrefStringWithoutThread(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1212
    iget-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->editor:Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1213
    iget-object p1, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->editor:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method


# virtual methods
.method public getCloudSyncState()I
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_CLOUD_SYNC_OPTION"

    const/4 v1, 0x0

    .line 1554
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getDebugSettingsLastOpenCode()Ljava/lang/String;
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_DEBUG_DIALOG_LAST_OPEN_CODE"

    const-string v1, ""

    .line 1485
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getLastConnCheckMillis()J
    .locals 3

    const-string v0, "de.telekom.epub.PREFS_LAST_CONN_CHECK"

    const-wide/16 v1, 0x0

    .line 1567
    invoke-direct {p0, v0, v1, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefLong(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public getLastOTAMillis()J
    .locals 3

    const-string v0, "de.telekom.epub.PREFS_LAST_OTA_MILLIS"

    const-wide/16 v1, 0x0

    .line 1620
    invoke-direct {p0, v0, v1, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefLong(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public getLastOpenedBookInfo()Ljava/lang/String;
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_LAST_OPEND_BOOK_INFO"

    const-string v1, ""

    .line 1461
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getLastReaderOpenAttempt()J
    .locals 3

    const-string v0, "de.telekom.epub.PREFS_LAST_READER_OPEN_TIMESTAMP"

    const-wide/16 v1, 0x0

    .line 1596
    invoke-direct {p0, v0, v1, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefLong(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public getLastThrottleMillis()J
    .locals 3

    const-string v0, "de.telekom.epub.PREFS_LAST_DELETE_THROTTLE_MILLIS"

    const-wide/16 v1, 0x0

    .line 1604
    invoke-direct {p0, v0, v1, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefLong(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public getLastUsedDebugDialogId()Ljava/lang/String;
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_LAST_USED_DEBUG_DIALOG_ID"

    const-string v1, ""

    .line 1437
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMetadataDialogTimesShown()I
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_METADATA_SYNC_DIALOG_SHOWN_TIMES"

    const/4 v1, 0x0

    .line 1587
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getNpsLastTimestampShown()J
    .locals 3

    const-string v0, "de.telekom.epub.PREFS_NPS_LAST_SHOWN_TST_MILLIS"

    const-wide/16 v1, -0x1

    .line 1537
    invoke-direct {p0, v0, v1, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefLong(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public getNpsRatingShowState()I
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_NPS_RATING_SHOW_STATE"

    const/4 v1, 0x1

    .line 1524
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getOtaGroup()Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;
    .locals 3

    .line 1546
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;->values()[Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;

    move-result-object v0

    const-string v1, "de.telekom.epub.PREFS_OTA_GROUP"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefInt(Ljava/lang/String;I)I

    move-result v1

    aget-object v0, v0, v1

    return-object v0
.end method

.method public getPrefApplicationViewMode()I
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_APPLICATION_VIEW_MODE"

    const/4 v1, 0x2

    .line 275
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getPrefApplicationViewModeAuthorContent()I
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_APPLICATION_VIEW_MODE_AUTHOR_CONTENT"

    const/4 v1, 0x2

    .line 281
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getPrefApplicationViewModeCollectionContent()I
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_APPLICATION_VIEW_MODE_COLLECTION_CONTENT"

    const/4 v1, 0x2

    .line 293
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getPrefApplicationViewModeCollectionsOverview()I
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_APPLICATION_VIEW_MODE_COLLECTIONS_OVERVIEW"

    const/4 v1, 0x2

    .line 287
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getPrefAsterixTimestamp()J
    .locals 3

    const-string v0, "de.telekom.epub.PREFS_ASTERIX_TIMESTAMP"

    const-wide/16 v1, 0x0

    .line 393
    invoke-direct {p0, v0, v1, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefLong(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public getPrefAutoPagingInterval()I
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_AUTO_PAGING_INTERVAL_SECONDS"

    const/16 v1, 0x3c

    .line 1324
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getPrefBatteryLogEnabledByCustomer()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_BATTERY_LOG_ENABLED_BY_CUSTOMER"

    const/4 v1, 0x0

    .line 1328
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getPrefBrowserCredentials(Ljava/lang/String;)Lde/telekom/epub/ui/activities/menu/BrowserCredential;
    .locals 5

    .line 1332
    new-instance v0, Lde/telekom/epub/ui/activities/menu/BrowserCredential;

    invoke-direct {v0}, Lde/telekom/epub/ui/activities/menu/BrowserCredential;-><init>()V

    .line 1333
    iget-object v1, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->encu:Lde/telekom/epub/utils/EncryptionUtil;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".username"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    invoke-direct {p0, v2, v3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lde/telekom/epub/utils/EncryptionUtil;->decryptMsg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->username:Ljava/lang/String;

    .line 1334
    iget-object v1, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->encu:Lde/telekom/epub/utils/EncryptionUtil;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ".password"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2, v3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lde/telekom/epub/utils/EncryptionUtil;->decryptMsg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->password:Ljava/lang/String;

    .line 1335
    iput-object p1, v0, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->hostname:Ljava/lang/String;

    .line 1336
    iget-object v1, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->idMap:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_0

    const-string v2, ","

    .line 1338
    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 1339
    aget-object v2, v1, v2

    iput-object v2, v0, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->formId:Ljava/lang/String;

    const/4 v2, 0x1

    .line 1340
    aget-object v2, v1, v2

    iput-object v2, v0, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->usernameId:Ljava/lang/String;

    const/4 v2, 0x2

    .line 1341
    aget-object v2, v1, v2

    iput-object v2, v0, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->passwordId:Ljava/lang/String;

    .line 1342
    array-length v2, v1

    const/4 v4, 0x3

    if-le v2, v4, :cond_0

    .line 1343
    aget-object v1, v1, v4

    iput-object v1, v0, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->extraId:Ljava/lang/String;

    .line 1344
    iget-object v1, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->encu:Lde/telekom/epub/utils/EncryptionUtil;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".extra"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lde/telekom/epub/utils/EncryptionUtil;->decryptMsg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->extra:Ljava/lang/String;

    :cond_0
    return-object v0
.end method

.method public getPrefCTMDay()I
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_CTM_DAY"

    const/4 v1, 0x1

    .line 523
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getPrefCollectionDeleteInfo()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_COLLECTION_DELETE_INFO"

    const/4 v1, 0x1

    .line 314
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getPrefCollectionRemoveTitleInfo()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_COLLECTION_REMOVE_TITLE_INFO"

    const/4 v1, 0x1

    .line 319
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getPrefCurrentPageAuthors()I
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_CURRENT_PAGE_AUTHORS"

    const/4 v1, 0x1

    .line 440
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getPrefCurrentPageCollections()I
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_CURRENT_PAGE_COLLECTIONS"

    const/4 v1, 0x1

    .line 444
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getPrefCurrentPageTitles()I
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_CURRENT_PAGE_TITLES"

    const/4 v1, 0x1

    .line 436
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getPrefDataRecoveryUploadedList()Ljava/lang/String;
    .locals 2

    const-string v0, "de.telekom.epub.SETTING_DATA_RECOVERY_UPLOADED_LIST_REPEAT"

    const-string v1, ""

    .line 1417
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPrefDictionaryRefreshFromBackend()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_DICTIONARY_REFRESH_FROM_BACKEND"

    const/4 v1, 0x1

    .line 324
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 325
    invoke-virtual {p0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefDictionaryRefreshFromBackend(Z)V

    return v0
.end method

.method public getPrefDictionaryResumeDownloadChecksum()Ljava/lang/String;
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_RESUME_DOWNLOAD_CHECKSUM"

    const/4 v1, 0x0

    .line 332
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPrefDictionaryResumeDownloadLastModified()J
    .locals 3

    const-string v0, "de.telekom.epub.PREFS_RESUME_DOWNLOAD_LASTMODIFIED"

    const-wide/16 v1, -0x1

    .line 337
    invoke-direct {p0, v0, v1, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefLong(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public getPrefEPubApplicationVersionCodeStore()I
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_EPUB_APPLICATION_VERSION_CODE_STORE"

    const/4 v1, 0x0

    .line 345
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getPrefEPubReaderFontsize()I
    .locals 2

    .line 351
    sget-object v0, Lde/telekom/epub/application/Constants;->DEFAULT_FONT_SIZE_CATEGORY:Lde/telekom/epub/ui/types/FontSizeCategory;

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontSizeCategory;->toPoints()I

    move-result v0

    const-string v1, "de.telekom.epub.PREFS_EPUB_READER_FONTSIZE"

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getPrefFamilySharingOwner()Lde/telekom/epub/business/models/familysharing/MemberData;
    .locals 4

    .line 1371
    new-instance v0, Lde/telekom/epub/business/models/familysharing/MemberData;

    const-string v1, "de.telekom.epub.SETTING_FAMILY_SHARING_NICK_ID"

    const-string v2, ""

    invoke-direct {p0, v1, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "de.telekom.epub.SETTING_FAMILY_SHARING_NICK"

    .line 1372
    invoke-direct {p0, v3, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/business/models/familysharing/MemberData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public getPrefFirstTimeUsage()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_FIRST_TIME_USAGE"

    const/4 v1, 0x1

    .line 373
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getPrefHomeButtonSettingReader()I
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_HOME_BUTTON_SETTING_READER"

    const/4 v1, 0x0

    .line 467
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getPrefHomeGestureOn()Z
    .locals 2

    .line 1292
    invoke-static {}, Lde/telekom/epub/application/Globals;->noHomeButtonDevice()Z

    move-result v0

    const-string v1, "de.telekom.epub.PREFS_HOME_GESTURE"

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getPrefHomeScreenMetadataCleanup()J
    .locals 3

    const-string v0, "de.telekom.epub.PREFS_HOMESCREEN_CLEANUP_METADATA_TIMESTAMP"

    const-wide/16 v1, 0x0

    .line 384
    invoke-direct {p0, v0, v1, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefLong(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public getPrefHomescreenDictionaryCheckTimestamp()J
    .locals 3

    const-string v0, "de.telekom.epub.PREFS_HOMESCREEN_DICTIONARY_CHECK_TIMESTAMP"

    const-wide/16 v1, 0x0

    .line 379
    invoke-direct {p0, v0, v1, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefLong(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public getPrefHomescreenSyncTimestamp()J
    .locals 3

    const-string v0, "de.telekom.epub.PREFS_HOMESCREEN_SYNC_TIMESTAMP"

    const-wide/16 v1, 0x0

    .line 389
    invoke-direct {p0, v0, v1, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefLong(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public getPrefHomescreenUpdateCheckTimestamp()J
    .locals 3

    const-string v0, "de.telekom.epub.PREFS_HOMESCREEN_UPDATE_CHECK_TIMESTAMP"

    const-wide/16 v1, 0x0

    .line 397
    invoke-direct {p0, v0, v1, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefLong(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public getPrefIsAutoColor()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_IS_AUTO_COLOR"

    const/4 v1, 0x1

    .line 519
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getPrefIsAutoTime()Z
    .locals 2

    .line 407
    iget-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->useAutoTime:Ljava/lang/Boolean;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    const-string v1, "de.telekom.epub.PREFS_SETTINGS_USE_TIME_AUTO"

    .line 408
    invoke-direct {p0, v1, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->useAutoTime:Ljava/lang/Boolean;

    .line 410
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->useAutoTime:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getPrefIsBatteryLogEnabled()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_SETTINGS_IS_BATTERY_LOG_ENABLED"

    const/4 v1, 0x0

    .line 419
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getPrefIsBrightnessScalaExtended()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_SETTINGS_IS_BRIGHTNESS_SCALA_EXTENDED"

    const/4 v1, 0x0

    .line 415
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getPrefIsEndlessReadModeEnabled()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_ENDLESS_READ_MODE"

    const/4 v1, 0x0

    .line 1449
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getPrefIsFamilySharingMinimalSetupDone()Z
    .locals 2

    const-string v0, "de.telekom.epub.SETTING_FAMILY_SHARING_SETUP_DONE"

    const/4 v1, 0x0

    .line 1363
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getPrefIsInvertedPageButtonsEnabled()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_IS_INVERTED_PAGING_BUTTONS"

    const/4 v1, 0x0

    .line 463
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getPrefIsLoggedOutDevice()Z
    .locals 2

    .line 511
    iget-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->isDeviceLoggedOut:Ljava/lang/Boolean;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    const-string v1, "de.telekom.epub.PREFS_IS_LOGGED_OUT_DEVICE"

    .line 512
    invoke-direct {p0, v1, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->isDeviceLoggedOut:Ljava/lang/Boolean;

    .line 514
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->isDeviceLoggedOut:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getPrefIsNightmodeEnabled()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_IS_NIGHTMODEENABLED"

    const/4 v1, 0x0

    .line 503
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getPrefIsPageAutoshutdownEnabled()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_SETTINGS_PAGE_AUTO_SHUTDOWN_ENABLED"

    const/4 v1, 0x0

    .line 532
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getPrefIsPosModeActive()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_POS_MODE"

    const/4 v1, 0x0

    .line 491
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getPrefIsServerTimeRequested()Z
    .locals 3

    .line 424
    iget-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->isServerTimeRequested:Ljava/lang/Boolean;

    if-nez v0, :cond_0

    .line 425
    iget-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->sharedPreferences:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    const-string v2, "de.telekom.epub.PREFS_SETTINGS_IS_SERVER_TIME_REQUESTED"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->isServerTimeRequested:Ljava/lang/Boolean;

    .line 427
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->isServerTimeRequested:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getPrefIsTap2FlipEnabled()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_IS_TAP2FLIPENABLED"

    const/4 v1, 0x1

    .line 449
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getPrefIsUpdateResume()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_UPDATE_RESUME"

    const/4 v1, 0x0

    .line 507
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getPrefIsWifiActive()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_SETTINGS_WIFI_IS_ACTIVE"

    const/4 v1, 0x1

    .line 528
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getPrefIsWifiConnected()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_SETTINGS_WIFI_IS_CONNECTED"

    const/4 v1, 0x0

    .line 537
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getPrefLastFailedWifiConnection()J
    .locals 3

    const-string v0, "de.telekom.epub.PREFS_SETTINGS_LAST_FAILED_WIFI_CONNECTION"

    const-wide/16 v1, 0x0

    .line 542
    invoke-direct {p0, v0, v1, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefLong(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public getPrefLastScreenOrientationBrowser()I
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_LAST_SCREEN_ORIENTATION_BROWSER"

    const/4 v1, 0x1

    .line 367
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getPrefLastScreenOrientationReader()I
    .locals 2

    .line 362
    invoke-static {}, Lde/telekom/epub/application/Globals;->isConfigHasAutoRotate()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    const-string v1, "de.telekom.epub.PREFS_LAST_SCREEN_ORIENTATION_READER"

    .line 361
    invoke-direct {p0, v1, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getPrefLastServerTimeRequested()J
    .locals 5

    .line 1005
    iget-wide v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->lastServerTimeRequested:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 1006
    iget-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->sharedPreferences:Landroid/content/SharedPreferences;

    const-string v1, "de.telekom.epub.PREFS_SETTINGS_LAST_SERVER_TIME_REQUEST"

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->lastServerTimeRequested:J

    .line 1008
    :cond_0
    iget-wide v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->lastServerTimeRequested:J

    return-wide v0
.end method

.method public getPrefLcpLitesAsked()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_LCP_LITES_ASKED"

    const/4 v1, 0x1

    .line 1389
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getPrefLibraryShowFinishedReadings()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_LIBRARAY_SHOW_FINISHED_READINGS"

    const/4 v1, 0x0

    .line 299
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getPrefLibraryTab()I
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_LIBRARY_TAB"

    const/4 v1, 0x1

    .line 432
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getPrefLightGestureOn()Z
    .locals 2

    .line 1250
    invoke-static {}, Lde/telekom/epub/application/Globals;->noHomeButtonDevice()Z

    move-result v0

    const-string v1, "de.telekom.epub.PREFS_LIGHT_GESTURE"

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getPrefLowerPagingButtonFunction()I
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_LOWER_PAGING_BUTTON_FUNCTION"

    const/4 v1, -0x1

    .line 1303
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getPrefMtpInfo()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_MTP_SHOW_INFO"

    const/4 v1, 0x1

    .line 1497
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getPrefOpenLcpWithLites()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_LCP_ALWAYS_LITES"

    const/4 v1, 0x1

    .line 1397
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getPrefOpenNonLcpWithLites()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_NON_LCP_ALWAYS_LITES"

    const/4 v1, 0x0

    .line 1421
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getPrefReaderAlwaysOpenExternalLink()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_READER_ALWAYS_OPEN_EXTERNAL_LINK"

    const/4 v1, 0x0

    .line 557
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getPrefReaderShowInfo()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_READER_SHOW_INFO"

    const/4 v1, 0x1

    .line 552
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getPrefRenderingEngineSelection()I
    .locals 2

    .line 495
    sget-object v0, Lde/telekom/epub/application/Globals$ReaderEngines;->AUTO:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget v0, v0, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    const-string v1, "de.telekom.epub.PREFS_RENDERING_ENGINE_SELECTION"

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getPrefResellerConfigurationFromFile()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_RESELLER_CONFIGURATION_FROM_FILE"

    const/4 v1, 0x0

    .line 562
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getPrefResellerConfigurationJSON()Ljava/lang/String;
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_APPLICATION_PROPERTIES_JSON"

    const/4 v1, 0x0

    .line 567
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPrefSelectedResellerId()I
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_SELECTED_RESELLER_ID"

    const/4 v1, -0x1

    .line 572
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getPrefSleepScreenSetting()I
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_SLEEP_SCREEN"

    const/4 v1, 0x0

    .line 471
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getPrefSleepScreenSettingCustomPicPath()Ljava/lang/String;
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_SLEEP_SCREEN_CUSTOM_IMG_PATH"

    const/4 v1, 0x0

    .line 475
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPrefSleepScreenSettingLastCustomPicPath()Ljava/lang/String;
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_SLEEP_SCREEN_LAST_CUSTOM_IMG_PATH"

    const-string v1, ""

    .line 479
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPrefSleepScreenSettingLastDefaultSleepScreenLanguage()Ljava/lang/String;
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_SLEEP_SCREEN_LAST_DEFAULT_SLEEPSCREEN_LANGUAGE"

    const-string v1, ""

    .line 487
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPrefSleepScreenSettingLastLastReadBook()Ljava/lang/String;
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_SLEEP_SCREEN_LAST_LASTREADBOOK"

    const-string v1, ""

    .line 483
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPrefSortingOption()Lde/telekom/epub/utils/OrderBy;
    .locals 2

    .line 577
    sget-object v0, Lde/telekom/epub/utils/OrderBy;->RECENT:Lde/telekom/epub/utils/OrderBy;

    invoke-virtual {v0}, Lde/telekom/epub/utils/OrderBy;->getId()I

    move-result v0

    const-string v1, "de.telekom.epub.PREFS_SORTING_OPTION"

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Lde/telekom/epub/utils/OrderBy;->getById(I)Lde/telekom/epub/utils/OrderBy;

    move-result-object v0

    return-object v0
.end method

.method public getPrefSortingOptionAuthorContent()Lde/telekom/epub/utils/OrderBy;
    .locals 2

    .line 596
    sget-object v0, Lde/telekom/epub/utils/OrderBy;->RECENT:Lde/telekom/epub/utils/OrderBy;

    .line 597
    invoke-virtual {v0}, Lde/telekom/epub/utils/OrderBy;->getId()I

    move-result v0

    const-string v1, "de.telekom.epub.PREFS_SORTING_OPTION_AUTHOR_CONTENT"

    .line 596
    invoke-direct {p0, v1, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Lde/telekom/epub/utils/OrderBy;->getById(I)Lde/telekom/epub/utils/OrderBy;

    move-result-object v0

    return-object v0
.end method

.method public getPrefSortingOptionCollectionContent()Lde/telekom/epub/utils/OrderBy;
    .locals 2

    .line 585
    sget-object v0, Lde/telekom/epub/utils/OrderBy;->RECENT:Lde/telekom/epub/utils/OrderBy;

    .line 586
    invoke-virtual {v0}, Lde/telekom/epub/utils/OrderBy;->getId()I

    move-result v0

    const-string v1, "de.telekom.epub.PREFS_SORTING_OPTION_COLLECTION_CONTENT"

    .line 585
    invoke-direct {p0, v1, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Lde/telekom/epub/utils/OrderBy;->getById(I)Lde/telekom/epub/utils/OrderBy;

    move-result-object v0

    return-object v0
.end method

.method public getPrefSortingOptionCollectionsOverview()Lde/telekom/epub/utils/OrderBy;
    .locals 2

    .line 591
    sget-object v0, Lde/telekom/epub/utils/OrderBy;->RECENT:Lde/telekom/epub/utils/OrderBy;

    .line 592
    invoke-virtual {v0}, Lde/telekom/epub/utils/OrderBy;->getId()I

    move-result v0

    const-string v1, "de.telekom.epub.PREFS_SORTING_OPTION_COLLECTIONS_OVERVIEW"

    .line 591
    invoke-direct {p0, v1, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Lde/telekom/epub/utils/OrderBy;->getById(I)Lde/telekom/epub/utils/OrderBy;

    move-result-object v0

    return-object v0
.end method

.method public getPrefUpadetReminderTimestamp()J
    .locals 3

    const-string v0, "de.telekom.epub.PREFS_UPDATE_REMINDER_TIMESTAMP"

    const-wide/16 v1, 0x0

    .line 629
    invoke-direct {p0, v0, v1, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefLong(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public getPrefUpdateMd5()Ljava/lang/String;
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_UPDATE_MD5"

    const-string v1, ""

    .line 634
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPrefUpdateType()I
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_UPDATE_TYPE"

    const/4 v1, 0x0

    .line 356
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getPrefUpdateUrl()Ljava/lang/String;
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_UPDATE_URL"

    const-string v1, ""

    .line 639
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPrefUpdateVersionName()Ljava/lang/String;
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_UPDATE_VERSION_NAME"

    const-string v1, ""

    .line 644
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPrefUpperPagingButtonFunction()I
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_UPPER_PAGING_BUTTON_FUNCTION"

    const/4 v1, -0x1

    .line 1313
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getPrefsAppproperties()I
    .locals 2

    .line 619
    invoke-static {}, Lde/telekom/epub/debug/EnvironmentConstants;->getDefaultEnvironment()I

    move-result v0

    const-string v1, "de.telekom.epub.PREFS_APP_PROPERTES"

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getPrefsRefreshrate()I
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_REFRESHRATE"

    const/4 v1, -0x1

    .line 602
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v1, :cond_2

    .line 604
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_REAGL_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 605
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_300_PPI_DEVICES()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x7fffffff

    goto :goto_0

    :cond_0
    const/16 v0, 0x3c

    goto :goto_0

    :cond_1
    const/4 v0, 0x6

    :cond_2
    :goto_0
    return v0
.end method

.method public getPresLeftHandMode()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_SETTINGS_LEFT_HAND_MODE"

    const/4 v1, 0x0

    .line 648
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public incrementMetadataDialogTimesShown()V
    .locals 2

    .line 1591
    invoke-virtual {p0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getMetadataDialogTimesShown()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    const-string v1, "de.telekom.epub.PREFS_METADATA_SYNC_DIALOG_SHOWN_TIMES"

    .line 1592
    invoke-direct {p0, v1, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIntSyncronously(Ljava/lang/String;I)V

    return-void
.end method

.method public isBatteryLowWarningAndSelectionEnabled()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_DEBUG_SHOW_BATTERY_LOW"

    const/4 v1, 0x1

    .line 1612
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isClickBotDialogEnabled()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_DEBUG_DIALOG_MODE_ENABLED"

    const/4 v1, 0x0

    .line 1445
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isDebugDialogQuickAccessButtonEnabled()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_DEBUG_DIALOG_QUICK_ACCESS"

    const/4 v1, 0x0

    .line 1469
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isDebugDialogTouchLogEnabled()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_DEBUG_DIALOG_TOUCH_LOG"

    const/4 v1, 0x0

    .line 1477
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isForcedSyncFinished()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_FORCED_SYNC_FINISHED_REPEAT"

    const/4 v1, 0x0

    .line 1575
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isHomeScreenDebugStringEnabled()Z
    .locals 2

    .line 1493
    sget-object v0, Landroid/os/Build;->TYPE:Ljava/lang/String;

    const-string v1, "eng"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Landroid/os/Build;->TYPE:Ljava/lang/String;

    const-string/jumbo v1, "user-debug"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    const-string v1, "de.telekom.epub.PREFS_DEBUG_HOMESCREEN_STRING"

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isMagnModeEnabled()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_IS_XLREADERENABLED"

    const/4 v1, 0x0

    .line 499
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isMetadataSyncFinished()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_METADATA_SYNC_FINISHED"

    const/4 v1, 0x0

    .line 1583
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isPrefDataRecoverySuccessfullyCompleted()Z
    .locals 2

    const-string v0, "de.telekom.epub.SETTING_DATA_RECOVERY_COMPLETED_SUCCESSFULLY_REPEAT"

    const/4 v1, 0x0

    .line 1409
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isPrefNewFeatureAutoSyncDialogShown()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_SETTING_NEW_FEATURE_AUTOSYNC_DIALOG_SHOWN"

    const/4 v1, 0x0

    .line 1381
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isSkotiRegistrationSkipped()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_SKOTI_REG_SKIPPED"

    const/4 v1, 0x0

    .line 1512
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isSkotiSyncPending()Z
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_SKOTI_SYNC_PENDING"

    const/4 v1, 0x0

    .line 1504
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isSupportedDomain(Ljava/lang/String;)Z
    .locals 1

    .line 262
    iget-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->idMap:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public refreshLastConnCheckMillis()V
    .locals 3

    .line 1558
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-string v2, "de.telekom.epub.PREFS_LAST_CONN_CHECK"

    .line 1559
    invoke-direct {p0, v2, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefLongSynchronously(Ljava/lang/String;J)V

    return-void
.end method

.method public refreshLastOTAMillis()V
    .locals 3

    .line 1624
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-string v2, "de.telekom.epub.PREFS_LAST_OTA_MILLIS"

    invoke-direct {p0, v2, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefLongSynchronously(Ljava/lang/String;J)V

    return-void
.end method

.method public refreshLastThrottleMillis()V
    .locals 3

    .line 1608
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-string v2, "de.telekom.epub.PREFS_LAST_DELETE_THROTTLE_MILLIS"

    invoke-direct {p0, v2, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefLong(Ljava/lang/String;J)V

    return-void
.end method

.method public removeAllBrowserCredentials()V
    .locals 4

    .line 1354
    iget-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->idMap:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1355
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".username"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    .line 1356
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".password"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    .line 1357
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".extra"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public removePref(Ljava/lang/String;)V
    .locals 1

    .line 658
    iget-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->editor:Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 659
    iget-object p1, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->editor:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public removePrefApplicationViewModeAll()V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_APPLICATION_VIEW_MODE"

    .line 674
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    const-string v0, "de.telekom.epub.PREFS_APPLICATION_VIEW_MODE_AUTHOR_CONTENT"

    .line 675
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    const-string v0, "de.telekom.epub.PREFS_APPLICATION_VIEW_MODE_COLLECTIONS_OVERVIEW"

    .line 676
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    const-string v0, "de.telekom.epub.PREFS_APPLICATION_VIEW_MODE_COLLECTION_CONTENT"

    .line 677
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    return-void
.end method

.method public removePrefCTMDay()V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_CTM_DAY"

    .line 723
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    return-void
.end method

.method public removePrefCollectionDeleteInfo()V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_COLLECTION_DELETE_INFO"

    .line 749
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    return-void
.end method

.method public removePrefCollectionRemoveTitleInfo()V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_COLLECTION_REMOVE_TITLE_INFO"

    .line 754
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    return-void
.end method

.method public removePrefCurrentPageAllTabs()V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_CURRENT_PAGE_TITLES"

    .line 776
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    const-string v0, "de.telekom.epub.PREFS_CURRENT_PAGE_AUTHORS"

    .line 777
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    const-string v0, "de.telekom.epub.PREFS_CURRENT_PAGE_COLLECTIONS"

    .line 778
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    return-void
.end method

.method public removePrefDictionaryResumeDownloadChecksum()V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_RESUME_DOWNLOAD_CHECKSUM"

    .line 686
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    return-void
.end method

.method public removePrefDictionaryResumeDownloadLastModified()V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_RESUME_DOWNLOAD_LASTMODIFIED"

    .line 691
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    return-void
.end method

.method public removePrefEPubReaderFontsize()V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_EPUB_READER_FONTSIZE"

    .line 696
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    return-void
.end method

.method public removePrefFirstTimeUsage()V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_FIRST_TIME_USAGE"

    .line 711
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    return-void
.end method

.method public removePrefHomeButtonSettingReader()V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_HOME_BUTTON_SETTING_READER"

    .line 741
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    return-void
.end method

.method public removePrefIsAutoColor()V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_IS_AUTO_COLOR"

    .line 720
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    return-void
.end method

.method public removePrefIsLoggedOutDevice()V
    .locals 1

    const/4 v0, 0x0

    .line 715
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->isDeviceLoggedOut:Ljava/lang/Boolean;

    const-string v0, "de.telekom.epub.PREFS_IS_LOGGED_OUT_DEVICE"

    .line 716
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    return-void
.end method

.method public removePrefIsPageAutoShutdownEnabled()V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_SETTINGS_PAGE_AUTO_SHUTDOWN_ENABLED"

    .line 681
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    return-void
.end method

.method public removePrefIsTap2FlipEnabled()V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_IS_TAP2FLIPENABLED"

    .line 737
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    return-void
.end method

.method public removePrefLastScreenOrientationBrowser()V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_LAST_SCREEN_ORIENTATION_BROWSER"

    .line 706
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    return-void
.end method

.method public removePrefLastScreenOrientationReader()V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_LAST_SCREEN_ORIENTATION_READER"

    .line 701
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    return-void
.end method

.method public removePrefLibraryShowFinishedReadings()V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_LIBRARAY_SHOW_FINISHED_READINGS"

    .line 669
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    return-void
.end method

.method public removePrefLibraryTab()V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_LIBRARY_TAB"

    .line 782
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    return-void
.end method

.method public removePrefReaderAlwaysOpenExternalLink()V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_READER_ALWAYS_OPEN_EXTERNAL_LINK"

    .line 786
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    return-void
.end method

.method public removePrefReaderShowInfo()V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_READER_SHOW_INFO"

    .line 727
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    return-void
.end method

.method public removePrefRefreshrate()V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_REFRESHRATE"

    .line 732
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    return-void
.end method

.method public removePrefRenderingEngineSelection()V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_RENDERING_ENGINE_SELECTION"

    .line 745
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    return-void
.end method

.method public removePrefResellerConfigurationFromFile()V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_RESELLER_CONFIGURATION_FROM_FILE"

    .line 759
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    return-void
.end method

.method public removePrefResellerConfigurationJSON()V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_APPLICATION_PROPERTIES_JSON"

    .line 764
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    return-void
.end method

.method public removePrefSortingOptionAll()V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_SORTING_OPTION"

    .line 769
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    const-string v0, "de.telekom.epub.PREFS_SORTING_OPTION_AUTHOR_CONTENT"

    .line 770
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    const-string v0, "de.telekom.epub.PREFS_SORTING_OPTION_COLLECTION_CONTENT"

    .line 771
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    const-string v0, "de.telekom.epub.PREFS_SORTING_OPTION_COLLECTIONS_OVERVIEW"

    .line 772
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    return-void
.end method

.method public removePrefUpdateMd5()V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_UPDATE_MD5"

    .line 790
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    return-void
.end method

.method public removePrefUpdateType()V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_UPDATE_TYPE"

    .line 664
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    return-void
.end method

.method public removePrefUpdateUrl()V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_UPDATE_URL"

    .line 795
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    return-void
.end method

.method public removePrefUpdateVersionName()V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_UPDATE_VERSION_NAME"

    .line 800
    invoke-virtual {p0, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removePref(Ljava/lang/String;)V

    return-void
.end method

.method public resetLastConnCheckTimeout()V
    .locals 3

    const-string v0, "de.telekom.epub.PREFS_LAST_CONN_CHECK"

    const-wide/16 v1, 0x0

    .line 1563
    invoke-direct {p0, v0, v1, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefLongSynchronously(Ljava/lang/String;J)V

    return-void
.end method

.method public resetNpsLastTimestampShown()V
    .locals 3

    const-string v0, "de.telekom.epub.PREFS_NPS_LAST_SHOWN_TST_MILLIS"

    const-wide/16 v1, -0x1

    .line 1533
    invoke-direct {p0, v0, v1, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefLong(Ljava/lang/String;J)V

    return-void
.end method

.method public setBatteryLowWarningAndSelectionEnabled(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_DEBUG_SHOW_BATTERY_LOW"

    .line 1616
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setClickBotDialogEnabled(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_DEBUG_DIALOG_MODE_ENABLED"

    .line 1441
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setCloudSyncState(I)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_CLOUD_SYNC_OPTION"

    .line 1550
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIntSyncronously(Ljava/lang/String;I)V

    return-void
.end method

.method public setDebugDialogQuickAccessButtonEnabled(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_DEBUG_DIALOG_QUICK_ACCESS"

    .line 1465
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setDebugDialogTouchLogEnabled(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_DEBUG_DIALOG_TOUCH_LOG"

    .line 1473
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setDebugSettingsLastOpenCode(Ljava/lang/String;)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_DEBUG_DIALOG_LAST_OPEN_CODE"

    .line 1481
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setForcedSyncFinished(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_FORCED_SYNC_FINISHED_REPEAT"

    .line 1571
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBooleanSynchronously(Ljava/lang/String;Z)V

    return-void
.end method

.method public setHomeScreenDebugStringEnabled(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_DEBUG_HOMESCREEN_STRING"

    .line 1489
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setLastOpenedBookInfo(Ljava/lang/String;)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_LAST_OPEND_BOOK_INFO"

    .line 1457
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setLastReaderOpenAttempt(J)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_LAST_READER_OPEN_TIMESTAMP"

    .line 1600
    invoke-direct {p0, v0, p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefLong(Ljava/lang/String;J)V

    return-void
.end method

.method public setLastUsedDebugDialogId(Ljava/lang/String;)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_LAST_USED_DEBUG_DIALOG_ID"

    .line 1433
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setLastUsedRenderingEngine(I)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_LAST_USED_ENGINE_SELECTION"

    .line 1429
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefInt(Ljava/lang/String;I)V

    return-void
.end method

.method public setMetadataSyncFinished(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_METADATA_SYNC_FINISHED"

    .line 1579
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBooleanSynchronously(Ljava/lang/String;Z)V

    return-void
.end method

.method public setNpsLastTimestampShown()V
    .locals 3

    .line 1528
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-string v2, "de.telekom.epub.PREFS_NPS_LAST_SHOWN_TST_MILLIS"

    .line 1529
    invoke-direct {p0, v2, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefLong(Ljava/lang/String;J)V

    return-void
.end method

.method public setNpsRatingShowState(I)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_NPS_RATING_SHOW_STATE"

    .line 1520
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefInt(Ljava/lang/String;I)V

    return-void
.end method

.method public setOtaGroup(Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;)V
    .locals 1

    .line 1542
    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;->ordinal()I

    move-result p1

    const-string v0, "de.telekom.epub.PREFS_OTA_GROUP"

    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIntSyncronously(Ljava/lang/String;I)V

    return-void
.end method

.method public setPrefApplicationViewMode(I)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_APPLICATION_VIEW_MODE"

    .line 805
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefInt(Ljava/lang/String;I)V

    return-void
.end method

.method public setPrefApplicationViewModeAuthorContent(I)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_APPLICATION_VIEW_MODE_AUTHOR_CONTENT"

    .line 810
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefInt(Ljava/lang/String;I)V

    return-void
.end method

.method public setPrefApplicationViewModeCollectionContent(I)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_APPLICATION_VIEW_MODE_COLLECTION_CONTENT"

    .line 815
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefInt(Ljava/lang/String;I)V

    return-void
.end method

.method public setPrefApplicationViewModeCollectionsOverview(I)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_APPLICATION_VIEW_MODE_COLLECTIONS_OVERVIEW"

    .line 820
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefInt(Ljava/lang/String;I)V

    return-void
.end method

.method public setPrefAppproperties(I)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_APP_PROPERTES"

    .line 1151
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIntSyncronously(Ljava/lang/String;I)V

    return-void
.end method

.method public setPrefAsterixTimestamp(J)V
    .locals 2

    .line 940
    iget-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->editor:Landroid/content/SharedPreferences$Editor;

    const-string v1, "de.telekom.epub.PREFS_ASTERIX_TIMESTAMP"

    invoke-interface {v0, v1, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 941
    iget-object p1, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->editor:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public setPrefAutoPagingInterval(I)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_AUTO_PAGING_INTERVAL_SECONDS"

    .line 1284
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefInt(Ljava/lang/String;I)V

    return-void
.end method

.method public setPrefBatteryLogEnabledByCustomer(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_BATTERY_LOG_ENABLED_BY_CUSTOMER"

    .line 1288
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefBrowserCredential(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 1240
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".username"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->encu:Lde/telekom/epub/utils/EncryptionUtil;

    invoke-virtual {v1, p2}, Lde/telekom/epub/utils/EncryptionUtil;->encryptMsg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, v0, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1241
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".password"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->encu:Lde/telekom/epub/utils/EncryptionUtil;

    invoke-virtual {v0, p3}, Lde/telekom/epub/utils/EncryptionUtil;->encryptMsg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p2, p3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1242
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".extra"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->encu:Lde/telekom/epub/utils/EncryptionUtil;

    invoke-virtual {p2, p4}, Lde/telekom/epub/utils/EncryptionUtil;->encryptMsg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setPrefCTMDay(I)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_CTM_DAY"

    .line 1094
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefInt(Ljava/lang/String;I)V

    return-void
.end method

.method public setPrefCollectionDeleteInfo(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_COLLECTION_DELETE_INFO"

    .line 849
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefCollectionRemoveTitleInfo(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_COLLECTION_REMOVE_TITLE_INFO"

    .line 854
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefCountrySelection(Ljava/lang/String;)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_COUNTY_SELECTION"

    .line 859
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefStringWithoutThread(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setPrefCurrentPageAuthors(I)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_CURRENT_PAGE_AUTHORS"

    .line 1016
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefInt(Ljava/lang/String;I)V

    return-void
.end method

.method public setPrefCurrentPageCollections(I)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_CURRENT_PAGE_COLLECTIONS"

    .line 1024
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefInt(Ljava/lang/String;I)V

    return-void
.end method

.method public setPrefCurrentPageTitles(I)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_CURRENT_PAGE_TITLES"

    .line 1020
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefInt(Ljava/lang/String;I)V

    return-void
.end method

.method public setPrefDataRecoverySuccessfullyCompleted(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.SETTING_DATA_RECOVERY_COMPLETED_SUCCESSFULLY_REPEAT"

    .line 1405
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefDataRecoveryUploadedList(Ljava/lang/String;)V
    .locals 1

    const-string v0, "de.telekom.epub.SETTING_DATA_RECOVERY_UPLOADED_LIST_REPEAT"

    .line 1413
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setPrefDictionaryRefreshFromBackend(Z)V
    .locals 2

    .line 864
    iget-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->editor:Landroid/content/SharedPreferences$Editor;

    const-string v1, "de.telekom.epub.PREFS_DICTIONARY_REFRESH_FROM_BACKEND"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 865
    iget-object p1, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->editor:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public setPrefDictionaryResumeDownloadChecksum(Ljava/lang/String;)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_RESUME_DOWNLOAD_CHECKSUM"

    .line 870
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setPrefDictionaryResumeDownloadLastModified(J)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_RESUME_DOWNLOAD_LASTMODIFIED"

    .line 875
    invoke-direct {p0, v0, p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefLong(Ljava/lang/String;J)V

    return-void
.end method

.method public setPrefEPubApplicationVersionCodeStore(I)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_EPUB_APPLICATION_VERSION_CODE_STORE"

    .line 880
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefInt(Ljava/lang/String;I)V

    return-void
.end method

.method public setPrefEPubReaderFontsize(I)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_EPUB_READER_FONTSIZE"

    .line 890
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefInt(Ljava/lang/String;I)V

    return-void
.end method

.method public setPrefExternalSdMountedWithPC(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_EXTERNAL_SD_MOUNTED_WITH_PC"

    .line 907
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefFamilySharingOwner(Lde/telekom/epub/business/models/familysharing/MemberData;)V
    .locals 2

    .line 1376
    iget-object v0, p1, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    const-string v1, "de.telekom.epub.SETTING_FAMILY_SHARING_NICK_ID"

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1377
    iget-object p1, p1, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    const-string v0, "de.telekom.epub.SETTING_FAMILY_SHARING_NICK"

    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setPrefFirstTimeUsage(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_FIRST_TIME_USAGE"

    .line 917
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBooleanSynchronously(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefHomeButtonSettingReader(I)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_HOME_BUTTON_SETTING_READER"

    .line 1041
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefInt(Ljava/lang/String;I)V

    return-void
.end method

.method public setPrefHomeGesture(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_HOME_GESTURE"

    .line 1254
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefHomescreenDictionaryCheckTimestamp(J)V
    .locals 2

    .line 922
    iget-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->editor:Landroid/content/SharedPreferences$Editor;

    const-string v1, "de.telekom.epub.PREFS_HOMESCREEN_DICTIONARY_CHECK_TIMESTAMP"

    invoke-interface {v0, v1, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 924
    iget-object p1, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->editor:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public setPrefHomescreenMetadataCleanupTimestamp(J)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_HOMESCREEN_CLEANUP_METADATA_TIMESTAMP"

    .line 929
    invoke-direct {p0, v0, p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefLong(Ljava/lang/String;J)V

    return-void
.end method

.method public setPrefHomescreenSyncTimestamp(J)V
    .locals 2

    .line 935
    iget-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->editor:Landroid/content/SharedPreferences$Editor;

    const-string v1, "de.telekom.epub.PREFS_HOMESCREEN_SYNC_TIMESTAMP"

    invoke-interface {v0, v1, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 936
    iget-object p1, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->editor:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public setPrefHomescreenUpdateCheckTimestamp(J)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_HOMESCREEN_UPDATE_CHECK_TIMESTAMP"

    .line 945
    invoke-direct {p0, v0, p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefLong(Ljava/lang/String;J)V

    return-void
.end method

.method public setPrefIsAutoColor(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_IS_AUTO_COLOR"

    .line 1090
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefIsAutoTime(Z)V
    .locals 1

    .line 969
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->useAutoTime:Ljava/lang/Boolean;

    const-string v0, "de.telekom.epub.PREFS_SETTINGS_USE_TIME_AUTO"

    .line 970
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefIsBatteryLogEnabled(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_SETTINGS_IS_BATTERY_LOG_ENABLED"

    .line 979
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefIsBrightnessScalaExtended(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_SETTINGS_IS_BRIGHTNESS_SCALA_EXTENDED"

    .line 975
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefIsEndlessReadModeEnabled(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_ENDLESS_READ_MODE"

    .line 1453
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefIsFamilySharingMinimalSetupDone(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.SETTING_FAMILY_SHARING_SETUP_DONE"

    .line 1367
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefIsInvertedPageButtonEnabled(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_IS_INVERTED_PAGING_BUTTONS"

    .line 1037
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefIsLoggedOutDevice(Z)V
    .locals 1

    .line 1085
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->isDeviceLoggedOut:Ljava/lang/Boolean;

    const-string v0, "de.telekom.epub.PREFS_IS_LOGGED_OUT_DEVICE"

    .line 1086
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefIsPageAutoShutdownEnabled(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_SETTINGS_PAGE_AUTO_SHUTDOWN_ENABLED"

    .line 1103
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefIsPosModeActive(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_POS_MODE"

    .line 1065
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefIsRebrandableDevice(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_IS_REBRANDABLE_DEVICE"

    .line 984
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefIsRebrandableDeviceResellerConfig(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_IS_REBRANDABLE_DEVICE_RESELLER_CONFIG"

    .line 989
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefIsServerTimeRequested(Z)V
    .locals 1

    .line 995
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->isServerTimeRequested:Ljava/lang/Boolean;

    const-string v0, "de.telekom.epub.PREFS_SETTINGS_IS_SERVER_TIME_REQUESTED"

    .line 996
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefIsTap2FlipEnabled(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_IS_TAP2FLIPENABLED"

    .line 1028
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefIsUpdateResume(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_UPDATE_RESUME"

    .line 1081
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefIsWifiActive(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_SETTINGS_WIFI_IS_ACTIVE"

    .line 1099
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefIsWifiConnected(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_SETTINGS_WIFI_IS_CONNECTED"

    .line 1108
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefLastFailedWifiConnection(J)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_SETTINGS_LAST_FAILED_WIFI_CONNECTION"

    .line 1113
    invoke-direct {p0, v0, p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefLong(Ljava/lang/String;J)V

    return-void
.end method

.method public setPrefLastScreenOrientationBrowser(I)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_LAST_SCREEN_ORIENTATION_BROWSER"

    .line 902
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefInt(Ljava/lang/String;I)V

    return-void
.end method

.method public setPrefLastScreenOrientationReader(I)V
    .locals 1

    if-ltz p1, :cond_0

    const-string v0, "de.telekom.epub.PREFS_LAST_SCREEN_ORIENTATION_READER"

    .line 896
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefInt(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method public setPrefLastServerTimeRequested(J)V
    .locals 1

    .line 1000
    iput-wide p1, p0, Lde/telekom/epub/application/ApplicationPreferencesManager;->lastServerTimeRequested:J

    const-string v0, "de.telekom.epub.PREFS_SETTINGS_LAST_SERVER_TIME_REQUEST"

    .line 1001
    invoke-direct {p0, v0, p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefLong(Ljava/lang/String;J)V

    return-void
.end method

.method public setPrefLastSleepScreenSettingCustomPicPath(Ljava/lang/String;)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_SLEEP_SCREEN_LAST_CUSTOM_IMG_PATH"

    .line 1053
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setPrefLcpLitesAsked(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_LCP_LITES_ASKED"

    .line 1393
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefLeftHandMode(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_SETTINGS_LEFT_HAND_MODE"

    .line 1236
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefLibraryShowFinishedReadings(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_LIBRARAY_SHOW_FINISHED_READINGS"

    .line 304
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefLibraryTab(I)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_LIBRARY_TAB"

    .line 1012
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefInt(Ljava/lang/String;I)V

    return-void
.end method

.method public setPrefLightGesture(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_LIGHT_GESTURE"

    .line 1246
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefLowerPagingButtonFunction(I)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_LOWER_PAGING_BUTTON_FUNCTION"

    .line 1264
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefInt(Ljava/lang/String;I)V

    return-void
.end method

.method public setPrefMtpInfo(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_MTP_SHOW_INFO"

    .line 1500
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBooleanSynchronously(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefNewFeatureAutoSyncDialogShown()V
    .locals 2

    const-string v0, "de.telekom.epub.PREFS_SETTING_NEW_FEATURE_AUTOSYNC_DIALOG_SHOWN"

    const/4 v1, 0x1

    .line 1385
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefNightmodeEnabled(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_IS_NIGHTMODEENABLED"

    .line 1077
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefOpenLcpWithLites(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_LCP_ALWAYS_LITES"

    .line 1401
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefOpenNonLcpWithLites(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_NON_LCP_ALWAYS_LITES"

    .line 1425
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefReaderAlwaysOpenExternalLink(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_READER_ALWAYS_OPEN_EXTERNAL_LINK"

    .line 1141
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBooleanSynchronously(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefReaderShowInfo(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_READER_SHOW_INFO"

    .line 1136
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBooleanSynchronously(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefRefreshrate(I)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_REFRESHRATE"

    .line 1146
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefInt(Ljava/lang/String;I)V

    return-void
.end method

.method public setPrefResellerConfigurationFromFile(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_RESELLER_CONFIGURATION_FROM_FILE"

    .line 1156
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefResellerConfigurationJSON(Ljava/lang/String;)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_APPLICATION_PROPERTIES_JSON"

    .line 1161
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setPrefSelectedResellerId(I)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_SELECTED_RESELLER_ID"

    .line 1166
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIntSyncronously(Ljava/lang/String;I)V

    return-void
.end method

.method public setPrefSleepScreenSetting(I)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_SLEEP_SCREEN"

    .line 1045
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefInt(Ljava/lang/String;I)V

    return-void
.end method

.method public setPrefSleepScreenSettingCustomPicPath(Ljava/lang/String;)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_SLEEP_SCREEN_CUSTOM_IMG_PATH"

    .line 1049
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setPrefSleepScreenSettingLastDefaultSleepScreenLanguage(Ljava/lang/String;)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_SLEEP_SCREEN_LAST_DEFAULT_SLEEPSCREEN_LANGUAGE"

    .line 1061
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setPrefSleepScreenSettingLastLastReadBook(Ljava/lang/String;)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_SLEEP_SCREEN_LAST_LASTREADBOOK"

    .line 1057
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setPrefSortingOption(Lde/telekom/epub/utils/OrderBy;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 1175
    invoke-virtual {p1}, Lde/telekom/epub/utils/OrderBy;->getId()I

    move-result p1

    const-string v0, "de.telekom.epub.PREFS_SORTING_OPTION"

    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefInt(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method public setPrefSortingOptionAuthorContent(Lde/telekom/epub/utils/OrderBy;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 1195
    invoke-virtual {p1}, Lde/telekom/epub/utils/OrderBy;->getId()I

    move-result p1

    const-string v0, "de.telekom.epub.PREFS_SORTING_OPTION_AUTHOR_CONTENT"

    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefInt(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method public setPrefSortingOptionCollectionContent(Lde/telekom/epub/utils/OrderBy;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 1182
    invoke-virtual {p1}, Lde/telekom/epub/utils/OrderBy;->getId()I

    move-result p1

    const-string v0, "de.telekom.epub.PREFS_SORTING_OPTION_COLLECTION_CONTENT"

    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefInt(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method public setPrefSortingOptionCollectionsOverview(Lde/telekom/epub/utils/OrderBy;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 1189
    invoke-virtual {p1}, Lde/telekom/epub/utils/OrderBy;->getId()I

    move-result p1

    const-string v0, "de.telekom.epub.PREFS_SORTING_OPTION_COLLECTIONS_OVERVIEW"

    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefInt(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method public setPrefUpdateMd5(Ljava/lang/String;)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_UPDATE_MD5"

    .line 1223
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setPrefUpdateReminderTimestamp(J)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_UPDATE_REMINDER_TIMESTAMP"

    .line 1218
    invoke-direct {p0, v0, p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefLong(Ljava/lang/String;J)V

    return-void
.end method

.method public setPrefUpdateType(I)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_UPDATE_TYPE"

    .line 885
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefInt(Ljava/lang/String;I)V

    return-void
.end method

.method public setPrefUpdateUrl(Ljava/lang/String;)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_UPDATE_URL"

    .line 1227
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setPrefUpdateVersionName(Ljava/lang/String;)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_UPDATE_VERSION_NAME"

    .line 1232
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setPrefUpperPagingButtonFunction(I)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_UPPER_PAGING_BUTTON_FUNCTION"

    .line 1274
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefInt(Ljava/lang/String;I)V

    return-void
.end method

.method public setPrefXlReaderEnabled(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_IS_XLREADERENABLED"

    .line 1073
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public setPrefsRenderingEngineSelection(I)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_RENDERING_ENGINE_SELECTION"

    .line 1069
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefInt(Ljava/lang/String;I)V

    return-void
.end method

.method public setSkotiRegistrationSkipped(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_SKOTI_REG_SKIPPED"

    .line 1516
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBooleanSynchronously(Ljava/lang/String;Z)V

    return-void
.end method

.method public setSkotiSyncPending(Z)V
    .locals 1

    const-string v0, "de.telekom.epub.PREFS_SKOTI_SYNC_PENDING"

    .line 1508
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBooleanSynchronously(Ljava/lang/String;Z)V

    return-void
.end method
