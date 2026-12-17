.class public Lcom/hughes/android/dictionary/engine/Language;
.super Ljava/lang/Object;
.source "Language.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hughes/android/dictionary/engine/Language$LanguageResources;
    }
.end annotation


# static fields
.field private static final RTL_LEFT_BOUNDARY:Ljava/util/regex/Pattern;

.field private static final RTL_RIGHT_BOUNDARY:Ljava/util/regex/Pattern;

.field public static final de:Lcom/hughes/android/dictionary/engine/Language;

.field public static final en:Lcom/hughes/android/dictionary/engine/Language;

.field public static final fr:Lcom/hughes/android/dictionary/engine/Language;

.field public static final isoCodeToResources:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/hughes/android/dictionary/engine/Language$LanguageResources;",
            ">;"
        }
    .end annotation
.end field

.field public static final it:Lcom/hughes/android/dictionary/engine/Language;

.field private static final puncChars:Ljava/lang/String; = "\\[\\]\\(\\)\\{\\}\\="

.field private static final registry:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/hughes/android/dictionary/engine/Language;",
            ">;"
        }
    .end annotation
.end field

.field private static final rtlChars:Ljava/lang/String; = "\u0591-\u07ff\ufb1d-\ufdfd\ufe70-\ufefc"


# instance fields
.field private collator:Lcom/ibm/icu/text/Collator;

.field final isoCode:Ljava/lang/String;

.field final locale:Ljava/util/Locale;


# direct methods
.method static constructor <clinit>()V
    .locals 12

    .line 44
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    .line 46
    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v2, Lcom/hughes/android/dictionary/R$string;->AF:I

    const-string v3, "Afrikaans"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v2, "AF"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v2, Lcom/hughes/android/dictionary/R$string;->SQ:I

    const-string v3, "Albanian"

    invoke-direct {v1, v3, v2, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v2, "SQ"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v2, Lcom/hughes/android/dictionary/R$string;->AR:I

    const-string v3, "Arabic"

    invoke-direct {v1, v3, v2, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v2, "AR"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v2, Lcom/hughes/android/dictionary/R$string;->HY:I

    const-string v3, "Armenian"

    invoke-direct {v1, v3, v2, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v2, "HY"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v2, Lcom/hughes/android/dictionary/R$string;->BE:I

    const-string v3, "Belarusian"

    invoke-direct {v1, v3, v2, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v2, "BE"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v2, Lcom/hughes/android/dictionary/R$string;->BN:I

    const-string v3, "Bengali"

    invoke-direct {v1, v3, v2, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v2, "BN"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v2, Lcom/hughes/android/dictionary/R$string;->BS:I

    const-string v3, "Bosnian"

    invoke-direct {v1, v3, v2, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v2, "BS"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v2, Lcom/hughes/android/dictionary/R$string;->BG:I

    const-string v3, "Bulgarian"

    invoke-direct {v1, v3, v2, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v2, "BG"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v2, Lcom/hughes/android/dictionary/R$string;->MY:I

    const-string v3, "Burmese"

    invoke-direct {v1, v3, v2, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v2, "MY"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v2, Lcom/hughes/android/dictionary/R$string;->ZH:I

    const-string v5, "Chinese"

    invoke-direct {v1, v5, v2, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v2, "ZH"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v2, Lcom/hughes/android/dictionary/R$string;->cmn:I

    const-string v5, "Mandarin"

    invoke-direct {v1, v5, v2, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v2, "cmn"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v2, Lcom/hughes/android/dictionary/R$string;->yue:I

    const-string v5, "Cantonese"

    invoke-direct {v1, v5, v2, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string/jumbo v2, "yue"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v2, Lcom/hughes/android/dictionary/R$string;->CA:I

    const-string v5, "Catalan"

    invoke-direct {v1, v5, v2, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v2, "CA"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v2, Lcom/hughes/android/dictionary/R$string;->HR:I

    const-string v5, "Croatian"

    invoke-direct {v1, v5, v2, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v2, "HR"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v2, Lcom/hughes/android/dictionary/R$string;->CS:I

    const-string v5, "Czech"

    invoke-direct {v1, v5, v2, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v2, "CS"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v2, Lcom/hughes/android/dictionary/R$string;->DA:I

    const-string v5, "Danish"

    invoke-direct {v1, v5, v2, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v2, "DA"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v2, Lcom/hughes/android/dictionary/R$string;->NL:I

    const-string v5, "Dutch"

    invoke-direct {v1, v5, v2, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v2, "NL"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v2, Lcom/hughes/android/dictionary/R$string;->EN:I

    const-string v5, "English"

    invoke-direct {v1, v5, v2, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v2, "EN"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v5, Lcom/hughes/android/dictionary/R$string;->EO:I

    const-string v6, "Esperanto"

    invoke-direct {v1, v6, v5, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v5, "EO"

    invoke-interface {v0, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v5, Lcom/hughes/android/dictionary/R$string;->ET:I

    const-string v6, "Estonian"

    invoke-direct {v1, v6, v5, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v5, "ET"

    invoke-interface {v0, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v5, Lcom/hughes/android/dictionary/R$string;->FI:I

    const-string v6, "Finnish"

    invoke-direct {v1, v6, v5, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v5, "FI"

    invoke-interface {v0, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v5, Lcom/hughes/android/dictionary/R$string;->FR:I

    const-string v6, "French"

    invoke-direct {v1, v6, v5, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v5, "FR"

    invoke-interface {v0, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v6, Lcom/hughes/android/dictionary/R$string;->DE:I

    const-string v7, "German"

    invoke-direct {v1, v7, v6, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v6, "DE"

    invoke-interface {v0, v6, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v7, Lcom/hughes/android/dictionary/R$string;->EL:I

    const-string v8, "Greek"

    invoke-direct {v1, v8, v7, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v7, "EL"

    invoke-interface {v0, v7, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v7, Lcom/hughes/android/dictionary/R$string;->grc:I

    const-string v8, "Ancient Greek"

    invoke-direct {v1, v8, v7, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v7, "grc"

    invoke-interface {v0, v7, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v7, Lcom/hughes/android/dictionary/R$string;->haw:I

    const-string v8, "Hawaiian"

    invoke-direct {v1, v8, v7, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v7, "haw"

    invoke-interface {v0, v7, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v7, Lcom/hughes/android/dictionary/R$string;->HE:I

    const-string v8, "Hebrew"

    invoke-direct {v1, v8, v7, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v7, "HE"

    invoke-interface {v0, v7, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v7, Lcom/hughes/android/dictionary/R$string;->HI:I

    const-string v8, "Hindi"

    invoke-direct {v1, v8, v7, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v7, "HI"

    invoke-interface {v0, v7, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v7, Lcom/hughes/android/dictionary/R$string;->HU:I

    const-string v8, "Hungarian"

    invoke-direct {v1, v8, v7, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v7, "HU"

    invoke-interface {v0, v7, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v7, Lcom/hughes/android/dictionary/R$string;->IS:I

    const-string v8, "Icelandic"

    invoke-direct {v1, v8, v7, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v7, "IS"

    invoke-interface {v0, v7, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v7, Lcom/hughes/android/dictionary/R$string;->ID:I

    const-string v8, "Indonesian"

    invoke-direct {v1, v8, v7, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v7, "ID"

    invoke-interface {v0, v7, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 77
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v7, Lcom/hughes/android/dictionary/R$string;->GA:I

    const-string v8, "Irish"

    invoke-direct {v1, v8, v7, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v7, "GA"

    invoke-interface {v0, v7, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v7, Lcom/hughes/android/dictionary/R$string;->GD:I

    const-string v8, "Scottish Gaelic"

    invoke-direct {v1, v8, v7, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v7, "GD"

    invoke-interface {v0, v7, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v7, Lcom/hughes/android/dictionary/R$string;->IT:I

    const-string v8, "Italian"

    invoke-direct {v1, v8, v7, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v7, "IT"

    invoke-interface {v0, v7, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v8, Lcom/hughes/android/dictionary/R$string;->LA:I

    const-string v9, "Latin"

    invoke-direct {v1, v9, v8, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v8, "LA"

    invoke-interface {v0, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 81
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v8, Lcom/hughes/android/dictionary/R$string;->LV:I

    const-string v9, "Latvian"

    invoke-direct {v1, v9, v8, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v8, "LV"

    invoke-interface {v0, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v8, Lcom/hughes/android/dictionary/R$string;->LT:I

    const-string v9, "Lithuanian"

    invoke-direct {v1, v9, v8, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v8, "LT"

    invoke-interface {v0, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v8, Lcom/hughes/android/dictionary/R$string;->JA:I

    const-string v9, "Japanese"

    invoke-direct {v1, v9, v8, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v8, "JA"

    invoke-interface {v0, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v8, Lcom/hughes/android/dictionary/R$string;->KO:I

    const-string v9, "Korean"

    invoke-direct {v1, v9, v8, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v8, "KO"

    invoke-interface {v0, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v8, Lcom/hughes/android/dictionary/R$string;->KU:I

    const-string v9, "Kurdish"

    invoke-direct {v1, v9, v8, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v8, "KU"

    invoke-interface {v0, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v8, Lcom/hughes/android/dictionary/R$string;->MS:I

    const-string v9, "Malay"

    invoke-direct {v1, v9, v8, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v8, "MS"

    invoke-interface {v0, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 87
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v8, Lcom/hughes/android/dictionary/R$string;->MI:I

    const-string v9, "Maori"

    invoke-direct {v1, v9, v8, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v8, "MI"

    invoke-interface {v0, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v8, Lcom/hughes/android/dictionary/R$string;->MN:I

    const-string v9, "Mongolian"

    invoke-direct {v1, v9, v8, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v8, "MN"

    invoke-interface {v0, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 89
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v8, Lcom/hughes/android/dictionary/R$string;->NE:I

    const-string v9, "Nepali"

    invoke-direct {v1, v9, v8, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v8, "NE"

    invoke-interface {v0, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v8, Lcom/hughes/android/dictionary/R$string;->NO:I

    const-string v9, "Norwegian"

    invoke-direct {v1, v9, v8, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v8, "NO"

    invoke-interface {v0, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v8, Lcom/hughes/android/dictionary/R$string;->FA:I

    const-string v9, "Persian"

    invoke-direct {v1, v9, v8, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v8, "FA"

    invoke-interface {v0, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 92
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v8, Lcom/hughes/android/dictionary/R$string;->PL:I

    const-string v9, "Polish"

    invoke-direct {v1, v9, v8, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v8, "PL"

    invoke-interface {v0, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v8, Lcom/hughes/android/dictionary/R$string;->PT:I

    const-string v9, "Portuguese"

    invoke-direct {v1, v9, v8, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v8, "PT"

    invoke-interface {v0, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v8, Lcom/hughes/android/dictionary/R$string;->PA:I

    const-string v9, "Punjabi"

    invoke-direct {v1, v9, v8, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v8, "PA"

    invoke-interface {v0, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v8, Lcom/hughes/android/dictionary/R$string;->RO:I

    const-string v9, "Romanian"

    invoke-direct {v1, v9, v8, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v8, "RO"

    invoke-interface {v0, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v8, Lcom/hughes/android/dictionary/R$string;->RU:I

    const-string v9, "Russian"

    invoke-direct {v1, v9, v8, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v8, "RU"

    invoke-interface {v0, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v8, Lcom/hughes/android/dictionary/R$string;->SA:I

    const-string v9, "Sanskrit"

    invoke-direct {v1, v9, v8, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v8, "SA"

    invoke-interface {v0, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v8, Lcom/hughes/android/dictionary/R$string;->SR:I

    const-string v9, "Serbian"

    invoke-direct {v1, v9, v8, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v8, "SR"

    invoke-interface {v0, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v8, Lcom/hughes/android/dictionary/R$string;->SK:I

    const-string v9, "Slovak"

    invoke-direct {v1, v9, v8, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v8, "SK"

    invoke-interface {v0, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v8, Lcom/hughes/android/dictionary/R$string;->SL:I

    const-string v9, "Slovenian"

    invoke-direct {v1, v9, v8, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v8, "SL"

    invoke-interface {v0, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v10, Lcom/hughes/android/dictionary/R$string;->SO:I

    const-string v11, "Somali"

    invoke-direct {v1, v11, v10, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v10, "SO"

    invoke-interface {v0, v10, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v10, Lcom/hughes/android/dictionary/R$string;->ES:I

    const-string v11, "Spanish"

    invoke-direct {v1, v11, v10, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v10, "ES"

    invoke-interface {v0, v10, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v10, Lcom/hughes/android/dictionary/R$string;->SW:I

    const-string v11, "Swahili"

    invoke-direct {v1, v11, v10, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v10, "SW"

    invoke-interface {v0, v10, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v10, Lcom/hughes/android/dictionary/R$string;->SV:I

    const-string v11, "Swedish"

    invoke-direct {v1, v11, v10, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v10, "SV"

    invoke-interface {v0, v10, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v10, Lcom/hughes/android/dictionary/R$string;->TL:I

    const-string v11, "Tagalog"

    invoke-direct {v1, v11, v10, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v10, "TL"

    invoke-interface {v0, v10, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v10, Lcom/hughes/android/dictionary/R$string;->TG:I

    const-string v11, "Tajik"

    invoke-direct {v1, v11, v10, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v10, "TG"

    invoke-interface {v0, v10, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v10, Lcom/hughes/android/dictionary/R$string;->TH:I

    const-string v11, "Thai"

    invoke-direct {v1, v11, v10, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v10, "TH"

    invoke-interface {v0, v10, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v10, Lcom/hughes/android/dictionary/R$string;->BO:I

    const-string v11, "Tibetan"

    invoke-direct {v1, v11, v10, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v10, "BO"

    invoke-interface {v0, v10, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 109
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v10, Lcom/hughes/android/dictionary/R$string;->TR:I

    const-string v11, "Turkish"

    invoke-direct {v1, v11, v10, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v10, "TR"

    invoke-interface {v0, v10, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v10, Lcom/hughes/android/dictionary/R$string;->UK:I

    const-string v11, "Ukrainian"

    invoke-direct {v1, v11, v10, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v10, "UK"

    invoke-interface {v0, v10, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v10, Lcom/hughes/android/dictionary/R$string;->UR:I

    const-string v11, "Urdu"

    invoke-direct {v1, v11, v10, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v10, "UR"

    invoke-interface {v0, v10, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v10, Lcom/hughes/android/dictionary/R$string;->VI:I

    const-string v11, "Vietnamese"

    invoke-direct {v1, v11, v10, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v10, "VI"

    invoke-interface {v0, v10, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 113
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v10, Lcom/hughes/android/dictionary/R$string;->CI:I

    const-string v11, "Welsh"

    invoke-direct {v1, v11, v10, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v10, "CI"

    invoke-interface {v0, v10, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 114
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v10, Lcom/hughes/android/dictionary/R$string;->YI:I

    const-string v11, "Yiddish"

    invoke-direct {v1, v11, v10, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v10, "YI"

    invoke-interface {v0, v10, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 115
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v10, Lcom/hughes/android/dictionary/R$string;->ZU:I

    const-string v11, "Zulu"

    invoke-direct {v1, v11, v10, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v10, "ZU"

    invoke-interface {v0, v10, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v10, Lcom/hughes/android/dictionary/R$string;->AZ:I

    const-string v11, "Azeri"

    invoke-direct {v1, v11, v10, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v10, "AZ"

    invoke-interface {v0, v10, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 117
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v10, Lcom/hughes/android/dictionary/R$string;->EU:I

    const-string v11, "Basque"

    invoke-direct {v1, v11, v10, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v10, "EU"

    invoke-interface {v0, v10, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 118
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v10, Lcom/hughes/android/dictionary/R$string;->BR:I

    const-string v11, "Breton"

    invoke-direct {v1, v11, v10, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v10, "BR"

    invoke-interface {v0, v10, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 119
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v10, Lcom/hughes/android/dictionary/R$string;->MR:I

    invoke-direct {v1, v3, v10, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v3, "MR"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 120
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v3, Lcom/hughes/android/dictionary/R$string;->FO:I

    const-string v10, "Faroese"

    invoke-direct {v1, v10, v3, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v3, "FO"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v3, Lcom/hughes/android/dictionary/R$string;->GL:I

    const-string v10, "Galician"

    invoke-direct {v1, v10, v3, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v3, "GL"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 122
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v3, Lcom/hughes/android/dictionary/R$string;->KA:I

    const-string v10, "Georgian"

    invoke-direct {v1, v10, v3, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v3, "KA"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v3, Lcom/hughes/android/dictionary/R$string;->HT:I

    const-string v10, "Haitian Creole"

    invoke-direct {v1, v10, v3, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v3, "HT"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 124
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v3, Lcom/hughes/android/dictionary/R$string;->LB:I

    const-string v10, "Luxembourgish"

    invoke-direct {v1, v10, v3, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v3, "LB"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 125
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v3, Lcom/hughes/android/dictionary/R$string;->MK:I

    const-string v10, "Macedonian"

    invoke-direct {v1, v10, v3, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v3, "MK"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v3, Lcom/hughes/android/dictionary/R$string;->LO:I

    const-string v10, "Lao"

    invoke-direct {v1, v10, v3, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v3, "LO"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 127
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v3, Lcom/hughes/android/dictionary/R$string;->ML:I

    const-string v10, "Malayalam"

    invoke-direct {v1, v10, v3, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v3, "ML"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 128
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v3, Lcom/hughes/android/dictionary/R$string;->SL:I

    invoke-direct {v1, v9, v3, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    invoke-interface {v0, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 129
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v3, Lcom/hughes/android/dictionary/R$string;->TA:I

    const-string v8, "Tamil"

    invoke-direct {v1, v8, v3, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v3, "TA"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 130
    sget-object v0, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    new-instance v1, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;

    sget v3, Lcom/hughes/android/dictionary/R$string;->SH:I

    const-string v8, "Serbo-Croations"

    invoke-direct {v1, v8, v3, v4}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V

    const-string v3, "SH"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 133
    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 134
    sget-object v3, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    sget-object v8, Lcom/hughes/android/dictionary/engine/Language;->isoCodeToResources:Ljava/util/Map;

    invoke-interface {v8, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v3, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 140
    :cond_0
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lcom/hughes/android/dictionary/engine/Language;->registry:Ljava/util/Map;

    const-string v0, "([\\[\\]\\(\\)\\{\\}\\=])([\u0591-\u07ff\ufb1d-\ufdfd\ufe70-\ufefc])"

    .line 187
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/hughes/android/dictionary/engine/Language;->RTL_LEFT_BOUNDARY:Ljava/util/regex/Pattern;

    const-string v0, "([\u0591-\u07ff\ufb1d-\ufdfd\ufe70-\ufefc])([\\[\\]\\(\\)\\{\\}\\=])"

    .line 188
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/hughes/android/dictionary/engine/Language;->RTL_RIGHT_BOUNDARY:Ljava/util/regex/Pattern;

    .line 198
    new-instance v0, Lcom/hughes/android/dictionary/engine/Language;

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Lcom/hughes/android/dictionary/engine/Language;-><init>(Ljava/util/Locale;Ljava/lang/String;)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/Language;->en:Lcom/hughes/android/dictionary/engine/Language;

    .line 199
    new-instance v0, Lcom/hughes/android/dictionary/engine/Language;

    sget-object v1, Ljava/util/Locale;->FRENCH:Ljava/util/Locale;

    invoke-direct {v0, v1, v5}, Lcom/hughes/android/dictionary/engine/Language;-><init>(Ljava/util/Locale;Ljava/lang/String;)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/Language;->fr:Lcom/hughes/android/dictionary/engine/Language;

    .line 200
    new-instance v0, Lcom/hughes/android/dictionary/engine/Language;

    sget-object v1, Ljava/util/Locale;->ITALIAN:Ljava/util/Locale;

    invoke-direct {v0, v1, v7}, Lcom/hughes/android/dictionary/engine/Language;-><init>(Ljava/util/Locale;Ljava/lang/String;)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/Language;->it:Lcom/hughes/android/dictionary/engine/Language;

    .line 202
    new-instance v0, Lcom/hughes/android/dictionary/engine/Language$1;

    sget-object v1, Ljava/util/Locale;->GERMAN:Ljava/util/Locale;

    invoke-direct {v0, v1, v6}, Lcom/hughes/android/dictionary/engine/Language$1;-><init>(Ljava/util/Locale;Ljava/lang/String;)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/Language;->de:Lcom/hughes/android/dictionary/engine/Language;

    return-void
.end method

.method private constructor <init>(Ljava/util/Locale;Ljava/lang/String;)V
    .locals 0

    .line 147
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 148
    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/Language;->locale:Ljava/util/Locale;

    .line 149
    iput-object p2, p0, Lcom/hughes/android/dictionary/engine/Language;->isoCode:Ljava/lang/String;

    .line 151
    sget-object p1, Lcom/hughes/android/dictionary/engine/Language;->registry:Ljava/util/Map;

    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method synthetic constructor <init>(Ljava/util/Locale;Ljava/lang/String;Lcom/hughes/android/dictionary/engine/Language$1;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1, p2}, Lcom/hughes/android/dictionary/engine/Language;-><init>(Ljava/util/Locale;Ljava/lang/String;)V

    return-void
.end method

.method public static fixBidiText(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    return-object p0
.end method

.method public static declared-synchronized lookup(Ljava/lang/String;)Lcom/hughes/android/dictionary/engine/Language;
    .locals 3

    const-class v0, Lcom/hughes/android/dictionary/engine/Language;

    monitor-enter v0

    .line 212
    :try_start_0
    sget-object v1, Lcom/hughes/android/dictionary/engine/Language;->registry:Ljava/util/Map;

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hughes/android/dictionary/engine/Language;

    if-nez v1, :cond_0

    .line 214
    new-instance v1, Lcom/hughes/android/dictionary/engine/Language;

    new-instance v2, Ljava/util/Locale;

    invoke-direct {v2, p0}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2, p0}, Lcom/hughes/android/dictionary/engine/Language;-><init>(Ljava/util/Locale;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 216
    :cond_0
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method


# virtual methods
.method public declared-synchronized getCollator()Lcom/ibm/icu/text/Collator;
    .locals 2

    monitor-enter p0

    .line 166
    :try_start_0
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Language;->locale:Ljava/util/Locale;

    invoke-static {v0}, Lcom/ibm/icu/text/Collator;->getInstance(Ljava/util/Locale;)Lcom/ibm/icu/text/Collator;

    move-result-object v0

    iput-object v0, p0, Lcom/hughes/android/dictionary/engine/Language;->collator:Lcom/ibm/icu/text/Collator;

    const/16 v1, 0xf

    .line 167
    invoke-virtual {v0, v1}, Lcom/ibm/icu/text/Collator;->setStrength(I)V

    .line 169
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Language;->collator:Lcom/ibm/icu/text/Collator;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public getDefaultNormalizerRules()Ljava/lang/String;
    .locals 1

    const-string v0, ":: Any-Latin; \' \' > ; :: Lower; :: NFD; :: [:Nonspacing Mark:] Remove; :: NFC ;"

    return-object v0
.end method

.method public getIsoCode()Ljava/lang/String;
    .locals 1

    .line 160
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Language;->isoCode:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 156
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Language;->locale:Ljava/util/Locale;

    invoke-virtual {v0}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
