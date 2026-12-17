.class public Lde/telekom/epub/application/SDCardHelper;
.super Ljava/lang/Object;
.source "SDCardHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;,
        Lde/telekom/epub/application/SDCardHelper$DecompressionProgressChangedListener;
    }
.end annotation


# static fields
.field private static final APP_FOLDER_NAME:Ljava/lang/String; = ".tolino"

.field private static final BUFFER_SIZE:I = 0x800

.field public static final CONTENT_FOLDER_NAME_ADE:Ljava/lang/String; = "Digital Editions"

.field public static final CTM_CURVE:Ljava/lang/String; = "ctm.csv"

.field public static final CTM_REDUCTION:Ljava/lang/String; = "ctm-limits.txt"

.field public static final FILE_APPDIR:Ljava/io/File;

.field public static final FILE_APPDIR_EXT:Ljava/io/File;

.field public static final FILE_BITMAP:Ljava/io/File;

.field public static final FILE_BITMAP_EXT:Ljava/io/File;

.field public static final FILE_BITMAP_ORIGINAL:Ljava/io/File;

.field public static final FILE_CSSDIR:Ljava/io/File;

.field public static final FILE_CTM_CURVE:Ljava/io/File;

.field public static final FILE_CTM_REDUCTION:Ljava/io/File;

.field public static final FILE_DICTIONARIES:Ljava/io/File;

.field public static final FILE_DOCUMENTS:Ljava/io/File;

.field public static final FILE_DOCUMENTS_EXT:Ljava/io/File;

.field public static final FILE_EPUBDIR:Ljava/io/File;

.field public static final FILE_EPUBDIR_EXT:Ljava/io/File;

.field public static final FILE_EXTRACTS:Ljava/io/File;

.field public static final FILE_EXTRACTS_EXT:Ljava/io/File;

.field public static final FILE_FONTSDIR:Ljava/io/File;

.field public static final FILE_HOTEL_MODE:Ljava/io/File;

.field public static final FILE_HYPHENDICTDIR:Ljava/io/File;

.field public static final FILE_PDFDIR:Ljava/io/File;

.field public static final FILE_PDFDIR_EXT:Ljava/io/File;

.field public static final FILE_READER_CLIPPING:Ljava/io/File;

.field public static final FILE_REPORTS_DIR:Ljava/io/File;

.field public static final FILE_SCREENSHOTS:Ljava/io/File;

.field public static final FILE_SLIDESHOWDIR:Ljava/io/File;

.field public static final FILE_TXTDIR:Ljava/io/File;

.field public static final FILE_TXTDIR_EXT:Ljava/io/File;

.field public static final FILE_USER_CONTENT_BOOKS:Ljava/io/File;

.field public static final FILE_USER_CONTENT_BOOKS_EXT:Ljava/io/File;

.field public static final FILE_USER_CONTENT_BOOKS_PREINSTALLED:Ljava/io/File;

.field public static final FILE_USER_CONTENT_DOWNLOADS:Ljava/io/File;

.field public static final FILE_USER_CONTENT_SLEEPSCREEN:Ljava/io/File;

.field public static final FILE_USER_SCREENSHOT_FOLDER_NAME:Ljava/io/File;

.field private static final LOG_TAG:Ljava/lang/String;

.field public static final SYSTEM_FOLDER_NAME_CONTENT_DEMO:Ljava/lang/String; = "demo"

.field public static final SYSTEM_FOLDER_NAME_CONTENT_HELP:Ljava/lang/String; = "help"

.field public static final SYSTEM_FOLDER_NAME_DEFAULT_CONTENT_PREFIX:Ljava/lang/String; = "content"

.field public static final SYSTEM_FOLDER_NAME_SLEEPSCREEN:Ljava/lang/String; = "DCIM"

.field public static final SYSTEM_PATH_TO_MEDIA_PREINSTALLED:Ljava/lang/String; = "/system/media/preinstalled/"

.field public static final USER_CONTENT_FOLDER_NAME_BOOKS:Ljava/lang/String; = "Books"

.field public static final USER_CONTENT_FOLDER_NAME_BOOKS_PREINSTALLED:Ljava/lang/String;

.field public static final USER_CONTENT_FOLDER_NAME_DOWNLOADS:Ljava/lang/String; = "Downloads"

.field public static final USER_CONTENT_FOLDER_NAME_PREINSTALLED:Ljava/lang/String; = "Preinstalled"

.field public static final USER_SCREENSHOT_FOLDER_NAME:Ljava/lang/String; = "DCIM"

.field private static hideThread:Ljava/lang/Thread;

.field private static sdCardExtRoot:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 49
    const-class v0, Lde/telekom/epub/application/SDCardHelper;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->LOG_TAG:Ljava/lang/String;

    .line 57
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Books"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "Preinstalled"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->USER_CONTENT_FOLDER_NAME_BOOKS_PREINSTALLED:Ljava/lang/String;

    .line 75
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lde/telekom/epub/application/SDCardHelper;->getPathSdcardRoot()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".tolino"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR:Ljava/io/File;

    .line 78
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 79
    invoke-static {}, Lde/telekom/epub/application/SDCardHelper;->getPathSdcardExtRoot()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR_EXT:Ljava/io/File;

    .line 81
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR:Ljava/io/File;

    .line 82
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "epub"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_EPUBDIR:Ljava/io/File;

    .line 84
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR_EXT:Ljava/io/File;

    .line 85
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_EPUBDIR_EXT:Ljava/io/File;

    .line 87
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lde/telekom/epub/application/SDCardHelper;->getPathSdcardRoot()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "fonts"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_FONTSDIR:Ljava/io/File;

    .line 90
    new-instance v0, Ljava/io/File;

    sget-object v2, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR:Ljava/io/File;

    const-string v3, "hyphenDicts"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_HYPHENDICTDIR:Ljava/io/File;

    .line 93
    new-instance v0, Ljava/io/File;

    sget-object v2, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR:Ljava/io/File;

    const-string v3, "css"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_CSSDIR:Ljava/io/File;

    .line 95
    new-instance v0, Ljava/io/File;

    sget-object v2, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR:Ljava/io/File;

    const-string v3, "screenshots"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_SCREENSHOTS:Ljava/io/File;

    .line 97
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lde/telekom/epub/application/SDCardHelper;->getPathSdcardRoot()Ljava/lang/String;

    move-result-object v2

    const-string v3, "posdemo"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_SLIDESHOWDIR:Ljava/io/File;

    .line 99
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lde/telekom/epub/application/SDCardHelper;->getPathSdcardRoot()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "hotelMode"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_HOTEL_MODE:Ljava/io/File;

    .line 102
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR:Ljava/io/File;

    .line 103
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "pdf"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_PDFDIR:Ljava/io/File;

    .line 105
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR_EXT:Ljava/io/File;

    .line 106
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_PDFDIR_EXT:Ljava/io/File;

    .line 108
    new-instance v0, Ljava/io/File;

    sget-object v2, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR:Ljava/io/File;

    sget-object v3, Lde/telekom/epub/business/types/DocumentType;->txt:Lde/telekom/epub/business/types/DocumentType;

    .line 109
    invoke-virtual {v3}, Lde/telekom/epub/business/types/DocumentType;->getFileExt()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_TXTDIR:Ljava/io/File;

    .line 111
    new-instance v0, Ljava/io/File;

    sget-object v2, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR_EXT:Ljava/io/File;

    sget-object v3, Lde/telekom/epub/business/types/DocumentType;->txt:Lde/telekom/epub/business/types/DocumentType;

    .line 112
    invoke-virtual {v3}, Lde/telekom/epub/business/types/DocumentType;->getFileExt()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_TXTDIR_EXT:Ljava/io/File;

    .line 114
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR:Ljava/io/File;

    .line 115
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "cover_images"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_BITMAP:Ljava/io/File;

    .line 117
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR_EXT:Ljava/io/File;

    .line 118
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_BITMAP_EXT:Ljava/io/File;

    .line 120
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR:Ljava/io/File;

    .line 121
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "cover_images_original"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_BITMAP_ORIGINAL:Ljava/io/File;

    .line 123
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR:Ljava/io/File;

    .line 124
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "documents"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_DOCUMENTS:Ljava/io/File;

    .line 126
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR:Ljava/io/File;

    .line 127
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "extracts"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_EXTRACTS:Ljava/io/File;

    .line 128
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR:Ljava/io/File;

    .line 129
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "dictionaries"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_DICTIONARIES:Ljava/io/File;

    .line 131
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR_EXT:Ljava/io/File;

    .line 132
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_DOCUMENTS_EXT:Ljava/io/File;

    .line 134
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR_EXT:Ljava/io/File;

    .line 135
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_EXTRACTS_EXT:Ljava/io/File;

    .line 137
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lde/telekom/epub/application/SDCardHelper;->getPathSdcardRoot()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_USER_CONTENT_BOOKS:Ljava/io/File;

    .line 140
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lde/telekom/epub/application/SDCardHelper;->getPathSdcardRoot()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lde/telekom/epub/application/SDCardHelper;->USER_CONTENT_FOLDER_NAME_BOOKS_PREINSTALLED:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_USER_CONTENT_BOOKS_PREINSTALLED:Ljava/io/File;

    .line 142
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lde/telekom/epub/application/SDCardHelper;->getPathSdcardRoot()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "DCIM"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_USER_CONTENT_SLEEPSCREEN:Ljava/io/File;

    .line 144
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lde/telekom/epub/application/SDCardHelper;->getPathSdcardExtRoot()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_USER_CONTENT_BOOKS_EXT:Ljava/io/File;

    .line 147
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lde/telekom/epub/application/SDCardHelper;->getPathSdcardRoot()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "Downloads"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_USER_CONTENT_DOWNLOADS:Ljava/io/File;

    .line 149
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lde/telekom/epub/application/SDCardHelper;->getPathSdcardRoot()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".reports"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_REPORTS_DIR:Ljava/io/File;

    .line 150
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lde/telekom/epub/application/SDCardHelper;->getPathSdcardRoot()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "notes.txt"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_READER_CLIPPING:Ljava/io/File;

    .line 152
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lde/telekom/epub/application/SDCardHelper;->getPathSdcardRoot()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_USER_SCREENSHOT_FOLDER_NAME:Ljava/io/File;

    .line 154
    new-instance v0, Ljava/io/File;

    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR:Ljava/io/File;

    const-string v2, "ctm.csv"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_CTM_CURVE:Ljava/io/File;

    .line 156
    new-instance v0, Ljava/io/File;

    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR:Ljava/io/File;

    const-string v2, "ctm-limits.txt"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_CTM_REDUCTION:Ljava/io/File;

    const/4 v0, 0x0

    .line 159
    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->hideThread:Ljava/lang/Thread;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static check(Ljava/io/File;Z)V
    .locals 0

    if-nez p0, :cond_0

    .line 164
    invoke-static {p1}, Lde/telekom/epub/application/SDCardHelper;->checkAndEstablishDirectoryAvailability(Z)Z

    :cond_0
    return-void
.end method

.method public static checkAndEstablishDirectoryAvailability(Z)Z
    .locals 3

    .line 179
    invoke-static {p0}, Lde/telekom/epub/utils/SDCardChecker;->isSdcardAccessible(Z)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    if-eqz p0, :cond_0

    return v1

    :cond_0
    const/4 v2, 0x1

    if-nez v0, :cond_2

    if-nez p0, :cond_2

    .line 186
    invoke-static {v2}, Lde/telekom/epub/utils/SDCardChecker;->isSdcardAccessible(Z)Z

    move-result p0

    if-nez p0, :cond_1

    return v1

    :cond_1
    const/4 p0, 0x1

    :cond_2
    if-eqz p0, :cond_3

    .line 193
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR:Ljava/io/File;

    invoke-static {p0}, Lde/telekom/epub/application/SDCardHelper;->checkAndEstablishSingleDirectoryAvailability(Ljava/io/File;)Z

    .line 194
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_BITMAP:Ljava/io/File;

    invoke-static {p0}, Lde/telekom/epub/application/SDCardHelper;->checkAndEstablishSingleDirectoryAvailability(Ljava/io/File;)Z

    .line 195
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_EPUBDIR:Ljava/io/File;

    invoke-static {p0}, Lde/telekom/epub/application/SDCardHelper;->checkAndEstablishSingleDirectoryAvailability(Ljava/io/File;)Z

    .line 196
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_FONTSDIR:Ljava/io/File;

    invoke-static {p0}, Lde/telekom/epub/application/SDCardHelper;->checkAndEstablishSingleDirectoryAvailability(Ljava/io/File;)Z

    .line 197
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_HYPHENDICTDIR:Ljava/io/File;

    invoke-static {p0}, Lde/telekom/epub/application/SDCardHelper;->checkAndEstablishSingleDirectoryAvailability(Ljava/io/File;)Z

    .line 198
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_CSSDIR:Ljava/io/File;

    invoke-static {p0}, Lde/telekom/epub/application/SDCardHelper;->checkAndEstablishSingleDirectoryAvailability(Ljava/io/File;)Z

    .line 199
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_SCREENSHOTS:Ljava/io/File;

    invoke-static {p0}, Lde/telekom/epub/application/SDCardHelper;->checkAndEstablishSingleDirectoryAvailability(Ljava/io/File;)Z

    .line 200
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_BITMAP_ORIGINAL:Ljava/io/File;

    invoke-static {p0}, Lde/telekom/epub/application/SDCardHelper;->checkAndEstablishSingleDirectoryAvailability(Ljava/io/File;)Z

    .line 201
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_PDFDIR:Ljava/io/File;

    invoke-static {p0}, Lde/telekom/epub/application/SDCardHelper;->checkAndEstablishSingleDirectoryAvailability(Ljava/io/File;)Z

    .line 202
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_TXTDIR:Ljava/io/File;

    invoke-static {p0}, Lde/telekom/epub/application/SDCardHelper;->checkAndEstablishSingleDirectoryAvailability(Ljava/io/File;)Z

    .line 203
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_DOCUMENTS:Ljava/io/File;

    invoke-static {p0}, Lde/telekom/epub/application/SDCardHelper;->checkAndEstablishSingleDirectoryAvailability(Ljava/io/File;)Z

    .line 204
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_EXTRACTS:Ljava/io/File;

    invoke-static {p0}, Lde/telekom/epub/application/SDCardHelper;->checkAndEstablishSingleDirectoryAvailability(Ljava/io/File;)Z

    .line 205
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_REPORTS_DIR:Ljava/io/File;

    invoke-static {p0}, Lde/telekom/epub/application/SDCardHelper;->checkAndEstablishSingleDirectoryAvailability(Ljava/io/File;)Z

    .line 206
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_DICTIONARIES:Ljava/io/File;

    invoke-static {p0}, Lde/telekom/epub/application/SDCardHelper;->checkAndEstablishSingleDirectoryAvailability(Ljava/io/File;)Z

    .line 207
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_USER_CONTENT_BOOKS:Ljava/io/File;

    invoke-static {p0}, Lde/telekom/epub/application/SDCardHelper;->checkAndEstablishSingleDirectoryAvailability(Ljava/io/File;)Z

    .line 208
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_USER_CONTENT_BOOKS_PREINSTALLED:Ljava/io/File;

    invoke-static {p0}, Lde/telekom/epub/application/SDCardHelper;->checkAndEstablishSingleDirectoryAvailability(Ljava/io/File;)Z

    .line 209
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_USER_CONTENT_DOWNLOADS:Ljava/io/File;

    invoke-static {p0}, Lde/telekom/epub/application/SDCardHelper;->checkAndEstablishSingleDirectoryAvailability(Ljava/io/File;)Z

    goto :goto_0

    .line 211
    :cond_3
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR_EXT:Ljava/io/File;

    invoke-static {p0}, Lde/telekom/epub/application/SDCardHelper;->checkAndEstablishSingleDirectoryAvailability(Ljava/io/File;)Z

    .line 212
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_BITMAP_EXT:Ljava/io/File;

    invoke-static {p0}, Lde/telekom/epub/application/SDCardHelper;->checkAndEstablishSingleDirectoryAvailability(Ljava/io/File;)Z

    .line 213
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_EPUBDIR_EXT:Ljava/io/File;

    invoke-static {p0}, Lde/telekom/epub/application/SDCardHelper;->checkAndEstablishSingleDirectoryAvailability(Ljava/io/File;)Z

    .line 214
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_PDFDIR_EXT:Ljava/io/File;

    invoke-static {p0}, Lde/telekom/epub/application/SDCardHelper;->checkAndEstablishSingleDirectoryAvailability(Ljava/io/File;)Z

    .line 215
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_TXTDIR_EXT:Ljava/io/File;

    invoke-static {p0}, Lde/telekom/epub/application/SDCardHelper;->checkAndEstablishSingleDirectoryAvailability(Ljava/io/File;)Z

    .line 216
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_DOCUMENTS_EXT:Ljava/io/File;

    invoke-static {p0}, Lde/telekom/epub/application/SDCardHelper;->checkAndEstablishSingleDirectoryAvailability(Ljava/io/File;)Z

    .line 217
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_EXTRACTS_EXT:Ljava/io/File;

    invoke-static {p0}, Lde/telekom/epub/application/SDCardHelper;->checkAndEstablishSingleDirectoryAvailability(Ljava/io/File;)Z

    :goto_0
    return v2
.end method

.method public static checkAndEstablishSingleDirectoryAvailability(Ljava/io/File;)Z
    .locals 3

    .line 226
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 227
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_2

    .line 228
    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Already exists. No need to create directory "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 230
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-nez v0, :cond_1

    .line 231
    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Error creating directory "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    goto :goto_1

    .line 233
    :cond_1
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_2

    .line 234
    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " directory successfully created."

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private static createDir(Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 241
    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 242
    :cond_0
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Can\'t create dir "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static decompressArchiveFile(Ljava/lang/String;Ljava/lang/String;ZLde/telekom/epub/application/SDCardHelper$DecompressionProgressChangedListener;)Z
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    const/4 v3, 0x0

    if-eqz v0, :cond_d

    if-nez v1, :cond_0

    goto/16 :goto_d

    :cond_0
    const/4 v4, 0x0

    const/16 v5, 0x800

    new-array v6, v5, [B

    .line 267
    :try_start_0
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 268
    new-instance v8, Ljava/io/FileInputStream;

    invoke-direct {v8, v7}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 269
    new-instance v9, Ljava/util/zip/ZipInputStream;

    new-instance v10, Ljava/io/BufferedInputStream;

    invoke-direct {v10, v8}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v9, v10}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 270
    :try_start_1
    invoke-virtual {v9}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v4

    :goto_0
    if-eqz v4, :cond_8

    .line 271
    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v10

    .line 272
    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v11

    if-eqz v11, :cond_1

    .line 273
    new-instance v8, Ljava/io/File;

    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v8, v1, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v8}, Lde/telekom/epub/application/SDCardHelper;->createDir(Ljava/io/File;)V

    goto/16 :goto_4

    .line 276
    :cond_1
    sget-object v11, Lde/telekom/epub/application/SDCardHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "decompressing archive, add file = "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v11, v10}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 277
    new-instance v10, Ljava/io/File;

    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v1, v11}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 278
    invoke-virtual {v10}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v11

    invoke-virtual {v11}, Ljava/io/File;->exists()Z

    move-result v11

    if-nez v11, :cond_2

    .line 279
    invoke-virtual {v10}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v11

    invoke-static {v11}, Lde/telekom/epub/application/SDCardHelper;->createDir(Ljava/io/File;)V

    .line 283
    :cond_2
    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v11

    const-wide/16 v13, 0x0

    .line 289
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v10}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 290
    new-instance v10, Ljava/io/BufferedOutputStream;

    invoke-direct {v10, v4, v5}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    const/4 v4, 0x0

    const/4 v15, 0x0

    .line 292
    :goto_1
    invoke-virtual {v9, v6, v3, v5}, Ljava/util/zip/ZipInputStream;->read([BII)I

    move-result v8

    const/4 v5, -0x1

    if-eq v8, v5, :cond_7

    .line 293
    invoke-virtual {v10, v6, v3, v8}, Ljava/io/BufferedOutputStream;->write([BII)V

    if-eqz v2, :cond_6

    const-wide/16 v16, 0x800

    add-long v13, v13, v16

    add-int/lit8 v5, v4, 0x1

    .line 296
    rem-int/lit16 v4, v4, 0x3e8

    if-eqz v4, :cond_4

    int-to-long v3, v5

    cmp-long v16, v3, v11

    if-nez v16, :cond_3

    goto :goto_2

    :cond_3
    move v4, v5

    const/4 v3, 0x0

    goto :goto_3

    :cond_4
    :goto_2
    cmp-long v3, v13, v11

    if-lez v3, :cond_5

    move-wide v13, v11

    .line 300
    :cond_5
    invoke-interface {v2, v11, v12, v13, v14}, Lde/telekom/epub/application/SDCardHelper$DecompressionProgressChangedListener;->onDecompressionChanged(JJ)V

    if-nez v15, :cond_3

    cmp-long v3, v13, v11

    if-nez v3, :cond_3

    .line 302
    sget-object v3, Lde/telekom/epub/application/SDCardHelper;->LOG_TAG:Ljava/lang/String;

    const-string v4, "Decompression completed. writing & cleanup."

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v3, 0x3e8

    .line 304
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V

    .line 305
    invoke-interface/range {p3 .. p3}, Lde/telekom/epub/application/SDCardHelper$DecompressionProgressChangedListener;->finalizing()V

    move v4, v5

    const/4 v3, 0x0

    const/16 v5, 0x800

    const/4 v15, 0x1

    goto :goto_1

    :cond_6
    :goto_3
    const/16 v5, 0x800

    goto :goto_1

    .line 310
    :cond_7
    invoke-virtual {v10}, Ljava/io/BufferedOutputStream;->flush()V

    .line 311
    invoke-virtual {v10}, Ljava/io/BufferedOutputStream;->close()V

    .line 270
    :goto_4
    invoke-virtual {v9}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v4

    const/4 v3, 0x0

    const/16 v5, 0x800

    goto/16 :goto_0

    :cond_8
    if-eqz p2, :cond_a

    .line 314
    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    move-result v1

    if-eqz v1, :cond_9

    .line 315
    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Archive "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " successfully deleted."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5

    .line 317
    :cond_9
    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error while deleting archive "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 328
    :cond_a
    :goto_5
    :try_start_2
    invoke-virtual {v9}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    :goto_6
    const/4 v1, 0x1

    goto :goto_7

    :catch_0
    move-exception v0

    move-object v1, v0

    .line 331
    invoke-static {v1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    goto :goto_6

    :goto_7
    return v1

    :catchall_0
    move-exception v0

    move-object v1, v0

    move-object v4, v9

    goto :goto_b

    :catch_1
    move-exception v0

    move-object v4, v9

    goto :goto_8

    :catch_2
    move-exception v0

    move-object v4, v9

    goto :goto_9

    :catchall_1
    move-exception v0

    move-object v1, v0

    goto :goto_b

    :catch_3
    move-exception v0

    .line 324
    :goto_8
    :try_start_3
    invoke-static {v0}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v4, :cond_b

    .line 328
    :try_start_4
    invoke-virtual {v4}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_5

    goto :goto_a

    :catch_4
    move-exception v0

    .line 322
    :goto_9
    :try_start_5
    invoke-static {v0}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    if-eqz v4, :cond_b

    .line 328
    :try_start_6
    invoke-virtual {v4}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_5

    goto :goto_a

    :catch_5
    move-exception v0

    move-object v1, v0

    .line 331
    invoke-static {v1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    :cond_b
    :goto_a
    const/4 v1, 0x0

    return v1

    :goto_b
    if-eqz v4, :cond_c

    .line 328
    :try_start_7
    invoke-virtual {v4}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_6

    goto :goto_c

    :catch_6
    move-exception v0

    move-object v2, v0

    .line 331
    invoke-static {v2}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 333
    :cond_c
    :goto_c
    throw v1

    :cond_d
    :goto_d
    const/4 v1, 0x0

    return v1
.end method

.method public static getFileLocationIndicator(Lde/telekom/epub/business/beans/BeanDeliverable;)Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;
    .locals 2

    .line 339
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->hasLocalContent()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isInCloud()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 340
    sget-object p0, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->CLOUD_ONLY:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    return-object p0

    .line 341
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isInCloud()Z

    move-result v0

    const-string v1, "/extsd/"

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->hasLocalContent()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 342
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 343
    sget-object p0, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->EXTERNAL_ONLY:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    return-object p0

    .line 345
    :cond_1
    sget-object p0, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->INTERNAL_ONLY:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    return-object p0

    .line 347
    :cond_2
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isInCloud()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->hasLocalContent()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 348
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 349
    sget-object p0, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->EXTERNAL_CLOUD:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    return-object p0

    .line 351
    :cond_3
    sget-object p0, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->INTERNAL_CLOUD:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    return-object p0

    :cond_4
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getPathSdcardExtRoot()Ljava/lang/String;
    .locals 2

    .line 359
    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->sdCardExtRoot:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    .line 360
    :cond_0
    invoke-static {}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->environment_getExternalExtSDStorageDirectory()Ljava/io/File;

    move-result-object v0

    .line 361
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 362
    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/application/SDCardHelper;->sdCardExtRoot:Ljava/lang/String;

    .line 364
    :cond_1
    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->sdCardExtRoot:Ljava/lang/String;

    return-object v0
.end method

.method public static getPathSdcardRoot()Ljava/lang/String;
    .locals 4

    .line 372
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "/sdcard/"

    goto :goto_0

    .line 376
    :cond_0
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 378
    :goto_0
    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "#####################SDCardHelper###############"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method
