.class public Lde/telekom/epub/application/Constants;
.super Ljava/lang/Object;
.source "Constants.java"


# static fields
.field public static final ASSETS_FILE_DIR:Ljava/lang/String; = "files"

.field public static final DEFAULT_FONT_SIZE_CATEGORY:Lde/telekom/epub/ui/types/FontSizeCategory;

.field public static final EPUB_FASTTURN_REFRESH_DELAY:I = 0x5dc

.field public static final EPUB_FASTTURN_THRESHOLD:J = 0x5dcL

.field public static EPUB_FONTSIZE_ARRAY:[I = null

.field public static final EXPECTED_SDCARD_CAPACITY_EPUB_DOWNLOAD:J = 0x5a00000L

.field public static final EXPECTED_SDCARD_CAPACITY_PDF_DOWNLOAD:J = 0x9600000L

.field public static final HTTP_TIMEOUT:I = 0x4e20

.field public static final INTERNET_CONNECTION_TEST_GOOGLE_URL:Ljava/lang/String; = "http://clients3.google.com/generate_204"

.field public static final INTERVAL_CLEAN_STALE_METADATA_TIMESTAMP:J = 0x3ae6bc400L

.field public static final IS_READIUM_DEFAULT_ENGINE:Z = false

.field public static final LOAN_STATE_INFO_BACKGROUND_TRANSPARENCY_FACTOR:F = 0.85f

.field public static final LOG_ALL:I = 0x2

.field public static final LOG_ERRORS:I = 0x0

.field public static final MIN_REQUIRED_SDCARD_CAPACITY:J = 0xf00000L

.field public static final NETWORK_CHECK_HTTP_TIMEOUT:I = 0x2328

.field public static final NUMBER_OF_WALLED_GARDEN_CHECKS:I = 0xb4

.field public static final OPEN_SOURCE_LICENCES_FILE_NAME:Ljava/lang/String; = "licenses.epub"

.field public static final PREINSTALLED_CONTENT_FILENAMES_GERMANY_SHINE:[Ljava/lang/String;

.field public static final PREINSTALLED_CONTENT_FILENAMES_GERMANY_SHINE_ADDITIONAL_FOR_REAGL:[Ljava/lang/String;

.field public static final PREINSTALLED_CONTENT_FILENAME_BELGIUM_SHINE_OLD:Ljava/lang/String; = "demo1.epub"

.field public static final PREINSTALLED_CONTENT_FILENAME_GERMANY_WOLFSBLUT:Ljava/lang/String; = "Wolfsblut - Jack London.epub"

.field public static final READING_RROGRESSBAR_MAX_PAGES:I = 0x2bc

.field public static final SHAREDPREFS:Ljava/lang/String; = "ePub"

.field public static final SHOW_PROGRESS_DIALOG_DELAY:I = 0x3e8

.field public static final SYSTEM_DELIVERABLE_ID_PREFIX:Ljava/lang/String; = "systemDoc_"

.field public static final TIMEOUT_DOWNLOAD_CONTENT_DATA:I = 0xea60

.field public static final TIMESPAN_BETWEEN_TWO_INTERNET_CONNECTION_CHECKS:I = 0x2bf20

.field public static final TIMESPAN_BETWEEN_TWO_WALLED_GARDEN_CHECKS:I = 0x3e8


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 16
    sget-object v0, Lde/telekom/epub/ui/types/FontSizeCategory;->M:Lde/telekom/epub/ui/types/FontSizeCategory;

    sput-object v0, Lde/telekom/epub/application/Constants;->DEFAULT_FONT_SIZE_CATEGORY:Lde/telekom/epub/ui/types/FontSizeCategory;

    const-string v0, "Wolfsblut - Jack London.epub"

    .line 26
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/application/Constants;->PREINSTALLED_CONTENT_FILENAMES_GERMANY_SHINE:[Ljava/lang/String;

    const-string v0, "Kosmos_Die_drei_Ausrufezeichen_SOS_per_GPS.epub"

    const-string v1, "Aufbau_Das_Geheimnis_der_Templer.epub"

    const-string v2, "Bastei_Lubbe_Im_Land_des_Korallenbaums.epub"

    const-string v3, "EPUBLI_Geschichten_zum_Vorlesen_Gutenachtgeschichten.epub"

    .line 33
    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/application/Constants;->PREINSTALLED_CONTENT_FILENAMES_GERMANY_SHINE_ADDITIONAL_FOR_REAGL:[Ljava/lang/String;

    const/16 v0, 0xb

    new-array v0, v0, [I

    .line 56
    fill-array-data v0, :array_0

    sput-object v0, Lde/telekom/epub/application/Constants;->EPUB_FONTSIZE_ARRAY:[I

    return-void

    :array_0
    .array-data 4
        0x10
        0x12
        0x14
        0x17
        0x1a
        0x1f
        0x26
        0x30
        0x40
        0x52
        0x66
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
