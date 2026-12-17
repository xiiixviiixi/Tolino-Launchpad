.class public Lde/telekom/epub/reader/menu/FontSettings;
.super Ljava/lang/Object;
.source "FontSettings.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;,
        Lde/telekom/epub/reader/menu/FontSettings$ColumnGapOptions;,
        Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;,
        Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;,
        Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;,
        Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;,
        Lde/telekom/epub/reader/menu/FontSettings$FontWeightOptions;,
        Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;
    }
.end annotation


# static fields
.field private static final TOLINO_COLUMN_GAP:I

.field private static final TOLINO_FONT_SIZE:F

.field private static final TOLINO_FONT_TYPE:Ljava/lang/String;

.field private static final TOLINO_FONT_WEIGHT:I

.field private static final TOLINO_LETTER_SPACE:I

.field private static final TOLINO_LINE_HEIGHT:F

.field private static final TOLINO_ORIENTATION:I = 0x1

.field private static final TOLINO_PAGE_MARGIN:I

.field private static final TOLINO_TEXT_ALIGN:Ljava/lang/String;

.field private static final TOLINO_WORD_SPACE:I

.field private static defaultViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 26
    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;->DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;

    iget v0, v0, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;->value:F

    sput v0, Lde/telekom/epub/reader/menu/FontSettings;->TOLINO_LINE_HEIGHT:F

    .line 27
    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->G:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    iget v0, v0, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->value:F

    sput v0, Lde/telekom/epub/reader/menu/FontSettings;->TOLINO_FONT_SIZE:F

    .line 28
    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$ColumnGapOptions;->DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$ColumnGapOptions;

    iget v0, v0, Lde/telekom/epub/reader/menu/FontSettings$ColumnGapOptions;->value:I

    sput v0, Lde/telekom/epub/reader/menu/FontSettings;->TOLINO_COLUMN_GAP:I

    .line 29
    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    iget-object v0, v0, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->value:Ljava/lang/String;

    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings;->TOLINO_TEXT_ALIGN:Ljava/lang/String;

    .line 30
    sget-object v0, Lde/telekom/epub/ui/types/FontType;->PUBLISHERS_DEFAULT:Lde/telekom/epub/ui/types/FontType;

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontType;->toShortString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings;->TOLINO_FONT_TYPE:Ljava/lang/String;

    .line 31
    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$FontWeightOptions;->DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$FontWeightOptions;

    iget v0, v0, Lde/telekom/epub/reader/menu/FontSettings$FontWeightOptions;->value:I

    sput v0, Lde/telekom/epub/reader/menu/FontSettings;->TOLINO_FONT_WEIGHT:I

    .line 32
    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;->SLIGHTLY_BIGGER:Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;

    iget v0, v0, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;->value:I

    sput v0, Lde/telekom/epub/reader/menu/FontSettings;->TOLINO_LETTER_SPACE:I

    .line 33
    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;->DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;

    iget v0, v0, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;->value:I

    sput v0, Lde/telekom/epub/reader/menu/FontSettings;->TOLINO_WORD_SPACE:I

    .line 34
    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;->DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;

    iget v0, v0, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;->value:I

    sput v0, Lde/telekom/epub/reader/menu/FontSettings;->TOLINO_PAGE_MARGIN:I

    const/4 v0, 0x0

    .line 37
    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings;->defaultViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()F
    .locals 1

    .line 19
    sget v0, Lde/telekom/epub/reader/menu/FontSettings;->TOLINO_LINE_HEIGHT:F

    return v0
.end method

.method public static applyNewDefaultSettings(Lde/telekom/epub/reader/model/ViewingConfig;)V
    .locals 2

    .line 315
    invoke-static {}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getInstance()Lde/telekom/epub/persistence/db/RoomDbHelper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getViewingConfigDao()Lde/telekom/epub/reader/model/ViewingConfigDao;

    move-result-object v0

    .line 316
    invoke-static {}, Lde/telekom/epub/reader/menu/FontSettings;->getCurrentDefaultSettings()Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v1

    .line 317
    iget v1, v1, Lde/telekom/epub/reader/model/ViewingConfig;->id:I

    iput v1, p0, Lde/telekom/epub/reader/model/ViewingConfig;->id:I

    const/4 v1, 0x0

    .line 318
    iput-object v1, p0, Lde/telekom/epub/reader/model/ViewingConfig;->bookId:Ljava/lang/Integer;

    .line 320
    invoke-interface {v0, p0}, Lde/telekom/epub/reader/model/ViewingConfigDao;->insertOrReplace(Lde/telekom/epub/reader/model/ViewingConfig;)V

    .line 322
    sput-object p0, Lde/telekom/epub/reader/menu/FontSettings;->defaultViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    .line 325
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v0, p0}, Lde/telekom/epub/persistence/db/DbHelper;->setNewDefaultFont(Lde/telekom/epub/reader/model/ViewingConfig;)V

    return-void
.end method

.method public static getCurrentDefaultSettings()Lde/telekom/epub/reader/model/ViewingConfig;
    .locals 12

    .line 281
    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings;->defaultViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    if-nez v0, :cond_0

    .line 283
    invoke-static {}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getInstance()Lde/telekom/epub/persistence/db/RoomDbHelper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getViewingConfigDao()Lde/telekom/epub/reader/model/ViewingConfigDao;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/reader/model/ViewingConfigDao;->getDefault()Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings;->defaultViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    if-nez v0, :cond_0

    .line 286
    new-instance v0, Lde/telekom/epub/reader/model/ViewingConfig;

    sget-object v2, Lde/telekom/epub/reader/menu/FontSettings;->TOLINO_TEXT_ALIGN:Ljava/lang/String;

    sget-object v3, Lde/telekom/epub/reader/menu/FontSettings;->TOLINO_FONT_TYPE:Ljava/lang/String;

    sget v4, Lde/telekom/epub/reader/menu/FontSettings;->TOLINO_FONT_SIZE:F

    sget v5, Lde/telekom/epub/reader/menu/FontSettings;->TOLINO_LINE_HEIGHT:F

    sget v6, Lde/telekom/epub/reader/menu/FontSettings;->TOLINO_FONT_WEIGHT:I

    sget v7, Lde/telekom/epub/reader/menu/FontSettings;->TOLINO_LETTER_SPACE:I

    sget v8, Lde/telekom/epub/reader/menu/FontSettings;->TOLINO_WORD_SPACE:I

    sget v9, Lde/telekom/epub/reader/menu/FontSettings;->TOLINO_COLUMN_GAP:I

    sget v10, Lde/telekom/epub/reader/menu/FontSettings;->TOLINO_PAGE_MARGIN:I

    const/4 v11, 0x1

    move-object v1, v0

    invoke-direct/range {v1 .. v11}, Lde/telekom/epub/reader/model/ViewingConfig;-><init>(Ljava/lang/String;Ljava/lang/String;FFIIIIII)V

    sput-object v0, Lde/telekom/epub/reader/menu/FontSettings;->defaultViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    const/4 v1, 0x0

    .line 299
    iput v1, v0, Lde/telekom/epub/reader/model/ViewingConfig;->id:I

    .line 300
    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings;->defaultViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    const/4 v1, 0x0

    iput-object v1, v0, Lde/telekom/epub/reader/model/ViewingConfig;->bookId:Ljava/lang/Integer;

    .line 302
    invoke-static {}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getInstance()Lde/telekom/epub/persistence/db/RoomDbHelper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getViewingConfigDao()Lde/telekom/epub/reader/model/ViewingConfigDao;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/reader/menu/FontSettings;->defaultViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    invoke-interface {v0, v1}, Lde/telekom/epub/reader/model/ViewingConfigDao;->insertOrReplace(Lde/telekom/epub/reader/model/ViewingConfig;)V

    .line 306
    :cond_0
    new-instance v0, Lde/telekom/epub/reader/model/ViewingConfig;

    sget-object v1, Lde/telekom/epub/reader/menu/FontSettings;->defaultViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    invoke-direct {v0, v1}, Lde/telekom/epub/reader/model/ViewingConfig;-><init>(Lde/telekom/epub/reader/model/ViewingConfig;)V

    return-object v0
.end method

.method public static getDisplayNamesArrayForFontDialog()[Ljava/lang/String;
    .locals 1

    .line 330
    invoke-static {}, Lde/telekom/epub/ui/types/FontType;->getDisplayNamesArrayForFontDialog()[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getFontByDisplayedName(Ljava/lang/String;)Lde/telekom/epub/ui/types/FontType;
    .locals 0

    .line 335
    invoke-static {p0}, Lde/telekom/epub/ui/types/FontType;->forDisplayString(Ljava/lang/String;)Lde/telekom/epub/ui/types/FontType;

    move-result-object p0

    return-object p0
.end method

.method public static getFontByName(Ljava/lang/String;)Lde/telekom/epub/ui/types/FontType;
    .locals 0

    .line 340
    invoke-static {p0}, Lde/telekom/epub/ui/types/FontType;->forShortName(Ljava/lang/String;)Lde/telekom/epub/ui/types/FontType;

    move-result-object p0

    return-object p0
.end method
