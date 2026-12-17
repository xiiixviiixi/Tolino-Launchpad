.class public Lde/telekom/epub/ui/utils/FontManager;
.super Ljava/lang/Object;
.source "FontManager.java"


# static fields
.field private static fontFiraBold:Landroid/graphics/Typeface;

.field private static fontFiraLight:Landroid/graphics/Typeface;

.field private static fontFiraNor:Landroid/graphics/Typeface;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getFontFiraBold()Landroid/graphics/Typeface;
    .locals 1

    .line 22
    sget-object v0, Lde/telekom/epub/ui/utils/FontManager;->fontFiraBold:Landroid/graphics/Typeface;

    if-nez v0, :cond_0

    const-string v0, "/system/fonts/FiraSansOT-Bold.otf"

    .line 23
    invoke-static {v0}, Lde/telekom/epub/ui/utils/FontManager;->getTypefaceFromPath(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/utils/FontManager;->fontFiraBold:Landroid/graphics/Typeface;

    .line 25
    :cond_0
    sget-object v0, Lde/telekom/epub/ui/utils/FontManager;->fontFiraBold:Landroid/graphics/Typeface;

    return-object v0
.end method

.method private static getFontFiraLight()Landroid/graphics/Typeface;
    .locals 1

    .line 30
    sget-object v0, Lde/telekom/epub/ui/utils/FontManager;->fontFiraLight:Landroid/graphics/Typeface;

    if-nez v0, :cond_0

    const-string v0, "/system/fonts/FiraSansOT-Light.otf"

    .line 31
    invoke-static {v0}, Lde/telekom/epub/ui/utils/FontManager;->getTypefaceFromPath(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/utils/FontManager;->fontFiraLight:Landroid/graphics/Typeface;

    .line 33
    :cond_0
    sget-object v0, Lde/telekom/epub/ui/utils/FontManager;->fontFiraLight:Landroid/graphics/Typeface;

    return-object v0
.end method

.method public static getFontFiraNormal()Landroid/graphics/Typeface;
    .locals 1

    .line 38
    sget-object v0, Lde/telekom/epub/ui/utils/FontManager;->fontFiraNor:Landroid/graphics/Typeface;

    if-nez v0, :cond_0

    const-string v0, "/system/fonts/FiraSansOT-Regular.otf"

    .line 39
    invoke-static {v0}, Lde/telekom/epub/ui/utils/FontManager;->getTypefaceFromPath(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/utils/FontManager;->fontFiraNor:Landroid/graphics/Typeface;

    .line 41
    :cond_0
    sget-object v0, Lde/telekom/epub/ui/utils/FontManager;->fontFiraNor:Landroid/graphics/Typeface;

    return-object v0
.end method

.method public static getTypeface(Lde/telekom/epub/ui/utils/TelekomTypeface;)Landroid/graphics/Typeface;
    .locals 1

    .line 46
    sget-object v0, Lde/telekom/epub/ui/utils/TelekomTypeface;->FIRA_NOR:Lde/telekom/epub/ui/utils/TelekomTypeface;

    if-ne p0, v0, :cond_0

    .line 47
    invoke-static {}, Lde/telekom/epub/ui/utils/FontManager;->getFontFiraNormal()Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0

    .line 49
    :cond_0
    sget-object v0, Lde/telekom/epub/ui/utils/TelekomTypeface;->FIRA_FET:Lde/telekom/epub/ui/utils/TelekomTypeface;

    if-ne p0, v0, :cond_1

    .line 50
    invoke-static {}, Lde/telekom/epub/ui/utils/FontManager;->getFontFiraBold()Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0

    .line 52
    :cond_1
    sget-object v0, Lde/telekom/epub/ui/utils/TelekomTypeface;->FIRA_LIGHT:Lde/telekom/epub/ui/utils/TelekomTypeface;

    if-ne p0, v0, :cond_2

    .line 53
    invoke-static {}, Lde/telekom/epub/ui/utils/FontManager;->getFontFiraLight()Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0

    .line 55
    :cond_2
    invoke-static {}, Lde/telekom/epub/ui/utils/FontManager;->getFontFiraNormal()Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0
.end method

.method public static getTypefaceFromPath(Ljava/lang/String;)Landroid/graphics/Typeface;
    .locals 4

    .line 61
    :try_start_0
    invoke-static {p0}, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 63
    const-class v1, Lde/telekom/epub/ui/utils/FontManager;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unable to create typeFace from file, maybe the font is incompatible, fontFilePath: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method
