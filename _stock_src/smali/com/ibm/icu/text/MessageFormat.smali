.class public Lcom/ibm/icu/text/MessageFormat;
.super Lcom/ibm/icu/text/UFormat;
.source "MessageFormat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ibm/icu/text/MessageFormat$AttributeAndPosition;,
        Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;,
        Lcom/ibm/icu/text/MessageFormat$PluralSelectorProvider;,
        Lcom/ibm/icu/text/MessageFormat$Field;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final CURLY_BRACE_LEFT:C = '{'

.field private static final CURLY_BRACE_RIGHT:C = '}'

.field private static final DATE_MODIFIER_EMPTY:I = 0x0

.field private static final DATE_MODIFIER_FULL:I = 0x4

.field private static final DATE_MODIFIER_LONG:I = 0x3

.field private static final DATE_MODIFIER_MEDIUM:I = 0x2

.field private static final DATE_MODIFIER_SHORT:I = 0x1

.field private static final MODIFIER_CURRENCY:I = 0x1

.field private static final MODIFIER_EMPTY:I = 0x0

.field private static final MODIFIER_INTEGER:I = 0x3

.field private static final MODIFIER_PERCENT:I = 0x2

.field private static final SINGLE_QUOTE:C = '\''

.field private static final STATE_INITIAL:I = 0x0

.field private static final STATE_IN_QUOTE:I = 0x2

.field private static final STATE_MSG_ELEMENT:I = 0x3

.field private static final STATE_SINGLE_QUOTE:I = 0x1

.field private static final TYPE_DATE:I = 0x1

.field private static final TYPE_DURATION:I = 0x5

.field private static final TYPE_NUMBER:I = 0x0

.field private static final TYPE_ORDINAL:I = 0x4

.field private static final TYPE_SPELLOUT:I = 0x3

.field private static final TYPE_TIME:I = 0x2

.field private static final dateModifierList:[Ljava/lang/String;

.field private static final modifierList:[Ljava/lang/String;

.field private static final rootLocale:Ljava/util/Locale;

.field static final serialVersionUID:J = 0x6308eb804ceb42dcL

.field private static final typeList:[Ljava/lang/String;


# instance fields
.field private transient cachedFormatters:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/text/Format;",
            ">;"
        }
    .end annotation
.end field

.field private transient customFormatArgStarts:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private transient msgPattern:Lcom/ibm/icu/text/MessagePattern;

.field private transient pluralProvider:Lcom/ibm/icu/text/MessageFormat$PluralSelectorProvider;

.field private transient stockDateFormatter:Ljava/text/Format;

.field private transient stockNumberFormatter:Ljava/text/Format;

.field private transient ulocale:Lcom/ibm/icu/util/ULocale;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const-string v0, "number"

    const-string v1, "date"

    const-string/jumbo v2, "time"

    const-string/jumbo v3, "spellout"

    const-string v4, "ordinal"

    const-string v5, "duration"

    .line 1992
    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ibm/icu/text/MessageFormat;->typeList:[Ljava/lang/String;

    const-string v0, ""

    const-string v1, "currency"

    const-string v2, "percent"

    const-string v3, "integer"

    .line 2002
    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/ibm/icu/text/MessageFormat;->modifierList:[Ljava/lang/String;

    const-string/jumbo v1, "short"

    const-string v2, "medium"

    const-string v3, "long"

    const-string v4, "full"

    .line 2011
    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/ibm/icu/text/MessageFormat;->dateModifierList:[Ljava/lang/String;

    .line 2145
    new-instance v1, Ljava/util/Locale;

    invoke-direct {v1, v0}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    sput-object v1, Lcom/ibm/icu/text/MessageFormat;->rootLocale:Ljava/util/Locale;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 341
    invoke-direct {p0}, Lcom/ibm/icu/text/UFormat;-><init>()V

    .line 342
    sget-object v0, Lcom/ibm/icu/util/ULocale$Category;->FORMAT:Lcom/ibm/icu/util/ULocale$Category;

    invoke-static {v0}, Lcom/ibm/icu/util/ULocale;->getDefault(Lcom/ibm/icu/util/ULocale$Category;)Lcom/ibm/icu/util/ULocale;

    move-result-object v0

    iput-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    .line 343
    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/MessageFormat;->applyPattern(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/ibm/icu/util/ULocale;)V
    .locals 0

    .line 370
    invoke-direct {p0}, Lcom/ibm/icu/text/UFormat;-><init>()V

    .line 371
    iput-object p2, p0, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    .line 372
    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/MessageFormat;->applyPattern(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/util/Locale;)V
    .locals 0

    .line 357
    invoke-static {p2}, Lcom/ibm/icu/util/ULocale;->forLocale(Ljava/util/Locale;)Lcom/ibm/icu/util/ULocale;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/MessageFormat;-><init>(Ljava/lang/String;Lcom/ibm/icu/util/ULocale;)V

    return-void
.end method

.method private argNameMatches(ILjava/lang/String;I)Z
    .locals 2

    .line 540
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/text/MessagePattern;->getPart(I)Lcom/ibm/icu/text/MessagePattern$Part;

    move-result-object p1

    .line 541
    invoke-virtual {p1}, Lcom/ibm/icu/text/MessagePattern$Part;->getType()Lcom/ibm/icu/text/MessagePattern$Part$Type;

    move-result-object v0

    sget-object v1, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_NAME:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    if-ne v0, v1, :cond_0

    iget-object p3, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {p3, p1, p2}, Lcom/ibm/icu/text/MessagePattern;->partSubstringMatches(Lcom/ibm/icu/text/MessagePattern$Part;Ljava/lang/String;)Z

    move-result p1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/ibm/icu/text/MessagePattern$Part;->getValue()I

    move-result p1

    if-ne p1, p3, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public static autoQuoteApostrophe(Ljava/lang/String;)Ljava/lang/String;
    .locals 13

    .line 2322
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 2325
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_0
    const/16 v7, 0x27

    const/4 v8, 0x1

    if-ge v4, v1, :cond_b

    .line 2326
    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v9

    const/4 v10, 0x3

    const/16 v11, 0x7b

    if-eqz v5, :cond_7

    const/16 v12, 0x7d

    if-eq v5, v8, :cond_4

    if-eq v5, v2, :cond_3

    if-eq v5, v10, :cond_0

    goto :goto_2

    :cond_0
    if-eq v9, v11, :cond_2

    if-eq v9, v12, :cond_1

    goto :goto_2

    :cond_1
    add-int/lit8 v6, v6, -0x1

    if-nez v6, :cond_a

    goto :goto_1

    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_3
    if-eq v9, v7, :cond_6

    goto :goto_2

    :cond_4
    if-eq v9, v7, :cond_6

    if-eq v9, v11, :cond_5

    if-eq v9, v12, :cond_5

    .line 2349
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_5
    const/4 v5, 0x2

    goto :goto_2

    :cond_6
    :goto_1
    const/4 v5, 0x0

    goto :goto_2

    :cond_7
    if-eq v9, v7, :cond_9

    if-eq v9, v11, :cond_8

    goto :goto_2

    :cond_8
    add-int/lit8 v6, v6, 0x1

    const/4 v5, 0x3

    goto :goto_2

    :cond_9
    const/4 v5, 0x1

    .line 2378
    :cond_a
    :goto_2
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_b
    if-eq v5, v8, :cond_c

    if-ne v5, v2, :cond_d

    .line 2382
    :cond_c
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2384
    :cond_d
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/String;-><init>(Ljava/lang/StringBuilder;)V

    return-object p0
.end method

.method private cacheExplicitFormats()V
    .locals 8

    .line 2231
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    if-eqz v0, :cond_0

    .line 2232
    invoke-interface {v0}, Ljava/util/Map;->clear()V

    :cond_0
    const/4 v0, 0x0

    .line 2234
    iput-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->customFormatArgStarts:Ljava/util/Set;

    .line 2237
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v0}, Lcom/ibm/icu/text/MessagePattern;->countParts()I

    move-result v0

    add-int/lit8 v0, v0, -0x2

    const/4 v1, 0x1

    const/4 v2, 0x1

    :goto_0
    if-ge v2, v0, :cond_4

    .line 2241
    iget-object v3, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v3, v2}, Lcom/ibm/icu/text/MessagePattern;->getPart(I)Lcom/ibm/icu/text/MessagePattern$Part;

    move-result-object v3

    .line 2242
    invoke-virtual {v3}, Lcom/ibm/icu/text/MessagePattern$Part;->getType()Lcom/ibm/icu/text/MessagePattern$Part$Type;

    move-result-object v4

    sget-object v5, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_START:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    if-eq v4, v5, :cond_1

    goto :goto_2

    .line 2245
    :cond_1
    invoke-virtual {v3}, Lcom/ibm/icu/text/MessagePattern$Part;->getArgType()Lcom/ibm/icu/text/MessagePattern$ArgType;

    move-result-object v3

    .line 2246
    sget-object v4, Lcom/ibm/icu/text/MessagePattern$ArgType;->SIMPLE:Lcom/ibm/icu/text/MessagePattern$ArgType;

    if-eq v3, v4, :cond_2

    goto :goto_2

    :cond_2
    add-int/lit8 v3, v2, 0x2

    .line 2251
    iget-object v4, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    add-int/lit8 v5, v3, 0x1

    invoke-virtual {v4, v3}, Lcom/ibm/icu/text/MessagePattern;->getPart(I)Lcom/ibm/icu/text/MessagePattern$Part;

    move-result-object v3

    invoke-virtual {v4, v3}, Lcom/ibm/icu/text/MessagePattern;->getSubstring(Lcom/ibm/icu/text/MessagePattern$Part;)Ljava/lang/String;

    move-result-object v3

    .line 2253
    iget-object v4, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v4, v5}, Lcom/ibm/icu/text/MessagePattern;->getPart(I)Lcom/ibm/icu/text/MessagePattern$Part;

    move-result-object v4

    invoke-virtual {v4}, Lcom/ibm/icu/text/MessagePattern$Part;->getType()Lcom/ibm/icu/text/MessagePattern$Part$Type;

    move-result-object v6

    sget-object v7, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_STYLE:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    if-ne v6, v7, :cond_3

    .line 2254
    iget-object v6, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v6, v4}, Lcom/ibm/icu/text/MessagePattern;->getSubstring(Lcom/ibm/icu/text/MessagePattern$Part;)Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_3
    const-string v4, ""

    .line 2257
    :goto_1
    invoke-direct {p0, v3, v4}, Lcom/ibm/icu/text/MessageFormat;->createAppropriateFormat(Ljava/lang/String;Ljava/lang/String;)Ljava/text/Format;

    move-result-object v3

    .line 2258
    invoke-direct {p0, v2, v3}, Lcom/ibm/icu/text/MessageFormat;->setArgStartFormat(ILjava/text/Format;)V

    move v2, v5

    :goto_2
    add-int/2addr v2, v1

    goto :goto_0

    :cond_4
    return-void
.end method

.method private createAppropriateFormat(Ljava/lang/String;Ljava/lang/String;)Ljava/text/Format;
    .locals 6

    .line 2025
    sget-object v0, Lcom/ibm/icu/text/MessageFormat;->typeList:[Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/ibm/icu/text/MessageFormat;->findKeyword(Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-eqz v0, :cond_f

    const/4 v4, 0x0

    const/4 v5, 0x4

    if-eq v0, v2, :cond_9

    if-eq v0, v3, :cond_3

    if-eq v0, v1, :cond_2

    if-eq v0, v5, :cond_1

    const/4 v2, 0x5

    if-ne v0, v2, :cond_0

    .line 2125
    new-instance p1, Lcom/ibm/icu/text/RuleBasedNumberFormat;

    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    invoke-direct {p1, v0, v1}, Lcom/ibm/icu/text/RuleBasedNumberFormat;-><init>(Lcom/ibm/icu/util/ULocale;I)V

    .line 2127
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 2128
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_14

    .line 2130
    :try_start_0
    invoke-virtual {p1, p2}, Lcom/ibm/icu/text/RuleBasedNumberFormat;->setDefaultRuleSet(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    .line 2140
    :cond_0
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown format type \""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\""

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 2109
    :cond_1
    new-instance p1, Lcom/ibm/icu/text/RuleBasedNumberFormat;

    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    invoke-direct {p1, v0, v3}, Lcom/ibm/icu/text/RuleBasedNumberFormat;-><init>(Lcom/ibm/icu/util/ULocale;I)V

    .line 2111
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 2112
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_14

    .line 2114
    :try_start_1
    invoke-virtual {p1, p2}, Lcom/ibm/icu/text/RuleBasedNumberFormat;->setDefaultRuleSet(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_0

    .line 2093
    :cond_2
    new-instance p1, Lcom/ibm/icu/text/RuleBasedNumberFormat;

    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    invoke-direct {p1, v0, v2}, Lcom/ibm/icu/text/RuleBasedNumberFormat;-><init>(Lcom/ibm/icu/util/ULocale;I)V

    .line 2095
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 2096
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_14

    .line 2098
    :try_start_2
    invoke-virtual {p1, p2}, Lcom/ibm/icu/text/RuleBasedNumberFormat;->setDefaultRuleSet(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto/16 :goto_0

    .line 2070
    :cond_3
    sget-object p1, Lcom/ibm/icu/text/MessageFormat;->dateModifierList:[Ljava/lang/String;

    invoke-static {p2, p1}, Lcom/ibm/icu/text/MessageFormat;->findKeyword(Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_8

    if-eq p1, v2, :cond_7

    if-eq p1, v3, :cond_6

    if-eq p1, v1, :cond_5

    if-eq p1, v5, :cond_4

    .line 2087
    new-instance p1, Lcom/ibm/icu/text/SimpleDateFormat;

    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    invoke-direct {p1, p2, v0}, Lcom/ibm/icu/text/SimpleDateFormat;-><init>(Ljava/lang/String;Lcom/ibm/icu/util/ULocale;)V

    goto/16 :goto_0

    .line 2084
    :cond_4
    iget-object p1, p0, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    invoke-static {v4, p1}, Lcom/ibm/icu/text/DateFormat;->getTimeInstance(ILcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/DateFormat;

    move-result-object p1

    goto/16 :goto_0

    .line 2081
    :cond_5
    iget-object p1, p0, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    invoke-static {v2, p1}, Lcom/ibm/icu/text/DateFormat;->getTimeInstance(ILcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/DateFormat;

    move-result-object p1

    goto/16 :goto_0

    .line 2078
    :cond_6
    iget-object p1, p0, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    invoke-static {v3, p1}, Lcom/ibm/icu/text/DateFormat;->getTimeInstance(ILcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/DateFormat;

    move-result-object p1

    goto/16 :goto_0

    .line 2075
    :cond_7
    iget-object p1, p0, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    invoke-static {v1, p1}, Lcom/ibm/icu/text/DateFormat;->getTimeInstance(ILcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/DateFormat;

    move-result-object p1

    goto/16 :goto_0

    .line 2072
    :cond_8
    iget-object p1, p0, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    invoke-static {v3, p1}, Lcom/ibm/icu/text/DateFormat;->getTimeInstance(ILcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/DateFormat;

    move-result-object p1

    goto/16 :goto_0

    .line 2048
    :cond_9
    sget-object p1, Lcom/ibm/icu/text/MessageFormat;->dateModifierList:[Ljava/lang/String;

    invoke-static {p2, p1}, Lcom/ibm/icu/text/MessageFormat;->findKeyword(Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_e

    if-eq p1, v2, :cond_d

    if-eq p1, v3, :cond_c

    if-eq p1, v1, :cond_b

    if-eq p1, v5, :cond_a

    .line 2065
    new-instance p1, Lcom/ibm/icu/text/SimpleDateFormat;

    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    invoke-direct {p1, p2, v0}, Lcom/ibm/icu/text/SimpleDateFormat;-><init>(Ljava/lang/String;Lcom/ibm/icu/util/ULocale;)V

    goto :goto_0

    .line 2062
    :cond_a
    iget-object p1, p0, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    invoke-static {v4, p1}, Lcom/ibm/icu/text/DateFormat;->getDateInstance(ILcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/DateFormat;

    move-result-object p1

    goto :goto_0

    .line 2059
    :cond_b
    iget-object p1, p0, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    invoke-static {v2, p1}, Lcom/ibm/icu/text/DateFormat;->getDateInstance(ILcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/DateFormat;

    move-result-object p1

    goto :goto_0

    .line 2056
    :cond_c
    iget-object p1, p0, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    invoke-static {v3, p1}, Lcom/ibm/icu/text/DateFormat;->getDateInstance(ILcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/DateFormat;

    move-result-object p1

    goto :goto_0

    .line 2053
    :cond_d
    iget-object p1, p0, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    invoke-static {v1, p1}, Lcom/ibm/icu/text/DateFormat;->getDateInstance(ILcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/DateFormat;

    move-result-object p1

    goto :goto_0

    .line 2050
    :cond_e
    iget-object p1, p0, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    invoke-static {v3, p1}, Lcom/ibm/icu/text/DateFormat;->getDateInstance(ILcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/DateFormat;

    move-result-object p1

    goto :goto_0

    .line 2028
    :cond_f
    sget-object p1, Lcom/ibm/icu/text/MessageFormat;->modifierList:[Ljava/lang/String;

    invoke-static {p2, p1}, Lcom/ibm/icu/text/MessageFormat;->findKeyword(Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_13

    if-eq p1, v2, :cond_12

    if-eq p1, v3, :cond_11

    if-eq p1, v1, :cond_10

    .line 2042
    new-instance p1, Lcom/ibm/icu/text/DecimalFormat;

    new-instance v0, Lcom/ibm/icu/text/DecimalFormatSymbols;

    iget-object v1, p0, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    invoke-direct {v0, v1}, Lcom/ibm/icu/text/DecimalFormatSymbols;-><init>(Lcom/ibm/icu/util/ULocale;)V

    invoke-direct {p1, p2, v0}, Lcom/ibm/icu/text/DecimalFormat;-><init>(Ljava/lang/String;Lcom/ibm/icu/text/DecimalFormatSymbols;)V

    goto :goto_0

    .line 2039
    :cond_10
    iget-object p1, p0, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    invoke-static {p1}, Lcom/ibm/icu/text/NumberFormat;->getIntegerInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/NumberFormat;

    move-result-object p1

    goto :goto_0

    .line 2036
    :cond_11
    iget-object p1, p0, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    invoke-static {p1}, Lcom/ibm/icu/text/NumberFormat;->getPercentInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/NumberFormat;

    move-result-object p1

    goto :goto_0

    .line 2033
    :cond_12
    iget-object p1, p0, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    invoke-static {p1}, Lcom/ibm/icu/text/NumberFormat;->getCurrencyInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/NumberFormat;

    move-result-object p1

    goto :goto_0

    .line 2030
    :cond_13
    iget-object p1, p0, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    invoke-static {p1}, Lcom/ibm/icu/text/NumberFormat;->getInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/NumberFormat;

    move-result-object p1

    :catch_0
    :cond_14
    :goto_0
    return-object p1
.end method

.method private static findChoiceSubMessage(Lcom/ibm/icu/text/MessagePattern;ID)I
    .locals 6

    .line 1832
    invoke-virtual {p0}, Lcom/ibm/icu/text/MessagePattern;->countParts()I

    move-result v0

    add-int/lit8 p1, p1, 0x2

    .line 1841
    :goto_0
    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/MessagePattern;->getLimitPartIndex(I)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    if-lt v1, v0, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v1, 0x1

    .line 1847
    invoke-virtual {p0, v1}, Lcom/ibm/icu/text/MessagePattern;->getPart(I)Lcom/ibm/icu/text/MessagePattern$Part;

    move-result-object v1

    .line 1848
    invoke-virtual {v1}, Lcom/ibm/icu/text/MessagePattern$Part;->getType()Lcom/ibm/icu/text/MessagePattern$Part$Type;

    move-result-object v3

    .line 1849
    sget-object v4, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_LIMIT:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    if-ne v3, v4, :cond_1

    goto :goto_1

    .line 1856
    :cond_1
    invoke-virtual {p0, v1}, Lcom/ibm/icu/text/MessagePattern;->getNumericValue(Lcom/ibm/icu/text/MessagePattern$Part;)D

    move-result-wide v3

    add-int/lit8 v1, v2, 0x1

    .line 1858
    invoke-virtual {p0, v2}, Lcom/ibm/icu/text/MessagePattern;->getPatternIndex(I)I

    move-result v2

    .line 1859
    invoke-virtual {p0}, Lcom/ibm/icu/text/MessagePattern;->getPatternString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v5, 0x3c

    if-ne v2, v5, :cond_2

    cmpl-double v2, p2, v3

    if-gtz v2, :cond_3

    goto :goto_1

    :cond_2
    cmpl-double v2, p2, v3

    if-gez v2, :cond_3

    :goto_1
    return p1

    :cond_3
    move p1, v1

    goto :goto_0
.end method

.method private static final findKeyword(Ljava/lang/String;[Ljava/lang/String;)I
    .locals 2

    .line 2148
    invoke-static {p0}, Lcom/ibm/icu/impl/PatternProps;->trimWhiteSpace(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lcom/ibm/icu/text/MessageFormat;->rootLocale:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    .line 2149
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_1

    .line 2150
    aget-object v1, p1, v0

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method public static format(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 1010
    new-instance v0, Lcom/ibm/icu/text/MessageFormat;

    invoke-direct {v0, p0}, Lcom/ibm/icu/text/MessageFormat;-><init>(Ljava/lang/String;)V

    .line 1011
    invoke-virtual {v0, p1}, Lcom/ibm/icu/text/MessageFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static varargs format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .locals 1

    .line 992
    new-instance v0, Lcom/ibm/icu/text/MessageFormat;

    invoke-direct {v0, p0}, Lcom/ibm/icu/text/MessageFormat;-><init>(Ljava/lang/String;)V

    .line 993
    invoke-virtual {v0, p1}, Lcom/ibm/icu/text/MessageFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private format(ID[Ljava/lang/Object;Ljava/util/Map;Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;Ljava/text/FieldPosition;)V
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ID[",
            "Ljava/lang/Object;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;",
            "Ljava/text/FieldPosition;",
            ")V"
        }
    .end annotation

    move-object/from16 v7, p0

    move/from16 v0, p1

    move-object/from16 v6, p4

    move-object/from16 v5, p5

    move-object/from16 v4, p6

    .line 1585
    iget-object v1, v7, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v1}, Lcom/ibm/icu/text/MessagePattern;->getPatternString()Ljava/lang/String;

    move-result-object v2

    .line 1586
    iget-object v1, v7, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v1, v0}, Lcom/ibm/icu/text/MessagePattern;->getPart(I)Lcom/ibm/icu/text/MessagePattern$Part;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ibm/icu/text/MessagePattern$Part;->getLimit()I

    move-result v1

    add-int/lit8 v0, v0, 0x1

    move-object/from16 v3, p7

    .line 1588
    :goto_0
    iget-object v8, v7, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v8, v0}, Lcom/ibm/icu/text/MessagePattern;->getPart(I)Lcom/ibm/icu/text/MessagePattern$Part;

    move-result-object v8

    .line 1589
    invoke-virtual {v8}, Lcom/ibm/icu/text/MessagePattern$Part;->getType()Lcom/ibm/icu/text/MessagePattern$Part$Type;

    move-result-object v9

    .line 1590
    invoke-virtual {v8}, Lcom/ibm/icu/text/MessagePattern$Part;->getIndex()I

    move-result v10

    .line 1591
    invoke-virtual {v4, v2, v1, v10}, Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;->append(Ljava/lang/CharSequence;II)V

    .line 1592
    sget-object v1, Lcom/ibm/icu/text/MessagePattern$Part$Type;->MSG_LIMIT:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    if-ne v9, v1, :cond_0

    return-void

    .line 1595
    :cond_0
    invoke-virtual {v8}, Lcom/ibm/icu/text/MessagePattern$Part;->getLimit()I

    move-result v1

    .line 1596
    sget-object v10, Lcom/ibm/icu/text/MessagePattern$Part$Type;->REPLACE_NUMBER:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    if-ne v9, v10, :cond_2

    .line 1597
    iget-object v8, v7, Lcom/ibm/icu/text/MessageFormat;->stockNumberFormatter:Ljava/text/Format;

    if-nez v8, :cond_1

    .line 1598
    iget-object v8, v7, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    invoke-static {v8}, Lcom/ibm/icu/text/NumberFormat;->getInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/NumberFormat;

    move-result-object v8

    iput-object v8, v7, Lcom/ibm/icu/text/MessageFormat;->stockNumberFormatter:Ljava/text/Format;

    .line 1600
    :cond_1
    iget-object v8, v7, Lcom/ibm/icu/text/MessageFormat;->stockNumberFormatter:Ljava/text/Format;

    invoke-static/range {p2 .. p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v9

    invoke-virtual {v4, v8, v9}, Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;->formatAndAppend(Ljava/text/Format;Ljava/lang/Object;)V

    goto :goto_1

    .line 1603
    :cond_2
    sget-object v10, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_START:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    if-eq v9, v10, :cond_3

    :goto_1
    move-object v14, v2

    move-object v10, v4

    goto/16 :goto_e

    .line 1606
    :cond_3
    iget-object v1, v7, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v1, v0}, Lcom/ibm/icu/text/MessagePattern;->getLimitPartIndex(I)I

    move-result v1

    .line 1607
    invoke-virtual {v8}, Lcom/ibm/icu/text/MessagePattern$Part;->getArgType()Lcom/ibm/icu/text/MessagePattern$ArgType;

    move-result-object v8

    .line 1608
    iget-object v9, v7, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v9, v0}, Lcom/ibm/icu/text/MessagePattern;->getPart(I)Lcom/ibm/icu/text/MessagePattern$Part;

    move-result-object v9

    const-string/jumbo v10, "}"

    const-string/jumbo v11, "{"

    const/4 v12, 0x0

    if-eqz v6, :cond_6

    .line 1613
    invoke-virtual {v9}, Lcom/ibm/icu/text/MessagePattern$Part;->getValue()I

    move-result v9

    .line 1614
    invoke-static/range {p6 .. p6}, Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;->access$000(Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;)Ljava/util/List;

    move-result-object v13

    if-eqz v13, :cond_4

    .line 1616
    new-instance v13, Ljava/lang/Integer;

    invoke-direct {v13, v9}, Ljava/lang/Integer;-><init>(I)V

    goto :goto_2

    :cond_4
    move-object v13, v12

    :goto_2
    if-ltz v9, :cond_5

    .line 1618
    array-length v14, v6

    if-ge v9, v14, :cond_5

    .line 1619
    aget-object v9, v6, v9

    goto :goto_3

    .line 1622
    :cond_5
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    move-object/from16 v18, v12

    move-object v12, v9

    move-object/from16 v9, v18

    :goto_3
    move-object v15, v13

    goto :goto_5

    .line 1626
    :cond_6
    invoke-virtual {v9}, Lcom/ibm/icu/text/MessagePattern$Part;->getType()Lcom/ibm/icu/text/MessagePattern$Part$Type;

    move-result-object v13

    sget-object v14, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_NAME:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    if-ne v13, v14, :cond_7

    .line 1627
    iget-object v13, v7, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v13, v9}, Lcom/ibm/icu/text/MessagePattern;->getSubstring(Lcom/ibm/icu/text/MessagePattern$Part;)Ljava/lang/String;

    move-result-object v9

    goto :goto_4

    .line 1629
    :cond_7
    invoke-virtual {v9}, Lcom/ibm/icu/text/MessagePattern$Part;->getValue()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v9

    :goto_4
    move-object v13, v9

    if-eqz v5, :cond_8

    .line 1632
    invoke-interface {v5, v13}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_8

    .line 1633
    invoke-interface {v5, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    goto :goto_3

    .line 1636
    :cond_8
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    move-object v15, v13

    move-object/from16 v18, v12

    move-object v12, v9

    move-object/from16 v9, v18

    :goto_5
    add-int/lit8 v0, v0, 0x1

    .line 1640
    invoke-static/range {p6 .. p6}, Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;->access$500(Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;)I

    move-result v14

    if-eqz v12, :cond_9

    .line 1643
    invoke-virtual {v4, v12}, Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;->append(Ljava/lang/CharSequence;)V

    :goto_6
    move v13, v1

    move-object v10, v4

    move v0, v14

    move-object v1, v15

    move-object v14, v2

    move-object v15, v3

    goto/16 :goto_d

    :cond_9
    if-nez v9, :cond_a

    const-string v0, "null"

    .line 1645
    invoke-virtual {v4, v0}, Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;->append(Ljava/lang/CharSequence;)V

    goto :goto_6

    .line 1646
    :cond_a
    iget-object v10, v7, Lcom/ibm/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    if-eqz v10, :cond_10

    add-int/lit8 v11, v0, -0x2

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v10, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/text/Format;

    if-eqz v10, :cond_10

    .line 1648
    instance-of v0, v10, Ljava/text/ChoiceFormat;

    if-nez v0, :cond_c

    instance-of v0, v10, Lcom/ibm/icu/text/PluralFormat;

    if-nez v0, :cond_c

    instance-of v0, v10, Lcom/ibm/icu/text/SelectFormat;

    if-eqz v0, :cond_b

    goto :goto_7

    .line 1670
    :cond_b
    invoke-virtual {v4, v10, v9}, Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;->formatAndAppend(Ljava/text/Format;Ljava/lang/Object;)V

    goto :goto_6

    .line 1653
    :cond_c
    :goto_7
    invoke-virtual {v10, v9}, Ljava/text/Format;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/16 v8, 0x7b

    .line 1654
    invoke-virtual {v0, v8}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    if-gez v8, :cond_f

    const/16 v8, 0x27

    invoke-virtual {v0, v8}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    if-ltz v8, :cond_d

    iget-object v8, v7, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v8}, Lcom/ibm/icu/text/MessagePattern;->jdkAposMode()Z

    move-result v8

    if-nez v8, :cond_d

    goto :goto_9

    .line 1658
    :cond_d
    invoke-static/range {p6 .. p6}, Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;->access$000(Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;)Ljava/util/List;

    move-result-object v8

    if-nez v8, :cond_e

    .line 1659
    invoke-virtual {v4, v0}, Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;->append(Ljava/lang/CharSequence;)V

    goto :goto_8

    .line 1667
    :cond_e
    invoke-virtual {v4, v10, v9}, Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;->formatAndAppend(Ljava/text/Format;Ljava/lang/Object;)V

    :goto_8
    move/from16 v16, v14

    move-object/from16 v17, v15

    goto :goto_a

    .line 1656
    :cond_f
    :goto_9
    new-instance v8, Lcom/ibm/icu/text/MessageFormat;

    iget-object v9, v7, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    invoke-direct {v8, v0, v9}, Lcom/ibm/icu/text/MessageFormat;-><init>(Ljava/lang/String;Lcom/ibm/icu/util/ULocale;)V

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    const/4 v0, 0x0

    move-object/from16 v12, p4

    move-object/from16 v13, p5

    move/from16 v16, v14

    move-object/from16 v14, p6

    move-object/from16 v17, v15

    move-object v15, v0

    .line 1657
    invoke-direct/range {v8 .. v15}, Lcom/ibm/icu/text/MessageFormat;->format(ID[Ljava/lang/Object;Ljava/util/Map;Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;Ljava/text/FieldPosition;)V

    :goto_a
    move v13, v1

    move-object v14, v2

    move-object v15, v3

    move-object v10, v4

    goto/16 :goto_c

    :cond_10
    move/from16 v16, v14

    move-object/from16 v17, v15

    .line 1672
    sget-object v10, Lcom/ibm/icu/text/MessagePattern$ArgType;->NONE:Lcom/ibm/icu/text/MessagePattern$ArgType;

    if-eq v8, v10, :cond_18

    iget-object v10, v7, Lcom/ibm/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    if-eqz v10, :cond_11

    add-int/lit8 v11, v0, -0x2

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v10, v11}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_11

    goto/16 :goto_b

    .line 1693
    :cond_11
    sget-object v10, Lcom/ibm/icu/text/MessagePattern$ArgType;->CHOICE:Lcom/ibm/icu/text/MessagePattern$ArgType;

    const-string v11, "\' is not a Number"

    const-string v12, "\'"

    if-ne v8, v10, :cond_13

    .line 1694
    instance-of v8, v9, Ljava/lang/Number;

    if-eqz v8, :cond_12

    .line 1697
    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v8

    .line 1698
    iget-object v10, v7, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-static {v10, v0, v8, v9}, Lcom/ibm/icu/text/MessageFormat;->findChoiceSubMessage(Lcom/ibm/icu/text/MessagePattern;ID)I

    move-result v8

    const-wide/16 v9, 0x0

    move-object/from16 v0, p0

    move v13, v1

    move v1, v8

    move-object v14, v2

    move-object v15, v3

    move-wide v2, v9

    move-object v10, v4

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    .line 1699
    invoke-direct/range {v0 .. v6}, Lcom/ibm/icu/text/MessageFormat;->formatComplexSubMessage(ID[Ljava/lang/Object;Ljava/util/Map;Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;)V

    goto/16 :goto_c

    .line 1695
    :cond_12
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_13
    move v13, v1

    move-object v14, v2

    move-object v15, v3

    move-object v10, v4

    .line 1700
    sget-object v1, Lcom/ibm/icu/text/MessagePattern$ArgType;->PLURAL:Lcom/ibm/icu/text/MessagePattern$ArgType;

    if-ne v8, v1, :cond_16

    .line 1701
    instance-of v1, v9, Ljava/lang/Number;

    if-eqz v1, :cond_15

    .line 1704
    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    .line 1705
    iget-object v3, v7, Lcom/ibm/icu/text/MessageFormat;->pluralProvider:Lcom/ibm/icu/text/MessageFormat$PluralSelectorProvider;

    if-nez v3, :cond_14

    .line 1706
    new-instance v3, Lcom/ibm/icu/text/MessageFormat$PluralSelectorProvider;

    iget-object v4, v7, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    invoke-direct {v3, v4}, Lcom/ibm/icu/text/MessageFormat$PluralSelectorProvider;-><init>(Lcom/ibm/icu/util/ULocale;)V

    iput-object v3, v7, Lcom/ibm/icu/text/MessageFormat;->pluralProvider:Lcom/ibm/icu/text/MessageFormat$PluralSelectorProvider;

    .line 1708
    :cond_14
    iget-object v3, v7, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    iget-object v4, v7, Lcom/ibm/icu/text/MessageFormat;->pluralProvider:Lcom/ibm/icu/text/MessageFormat$PluralSelectorProvider;

    invoke-static {v3, v0, v4, v1, v2}, Lcom/ibm/icu/text/PluralFormat;->findSubMessage(Lcom/ibm/icu/text/MessagePattern;ILcom/ibm/icu/text/PluralFormat$PluralSelector;D)I

    move-result v3

    .line 1709
    iget-object v0, v7, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v0, v3}, Lcom/ibm/icu/text/MessagePattern;->getPluralOffset(I)D

    move-result-wide v4

    sub-double v4, v1, v4

    move-object/from16 v0, p0

    move v1, v3

    move-wide v2, v4

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    .line 1710
    invoke-direct/range {v0 .. v6}, Lcom/ibm/icu/text/MessageFormat;->formatComplexSubMessage(ID[Ljava/lang/Object;Ljava/util/Map;Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;)V

    goto/16 :goto_c

    .line 1702
    :cond_15
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1711
    :cond_16
    sget-object v1, Lcom/ibm/icu/text/MessagePattern$ArgType;->SELECT:Lcom/ibm/icu/text/MessagePattern$ArgType;

    if-ne v8, v1, :cond_17

    .line 1712
    iget-object v1, v7, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lcom/ibm/icu/text/SelectFormat;->findSubMessage(Lcom/ibm/icu/text/MessagePattern;ILjava/lang/String;)I

    move-result v1

    const-wide/16 v2, 0x0

    move-object/from16 v0, p0

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    .line 1713
    invoke-direct/range {v0 .. v6}, Lcom/ibm/icu/text/MessageFormat;->formatComplexSubMessage(ID[Ljava/lang/Object;Ljava/util/Map;Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;)V

    goto :goto_c

    .line 1716
    :cond_17
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "unexpected argType "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_18
    :goto_b
    move v13, v1

    move-object v14, v2

    move-object v15, v3

    move-object v10, v4

    .line 1677
    instance-of v0, v9, Ljava/lang/Number;

    if-eqz v0, :cond_1a

    .line 1679
    iget-object v0, v7, Lcom/ibm/icu/text/MessageFormat;->stockNumberFormatter:Ljava/text/Format;

    if-nez v0, :cond_19

    .line 1680
    iget-object v0, v7, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    invoke-static {v0}, Lcom/ibm/icu/text/NumberFormat;->getInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/NumberFormat;

    move-result-object v0

    iput-object v0, v7, Lcom/ibm/icu/text/MessageFormat;->stockNumberFormatter:Ljava/text/Format;

    .line 1682
    :cond_19
    iget-object v0, v7, Lcom/ibm/icu/text/MessageFormat;->stockNumberFormatter:Ljava/text/Format;

    invoke-virtual {v10, v0, v9}, Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;->formatAndAppend(Ljava/text/Format;Ljava/lang/Object;)V

    goto :goto_c

    .line 1683
    :cond_1a
    instance-of v0, v9, Ljava/util/Date;

    if-eqz v0, :cond_1c

    .line 1685
    iget-object v0, v7, Lcom/ibm/icu/text/MessageFormat;->stockDateFormatter:Ljava/text/Format;

    if-nez v0, :cond_1b

    .line 1686
    iget-object v0, v7, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    const/4 v1, 0x3

    invoke-static {v1, v1, v0}, Lcom/ibm/icu/text/DateFormat;->getDateTimeInstance(IILcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/DateFormat;

    move-result-object v0

    iput-object v0, v7, Lcom/ibm/icu/text/MessageFormat;->stockDateFormatter:Ljava/text/Format;

    .line 1689
    :cond_1b
    iget-object v0, v7, Lcom/ibm/icu/text/MessageFormat;->stockDateFormatter:Ljava/text/Format;

    invoke-virtual {v10, v0, v9}, Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;->formatAndAppend(Ljava/text/Format;Ljava/lang/Object;)V

    goto :goto_c

    .line 1691
    :cond_1c
    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;->append(Ljava/lang/CharSequence;)V

    :goto_c
    move/from16 v0, v16

    move-object/from16 v1, v17

    .line 1718
    :goto_d
    invoke-direct {v7, v10, v0, v15, v1}, Lcom/ibm/icu/text/MessageFormat;->updateMetaData(Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;ILjava/text/FieldPosition;Ljava/lang/Object;)Ljava/text/FieldPosition;

    move-result-object v0

    .line 1719
    iget-object v1, v7, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v1, v13}, Lcom/ibm/icu/text/MessagePattern;->getPart(I)Lcom/ibm/icu/text/MessagePattern$Part;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ibm/icu/text/MessagePattern$Part;->getLimit()I

    move-result v1

    move-object v3, v0

    move v0, v13

    :goto_e
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v6, p4

    move-object/from16 v5, p5

    move-object v4, v10

    move-object v2, v14

    goto/16 :goto_0
.end method

.method private format(Ljava/lang/Object;Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;Ljava/text/FieldPosition;)V
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 1958
    instance-of v1, p1, Ljava/util/Map;

    if-eqz v1, :cond_0

    goto :goto_0

    .line 1961
    :cond_0
    check-cast p1, [Ljava/lang/Object;

    check-cast p1, [Ljava/lang/Object;

    invoke-direct {p0, p1, v0, p2, p3}, Lcom/ibm/icu/text/MessageFormat;->format([Ljava/lang/Object;Ljava/util/Map;Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;Ljava/text/FieldPosition;)V

    goto :goto_1

    .line 1959
    :cond_1
    :goto_0
    check-cast p1, Ljava/util/Map;

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/ibm/icu/text/MessageFormat;->format([Ljava/lang/Object;Ljava/util/Map;Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;Ljava/text/FieldPosition;)V

    :goto_1
    return-void
.end method

.method private format([Ljava/lang/Object;Ljava/util/Map;Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;Ljava/text/FieldPosition;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Object;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;",
            "Ljava/text/FieldPosition;",
            ")V"
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 1974
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v0}, Lcom/ibm/icu/text/MessagePattern;->hasNamedArguments()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1975
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "This method is not available in MessageFormat objects that use alphanumeric argument names."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    move-object v0, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    .line 1979
    invoke-direct/range {v0 .. v7}, Lcom/ibm/icu/text/MessageFormat;->format(ID[Ljava/lang/Object;Ljava/util/Map;Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;Ljava/text/FieldPosition;)V

    return-void
.end method

.method private formatComplexSubMessage(ID[Ljava/lang/Object;Ljava/util/Map;Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ID[",
            "Ljava/lang/Object;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;",
            ")V"
        }
    .end annotation

    .line 1728
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v0}, Lcom/ibm/icu/text/MessagePattern;->jdkAposMode()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v8, 0x0

    move-object v1, p0

    move v2, p1

    move-wide v3, p2

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    .line 1729
    invoke-direct/range {v1 .. v8}, Lcom/ibm/icu/text/MessageFormat;->format(ID[Ljava/lang/Object;Ljava/util/Map;Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;Ljava/text/FieldPosition;)V

    return-void

    .line 1737
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v0}, Lcom/ibm/icu/text/MessagePattern;->getPatternString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 1740
    iget-object v2, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v2, p1}, Lcom/ibm/icu/text/MessagePattern;->getPart(I)Lcom/ibm/icu/text/MessagePattern$Part;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ibm/icu/text/MessagePattern$Part;->getLimit()I

    move-result v2

    .line 1742
    :cond_1
    :goto_0
    iget-object v3, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v3, p1}, Lcom/ibm/icu/text/MessagePattern;->getPart(I)Lcom/ibm/icu/text/MessagePattern$Part;

    move-result-object v3

    .line 1743
    invoke-virtual {v3}, Lcom/ibm/icu/text/MessagePattern$Part;->getType()Lcom/ibm/icu/text/MessagePattern$Part$Type;

    move-result-object v4

    .line 1744
    invoke-virtual {v3}, Lcom/ibm/icu/text/MessagePattern$Part;->getIndex()I

    move-result v5

    .line 1745
    sget-object v6, Lcom/ibm/icu/text/MessagePattern$Part$Type;->MSG_LIMIT:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    if-ne v4, v6, :cond_4

    if-nez v1, :cond_2

    .line 1747
    invoke-virtual {v0, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 1749
    :cond_2
    invoke-virtual {v1, v0, v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_1
    const/16 p2, 0x7b

    .line 1776
    invoke-virtual {p1, p2}, Ljava/lang/String;->indexOf(I)I

    move-result p2

    if-ltz p2, :cond_3

    .line 1777
    new-instance v0, Lcom/ibm/icu/text/MessageFormat;

    iget-object p2, p0, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    const-string p3, ""

    invoke-direct {v0, p3, p2}, Lcom/ibm/icu/text/MessageFormat;-><init>(Ljava/lang/String;Lcom/ibm/icu/util/ULocale;)V

    .line 1778
    sget-object p2, Lcom/ibm/icu/text/MessagePattern$ApostropheMode;->DOUBLE_REQUIRED:Lcom/ibm/icu/text/MessagePattern$ApostropheMode;

    invoke-virtual {v0, p1, p2}, Lcom/ibm/icu/text/MessageFormat;->applyPattern(Ljava/lang/String;Lcom/ibm/icu/text/MessagePattern$ApostropheMode;)V

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    const/4 v7, 0x0

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    .line 1779
    invoke-direct/range {v0 .. v7}, Lcom/ibm/icu/text/MessageFormat;->format(ID[Ljava/lang/Object;Ljava/util/Map;Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;Ljava/text/FieldPosition;)V

    goto :goto_2

    .line 1781
    :cond_3
    invoke-virtual {p6, p1}, Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;->append(Ljava/lang/CharSequence;)V

    :goto_2
    return-void

    .line 1752
    :cond_4
    sget-object v6, Lcom/ibm/icu/text/MessagePattern$Part$Type;->REPLACE_NUMBER:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    if-eq v4, v6, :cond_7

    sget-object v6, Lcom/ibm/icu/text/MessagePattern$Part$Type;->SKIP_SYNTAX:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    if-ne v4, v6, :cond_5

    goto :goto_3

    .line 1764
    :cond_5
    sget-object v3, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_START:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    if-ne v4, v3, :cond_1

    if-nez v1, :cond_6

    .line 1766
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1768
    :cond_6
    invoke-virtual {v1, v0, v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 1770
    iget-object v2, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v2, p1}, Lcom/ibm/icu/text/MessagePattern;->getLimitPartIndex(I)I

    move-result p1

    .line 1771
    iget-object v2, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v2, p1}, Lcom/ibm/icu/text/MessagePattern;->getPart(I)Lcom/ibm/icu/text/MessagePattern$Part;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ibm/icu/text/MessagePattern$Part;->getLimit()I

    move-result v2

    .line 1772
    invoke-static {v0, v5, v2, v1}, Lcom/ibm/icu/text/MessagePattern;->appendReducedApostrophes(Ljava/lang/String;IILjava/lang/StringBuilder;)V

    goto :goto_0

    :cond_7
    :goto_3
    if-nez v1, :cond_8

    .line 1754
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1756
    :cond_8
    invoke-virtual {v1, v0, v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 1757
    sget-object v2, Lcom/ibm/icu/text/MessagePattern$Part$Type;->REPLACE_NUMBER:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    if-ne v4, v2, :cond_a

    .line 1758
    iget-object v2, p0, Lcom/ibm/icu/text/MessageFormat;->stockNumberFormatter:Ljava/text/Format;

    if-nez v2, :cond_9

    .line 1759
    iget-object v2, p0, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    invoke-static {v2}, Lcom/ibm/icu/text/NumberFormat;->getInstance(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/NumberFormat;

    move-result-object v2

    iput-object v2, p0, Lcom/ibm/icu/text/MessageFormat;->stockNumberFormatter:Ljava/text/Format;

    .line 1761
    :cond_9
    iget-object v2, p0, Lcom/ibm/icu/text/MessageFormat;->stockNumberFormatter:Ljava/text/Format;

    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/text/Format;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1763
    :cond_a
    invoke-virtual {v3}, Lcom/ibm/icu/text/MessagePattern$Part;->getLimit()I

    move-result v2

    goto/16 :goto_0
.end method

.method private getArgName(I)Ljava/lang/String;
    .locals 2

    .line 547
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/text/MessagePattern;->getPart(I)Lcom/ibm/icu/text/MessagePattern$Part;

    move-result-object p1

    .line 548
    invoke-virtual {p1}, Lcom/ibm/icu/text/MessagePattern$Part;->getType()Lcom/ibm/icu/text/MessagePattern$Part$Type;

    move-result-object v0

    sget-object v1, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_NAME:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    if-ne v0, v1, :cond_0

    .line 549
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/text/MessagePattern;->getSubstring(Lcom/ibm/icu/text/MessagePattern$Part;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 551
    :cond_0
    invoke-virtual {p1}, Lcom/ibm/icu/text/MessagePattern$Part;->getValue()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getLiteralStringUntilNextArgument(I)Ljava/lang/String;
    .locals 6

    .line 1793
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1794
    iget-object v1, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v1}, Lcom/ibm/icu/text/MessagePattern;->getPatternString()Ljava/lang/String;

    move-result-object v1

    .line 1795
    iget-object v2, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v2, p1}, Lcom/ibm/icu/text/MessagePattern;->getPart(I)Lcom/ibm/icu/text/MessagePattern$Part;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ibm/icu/text/MessagePattern$Part;->getLimit()I

    move-result v2

    :goto_0
    add-int/lit8 p1, p1, 0x1

    .line 1797
    iget-object v3, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v3, p1}, Lcom/ibm/icu/text/MessagePattern;->getPart(I)Lcom/ibm/icu/text/MessagePattern$Part;

    move-result-object v3

    .line 1798
    invoke-virtual {v3}, Lcom/ibm/icu/text/MessagePattern$Part;->getType()Lcom/ibm/icu/text/MessagePattern$Part$Type;

    move-result-object v4

    .line 1799
    invoke-virtual {v3}, Lcom/ibm/icu/text/MessagePattern$Part;->getIndex()I

    move-result v5

    .line 1800
    invoke-virtual {v0, v1, v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 1801
    sget-object v2, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_START:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    if-eq v4, v2, :cond_1

    sget-object v2, Lcom/ibm/icu/text/MessagePattern$Part$Type;->MSG_LIMIT:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    if-ne v4, v2, :cond_0

    goto :goto_1

    .line 1806
    :cond_0
    invoke-virtual {v3}, Lcom/ibm/icu/text/MessagePattern$Part;->getLimit()I

    move-result v2

    goto :goto_0

    .line 1802
    :cond_1
    :goto_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static matchStringUntilLimitPart(Lcom/ibm/icu/text/MessagePattern;IILjava/lang/String;I)I
    .locals 6

    .line 1917
    invoke-virtual {p0}, Lcom/ibm/icu/text/MessagePattern;->getPatternString()Ljava/lang/String;

    move-result-object v0

    .line 1918
    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/MessagePattern;->getPart(I)Lcom/ibm/icu/text/MessagePattern$Part;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ibm/icu/text/MessagePattern$Part;->getLimit()I

    move-result v1

    const/4 v2, 0x0

    :cond_0
    :goto_0
    add-int/lit8 p1, p1, 0x1

    .line 1920
    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/MessagePattern;->getPart(I)Lcom/ibm/icu/text/MessagePattern$Part;

    move-result-object v3

    if-eq p1, p2, :cond_1

    .line 1921
    invoke-virtual {v3}, Lcom/ibm/icu/text/MessagePattern$Part;->getType()Lcom/ibm/icu/text/MessagePattern$Part$Type;

    move-result-object v4

    sget-object v5, Lcom/ibm/icu/text/MessagePattern$Part$Type;->SKIP_SYNTAX:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    if-ne v4, v5, :cond_0

    .line 1922
    :cond_1
    invoke-virtual {v3}, Lcom/ibm/icu/text/MessagePattern$Part;->getIndex()I

    move-result v4

    sub-int/2addr v4, v1

    if-eqz v4, :cond_2

    .line 1924
    invoke-virtual {p3, p4, v0, v1, v4}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v1

    if-nez v1, :cond_2

    const/4 p0, -0x1

    return p0

    :cond_2
    add-int/2addr v2, v4

    if-ne p1, p2, :cond_3

    return v2

    .line 1931
    :cond_3
    invoke-virtual {v3}, Lcom/ibm/icu/text/MessagePattern$Part;->getLimit()I

    move-result v1

    goto :goto_0
.end method

.method private nextTopLevelArgStart(I)I
    .locals 2

    if-eqz p1, :cond_0

    .line 526
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/text/MessagePattern;->getLimitPartIndex(I)I

    move-result p1

    .line 529
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Lcom/ibm/icu/text/MessagePattern;->getPartType(I)Lcom/ibm/icu/text/MessagePattern$Part$Type;

    move-result-object v0

    .line 530
    sget-object v1, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_START:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    if-ne v0, v1, :cond_1

    return p1

    .line 533
    :cond_1
    sget-object v1, Lcom/ibm/icu/text/MessagePattern$Part$Type;->MSG_LIMIT:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    if-ne v0, v1, :cond_0

    const/4 p1, -0x1

    return p1
.end method

.method private parse(ILjava/lang/String;Ljava/text/ParsePosition;[Ljava/lang/Object;Ljava/util/Map;)V
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/text/ParsePosition;",
            "[",
            "Ljava/lang/Object;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p5

    if-nez v2, :cond_0

    return-void

    .line 1232
    :cond_0
    iget-object v5, v0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v5}, Lcom/ibm/icu/text/MessagePattern;->getPatternString()Ljava/lang/String;

    move-result-object v5

    .line 1233
    iget-object v6, v0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v6, v1}, Lcom/ibm/icu/text/MessagePattern;->getPart(I)Lcom/ibm/icu/text/MessagePattern$Part;

    move-result-object v6

    invoke-virtual {v6}, Lcom/ibm/icu/text/MessagePattern$Part;->getLimit()I

    move-result v6

    .line 1234
    invoke-virtual/range {p3 .. p3}, Ljava/text/ParsePosition;->getIndex()I

    move-result v7

    .line 1235
    new-instance v8, Ljava/text/ParsePosition;

    const/4 v9, 0x0

    invoke-direct {v8, v9}, Ljava/text/ParsePosition;-><init>(I)V

    const/4 v10, 0x1

    add-int/2addr v1, v10

    .line 1238
    :goto_0
    iget-object v11, v0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v11, v1}, Lcom/ibm/icu/text/MessagePattern;->getPart(I)Lcom/ibm/icu/text/MessagePattern$Part;

    move-result-object v11

    .line 1239
    invoke-virtual {v11}, Lcom/ibm/icu/text/MessagePattern$Part;->getType()Lcom/ibm/icu/text/MessagePattern$Part$Type;

    move-result-object v12

    .line 1240
    invoke-virtual {v11}, Lcom/ibm/icu/text/MessagePattern$Part;->getIndex()I

    move-result v13

    sub-int/2addr v13, v6

    if-eqz v13, :cond_2

    .line 1243
    invoke-virtual {v5, v6, v2, v7, v13}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_1

    .line 1247
    :cond_1
    invoke-virtual {v3, v7}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    return-void

    :cond_2
    :goto_1
    add-int/2addr v7, v13

    .line 1250
    sget-object v6, Lcom/ibm/icu/text/MessagePattern$Part$Type;->MSG_LIMIT:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    if-ne v12, v6, :cond_3

    .line 1252
    invoke-virtual {v3, v7}, Ljava/text/ParsePosition;->setIndex(I)V

    return-void

    .line 1255
    :cond_3
    sget-object v6, Lcom/ibm/icu/text/MessagePattern$Part$Type;->SKIP_SYNTAX:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    if-eq v12, v6, :cond_15

    sget-object v6, Lcom/ibm/icu/text/MessagePattern$Part$Type;->INSERT_CHAR:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    if-ne v12, v6, :cond_4

    goto/16 :goto_c

    .line 1261
    :cond_4
    iget-object v6, v0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v6, v1}, Lcom/ibm/icu/text/MessagePattern;->getLimitPartIndex(I)I

    move-result v6

    .line 1263
    invoke-virtual {v11}, Lcom/ibm/icu/text/MessagePattern$Part;->getArgType()Lcom/ibm/icu/text/MessagePattern$ArgType;

    move-result-object v11

    .line 1264
    iget-object v12, v0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v12, v1}, Lcom/ibm/icu/text/MessagePattern;->getPart(I)Lcom/ibm/icu/text/MessagePattern$Part;

    move-result-object v12

    if-eqz p4, :cond_5

    .line 1270
    invoke-virtual {v12}, Lcom/ibm/icu/text/MessagePattern$Part;->getValue()I

    move-result v12

    .line 1271
    new-instance v14, Ljava/lang/Integer;

    invoke-direct {v14, v12}, Ljava/lang/Integer;-><init>(I)V

    const/4 v15, 0x0

    goto :goto_3

    .line 1273
    :cond_5
    invoke-virtual {v12}, Lcom/ibm/icu/text/MessagePattern$Part;->getType()Lcom/ibm/icu/text/MessagePattern$Part$Type;

    move-result-object v14

    sget-object v15, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_NAME:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    if-ne v14, v15, :cond_6

    .line 1274
    iget-object v14, v0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v14, v12}, Lcom/ibm/icu/text/MessagePattern;->getSubstring(Lcom/ibm/icu/text/MessagePattern$Part;)Ljava/lang/String;

    move-result-object v12

    goto :goto_2

    .line 1276
    :cond_6
    invoke-virtual {v12}, Lcom/ibm/icu/text/MessagePattern$Part;->getValue()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v12

    :goto_2
    move-object v14, v12

    move-object v15, v14

    const/4 v12, 0x0

    :goto_3
    add-int/lit8 v1, v1, 0x1

    .line 1285
    iget-object v9, v0, Lcom/ibm/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    if-eqz v9, :cond_8

    add-int/lit8 v16, v1, -0x2

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v9, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/text/Format;

    if-eqz v9, :cond_8

    .line 1287
    invoke-virtual {v8, v7}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 1288
    invoke-virtual {v9, v2, v8}, Ljava/text/Format;->parseObject(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/lang/Object;

    move-result-object v1

    .line 1289
    invoke-virtual {v8}, Ljava/text/ParsePosition;->getIndex()I

    move-result v9

    if-ne v9, v7, :cond_7

    .line 1290
    invoke-virtual {v3, v7}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    return-void

    .line 1294
    :cond_7
    invoke-virtual {v8}, Ljava/text/ParsePosition;->getIndex()I

    move-result v7

    :goto_4
    move v9, v7

    const/4 v7, 0x1

    goto/16 :goto_a

    .line 1295
    :cond_8
    sget-object v9, Lcom/ibm/icu/text/MessagePattern$ArgType;->NONE:Lcom/ibm/icu/text/MessagePattern$ArgType;

    if-eq v11, v9, :cond_f

    iget-object v9, v0, Lcom/ibm/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    if-eqz v9, :cond_9

    add-int/lit8 v13, v1, -0x2

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v9, v13}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_9

    goto :goto_7

    .line 1320
    :cond_9
    sget-object v9, Lcom/ibm/icu/text/MessagePattern$ArgType;->CHOICE:Lcom/ibm/icu/text/MessagePattern$ArgType;

    if-ne v11, v9, :cond_b

    .line 1321
    invoke-virtual {v8, v7}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 1322
    iget-object v9, v0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-static {v9, v1, v2, v8}, Lcom/ibm/icu/text/MessageFormat;->parseChoiceArgument(Lcom/ibm/icu/text/MessagePattern;ILjava/lang/String;Ljava/text/ParsePosition;)D

    move-result-wide v13

    .line 1323
    invoke-virtual {v8}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    if-ne v1, v7, :cond_a

    .line 1324
    invoke-virtual {v3, v7}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    return-void

    .line 1327
    :cond_a
    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    .line 1329
    invoke-virtual {v8}, Ljava/text/ParsePosition;->getIndex()I

    move-result v7

    goto :goto_4

    .line 1330
    :cond_b
    sget-object v1, Lcom/ibm/icu/text/MessagePattern$ArgType;->PLURAL:Lcom/ibm/icu/text/MessagePattern$ArgType;

    if-eq v11, v1, :cond_d

    sget-object v1, Lcom/ibm/icu/text/MessagePattern$ArgType;->SELECT:Lcom/ibm/icu/text/MessagePattern$ArgType;

    if-ne v11, v1, :cond_c

    goto :goto_5

    .line 1337
    :cond_c
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "unexpected argType "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1332
    :cond_d
    :goto_5
    new-instance v1, Ljava/lang/UnsupportedOperationException;

    sget-object v2, Lcom/ibm/icu/text/MessagePattern$ArgType;->PLURAL:Lcom/ibm/icu/text/MessagePattern$ArgType;

    if-ne v11, v2, :cond_e

    const-string v2, "Parsing of PluralFormat is not supported."

    goto :goto_6

    :cond_e
    const-string v2, "Parsing of SelectFormat is not supported."

    :goto_6
    invoke-direct {v1, v2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1302
    :cond_f
    :goto_7
    invoke-direct {v0, v6}, Lcom/ibm/icu/text/MessageFormat;->getLiteralStringUntilNextArgument(I)Ljava/lang/String;

    move-result-object v1

    .line 1304
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v9

    if-eqz v9, :cond_10

    .line 1305
    invoke-virtual {v2, v1, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    goto :goto_8

    .line 1307
    :cond_10
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v1

    :goto_8
    if-gez v1, :cond_11

    .line 1310
    invoke-virtual {v3, v7}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    return-void

    .line 1313
    :cond_11
    invoke-virtual {v2, v7, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    .line 1314
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v11, "{"

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v11, "}"

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_12

    move-object v13, v7

    goto :goto_9

    :cond_12
    const/4 v13, 0x0

    :goto_9
    xor-int/lit8 v7, v9, 0x1

    move v9, v1

    move-object v1, v13

    :goto_a
    if-eqz v7, :cond_14

    if-eqz p4, :cond_13

    .line 1341
    aput-object v1, p4, v12

    goto :goto_b

    :cond_13
    if-eqz v4, :cond_14

    .line 1343
    invoke-interface {v4, v15, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1346
    :cond_14
    :goto_b
    iget-object v1, v0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v1, v6}, Lcom/ibm/icu/text/MessagePattern;->getPart(I)Lcom/ibm/icu/text/MessagePattern$Part;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ibm/icu/text/MessagePattern$Part;->getLimit()I

    move-result v1

    move v7, v9

    move/from16 v17, v6

    move v6, v1

    move/from16 v1, v17

    goto :goto_d

    .line 1256
    :cond_15
    :goto_c
    invoke-virtual {v11}, Lcom/ibm/icu/text/MessagePattern$Part;->getLimit()I

    move-result v6

    :goto_d
    add-int/2addr v1, v10

    const/4 v9, 0x0

    goto/16 :goto_0
.end method

.method private static parseChoiceArgument(Lcom/ibm/icu/text/MessagePattern;ILjava/lang/String;Ljava/text/ParsePosition;)D
    .locals 7

    .line 1876
    invoke-virtual {p3}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    const-wide/high16 v1, 0x7ff8000000000000L    # Double.NaN

    move v3, v0

    .line 1880
    :goto_0
    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/MessagePattern;->getPartType(I)Lcom/ibm/icu/text/MessagePattern$Part$Type;

    move-result-object v4

    sget-object v5, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_LIMIT:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    if-eq v4, v5, :cond_2

    .line 1881
    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/MessagePattern;->getPart(I)Lcom/ibm/icu/text/MessagePattern$Part;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/ibm/icu/text/MessagePattern;->getNumericValue(Lcom/ibm/icu/text/MessagePattern$Part;)D

    move-result-wide v4

    add-int/lit8 p1, p1, 0x2

    .line 1883
    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/MessagePattern;->getLimitPartIndex(I)I

    move-result v6

    .line 1884
    invoke-static {p0, p1, v6, p2, v0}, Lcom/ibm/icu/text/MessageFormat;->matchStringUntilLimitPart(Lcom/ibm/icu/text/MessagePattern;IILjava/lang/String;I)I

    move-result p1

    if-ltz p1, :cond_1

    add-int/2addr p1, v0

    if-le p1, v3, :cond_1

    .line 1890
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    move v3, p1

    if-ne p1, v1, :cond_0

    move-wide v1, v4

    goto :goto_1

    :cond_0
    move-wide v1, v4

    :cond_1
    add-int/lit8 p1, v6, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    if-ne v3, v0, :cond_3

    .line 1898
    invoke-virtual {p3, v0}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    goto :goto_2

    .line 1900
    :cond_3
    invoke-virtual {p3, v3}, Ljava/text/ParsePosition;->setIndex(I)V

    :goto_2
    return-wide v1
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 2205
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    .line 2207
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 2208
    invoke-static {v0}, Lcom/ibm/icu/util/ULocale;->forLanguageTag(Ljava/lang/String;)Lcom/ibm/icu/util/ULocale;

    move-result-object v0

    iput-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    .line 2209
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/text/MessagePattern$ApostropheMode;

    .line 2210
    iget-object v1, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/ibm/icu/text/MessagePattern;->getApostropheMode()Lcom/ibm/icu/text/MessagePattern$ApostropheMode;

    move-result-object v1

    if-eq v0, v1, :cond_1

    .line 2211
    :cond_0
    new-instance v1, Lcom/ibm/icu/text/MessagePattern;

    invoke-direct {v1, v0}, Lcom/ibm/icu/text/MessagePattern;-><init>(Lcom/ibm/icu/text/MessagePattern$ApostropheMode;)V

    iput-object v1, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    .line 2213
    :cond_1
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 2215
    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/MessageFormat;->applyPattern(Ljava/lang/String;)V

    .line 2218
    :cond_2
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readInt()I

    move-result v0

    :goto_0
    if-lez v0, :cond_3

    .line 2219
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readInt()I

    move-result v1

    .line 2220
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/text/Format;

    .line 2221
    invoke-virtual {p0, v1, v2}, Lcom/ibm/icu/text/MessageFormat;->setFormat(ILjava/text/Format;)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 2224
    :cond_3
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readInt()I

    move-result v0

    :goto_1
    if-lez v0, :cond_4

    .line 2225
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readInt()I

    .line 2226
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    :cond_4
    return-void
.end method

.method private resetPattern()V
    .locals 1

    .line 1983
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    if-eqz v0, :cond_0

    .line 1984
    invoke-virtual {v0}, Lcom/ibm/icu/text/MessagePattern;->clear()V

    .line 1986
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    if-eqz v0, :cond_1

    .line 1987
    invoke-interface {v0}, Ljava/util/Map;->clear()V

    :cond_1
    const/4 v0, 0x0

    .line 1989
    iput-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->customFormatArgStarts:Ljava/util/Set;

    return-void
.end method

.method private setArgStartFormat(ILjava/text/Format;)V
    .locals 1

    .line 2266
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 2267
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    .line 2269
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private setCustomArgStartFormat(ILjava/text/Format;)V
    .locals 0

    .line 2277
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/MessageFormat;->setArgStartFormat(ILjava/text/Format;)V

    .line 2278
    iget-object p2, p0, Lcom/ibm/icu/text/MessageFormat;->customFormatArgStarts:Ljava/util/Set;

    if-nez p2, :cond_0

    .line 2279
    new-instance p2, Ljava/util/HashSet;

    invoke-direct {p2}, Ljava/util/HashSet;-><init>()V

    iput-object p2, p0, Lcom/ibm/icu/text/MessageFormat;->customFormatArgStarts:Ljava/util/Set;

    .line 2281
    :cond_0
    iget-object p2, p0, Lcom/ibm/icu/text/MessageFormat;->customFormatArgStarts:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private updateMetaData(Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;ILjava/text/FieldPosition;Ljava/lang/Object;)Ljava/text/FieldPosition;
    .locals 3

    .line 1812
    invoke-static {p1}, Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;->access$000(Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;->access$500(Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;)I

    move-result v0

    if-ge p2, v0, :cond_0

    .line 1813
    invoke-static {p1}, Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;->access$000(Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Lcom/ibm/icu/text/MessageFormat$AttributeAndPosition;

    invoke-static {p1}, Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;->access$500(Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;)I

    move-result v2

    invoke-direct {v1, p4, p2, v2}, Lcom/ibm/icu/text/MessageFormat$AttributeAndPosition;-><init>(Ljava/lang/Object;II)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    if-eqz p3, :cond_1

    .line 1815
    sget-object p4, Lcom/ibm/icu/text/MessageFormat$Field;->ARGUMENT:Lcom/ibm/icu/text/MessageFormat$Field;

    invoke-virtual {p3}, Ljava/text/FieldPosition;->getFieldAttribute()Ljava/text/Format$Field;

    move-result-object v0

    invoke-virtual {p4, v0}, Lcom/ibm/icu/text/MessageFormat$Field;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_1

    .line 1816
    invoke-virtual {p3, p2}, Ljava/text/FieldPosition;->setBeginIndex(I)V

    .line 1817
    invoke-static {p1}, Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;->access$500(Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;)I

    move-result p1

    invoke-virtual {p3, p1}, Ljava/text/FieldPosition;->setEndIndex(I)V

    const/4 p1, 0x0

    return-object p1

    :cond_1
    return-object p3
.end method

.method private writeObject(Ljava/io/ObjectOutputStream;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2171
    invoke-virtual {p1}, Ljava/io/ObjectOutputStream;->defaultWriteObject()V

    .line 2174
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    invoke-virtual {v0}, Lcom/ibm/icu/util/ULocale;->toLanguageTag()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 2176
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    if-nez v0, :cond_0

    .line 2177
    new-instance v0, Lcom/ibm/icu/text/MessagePattern;

    invoke-direct {v0}, Lcom/ibm/icu/text/MessagePattern;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    .line 2179
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v0}, Lcom/ibm/icu/text/MessagePattern;->getApostropheMode()Lcom/ibm/icu/text/MessagePattern$ApostropheMode;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 2181
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v0}, Lcom/ibm/icu/text/MessagePattern;->getPatternString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 2183
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->customFormatArgStarts:Ljava/util/Set;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 2186
    :cond_1
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->customFormatArgStarts:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeInt(I)V

    const/4 v0, 0x0

    const/4 v2, 0x0

    .line 2188
    :goto_0
    invoke-direct {p0, v0}, Lcom/ibm/icu/text/MessageFormat;->nextTopLevelArgStart(I)I

    move-result v0

    if-ltz v0, :cond_4

    .line 2189
    iget-object v3, p0, Lcom/ibm/icu/text/MessageFormat;->customFormatArgStarts:Ljava/util/Set;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 2190
    invoke-virtual {p1, v2}, Ljava/io/ObjectOutputStream;->writeInt(I)V

    .line 2191
    iget-object v3, p0, Lcom/ibm/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2184
    :cond_3
    :goto_1
    invoke-virtual {p1, v1}, Ljava/io/ObjectOutputStream;->writeInt(I)V

    .line 2197
    :cond_4
    invoke-virtual {p1, v1}, Ljava/io/ObjectOutputStream;->writeInt(I)V

    return-void
.end method


# virtual methods
.method public applyPattern(Ljava/lang/String;)V
    .locals 1

    .line 442
    :try_start_0
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    if-nez v0, :cond_0

    .line 443
    new-instance v0, Lcom/ibm/icu/text/MessagePattern;

    invoke-direct {v0, p1}, Lcom/ibm/icu/text/MessagePattern;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    goto :goto_0

    .line 445
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v0, p1}, Lcom/ibm/icu/text/MessagePattern;->parse(Ljava/lang/String;)Lcom/ibm/icu/text/MessagePattern;

    .line 448
    :goto_0
    invoke-direct {p0}, Lcom/ibm/icu/text/MessageFormat;->cacheExplicitFormats()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 450
    invoke-direct {p0}, Lcom/ibm/icu/text/MessageFormat;->resetPattern()V

    .line 451
    throw p1
.end method

.method public applyPattern(Ljava/lang/String;Lcom/ibm/icu/text/MessagePattern$ApostropheMode;)V
    .locals 1

    .line 472
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    if-nez v0, :cond_0

    .line 473
    new-instance v0, Lcom/ibm/icu/text/MessagePattern;

    invoke-direct {v0, p2}, Lcom/ibm/icu/text/MessagePattern;-><init>(Lcom/ibm/icu/text/MessagePattern$ApostropheMode;)V

    iput-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    goto :goto_0

    .line 474
    :cond_0
    invoke-virtual {v0}, Lcom/ibm/icu/text/MessagePattern;->getApostropheMode()Lcom/ibm/icu/text/MessagePattern$ApostropheMode;

    move-result-object v0

    if-eq p2, v0, :cond_1

    .line 475
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v0, p2}, Lcom/ibm/icu/text/MessagePattern;->clearPatternAndSetApostropheMode(Lcom/ibm/icu/text/MessagePattern$ApostropheMode;)V

    .line 477
    :cond_1
    :goto_0
    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/MessageFormat;->applyPattern(Ljava/lang/String;)V

    return-void
.end method

.method public clone()Ljava/lang/Object;
    .locals 6

    .line 1417
    invoke-super {p0}, Lcom/ibm/icu/text/UFormat;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/text/MessageFormat;

    .line 1419
    iget-object v1, p0, Lcom/ibm/icu/text/MessageFormat;->customFormatArgStarts:Ljava/util/Set;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 1420
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, v0, Lcom/ibm/icu/text/MessageFormat;->customFormatArgStarts:Ljava/util/Set;

    .line 1421
    iget-object v1, p0, Lcom/ibm/icu/text/MessageFormat;->customFormatArgStarts:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 1422
    iget-object v4, v0, Lcom/ibm/icu/text/MessageFormat;->customFormatArgStarts:Ljava/util/Set;

    invoke-interface {v4, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1425
    :cond_0
    iput-object v2, v0, Lcom/ibm/icu/text/MessageFormat;->customFormatArgStarts:Ljava/util/Set;

    .line 1428
    :cond_1
    iget-object v1, p0, Lcom/ibm/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    if-eqz v1, :cond_2

    .line 1429
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, v0, Lcom/ibm/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    .line 1430
    iget-object v1, p0, Lcom/ibm/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 1431
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 1432
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 1433
    iget-object v4, v0, Lcom/ibm/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 1436
    :cond_2
    iput-object v2, v0, Lcom/ibm/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    .line 1439
    :cond_3
    iget-object v1, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    if-nez v1, :cond_4

    move-object v1, v2

    goto :goto_2

    :cond_4
    invoke-virtual {v1}, Lcom/ibm/icu/text/MessagePattern;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ibm/icu/text/MessagePattern;

    :goto_2
    iput-object v1, v0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    .line 1440
    iget-object v1, p0, Lcom/ibm/icu/text/MessageFormat;->stockDateFormatter:Ljava/text/Format;

    if-nez v1, :cond_5

    move-object v1, v2

    goto :goto_3

    :cond_5
    invoke-virtual {v1}, Ljava/text/Format;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/text/Format;

    :goto_3
    iput-object v1, v0, Lcom/ibm/icu/text/MessageFormat;->stockDateFormatter:Ljava/text/Format;

    .line 1441
    iget-object v1, p0, Lcom/ibm/icu/text/MessageFormat;->stockNumberFormatter:Ljava/text/Format;

    if-nez v1, :cond_6

    move-object v1, v2

    goto :goto_4

    :cond_6
    invoke-virtual {v1}, Ljava/text/Format;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/text/Format;

    :goto_4
    iput-object v1, v0, Lcom/ibm/icu/text/MessageFormat;->stockNumberFormatter:Ljava/text/Format;

    .line 1443
    iput-object v2, v0, Lcom/ibm/icu/text/MessageFormat;->pluralProvider:Lcom/ibm/icu/text/MessageFormat$PluralSelectorProvider;

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    .line 1455
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 1457
    :cond_1
    check-cast p1, Lcom/ibm/icu/text/MessageFormat;

    .line 1458
    iget-object v2, p0, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    iget-object v3, p1, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    invoke-static {v2, v3}, Lcom/ibm/icu/impl/Utility;->objectEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    iget-object v3, p1, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-static {v2, v3}, Lcom/ibm/icu/impl/Utility;->objectEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/ibm/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    iget-object v3, p1, Lcom/ibm/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    invoke-static {v2, v3}, Lcom/ibm/icu/impl/Utility;->objectEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/ibm/icu/text/MessageFormat;->customFormatArgStarts:Ljava/util/Set;

    iget-object p1, p1, Lcom/ibm/icu/text/MessageFormat;->customFormatArgStarts:Ljava/util/Set;

    invoke-static {v2, p1}, Lcom/ibm/icu/impl/Utility;->objectEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_3
    :goto_1
    return v1
.end method

.method public final format(Ljava/lang/Object;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;
    .locals 1

    .line 1053
    new-instance v0, Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;

    invoke-direct {v0, p2}, Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;-><init>(Ljava/lang/StringBuffer;)V

    invoke-direct {p0, p1, v0, p3}, Lcom/ibm/icu/text/MessageFormat;->format(Ljava/lang/Object;Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;Ljava/text/FieldPosition;)V

    return-object p2
.end method

.method public final format(Ljava/util/Map;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/StringBuffer;",
            "Ljava/text/FieldPosition;",
            ")",
            "Ljava/lang/StringBuffer;"
        }
    .end annotation

    .line 971
    new-instance v0, Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;

    invoke-direct {v0, p2}, Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;-><init>(Ljava/lang/StringBuffer;)V

    const/4 v1, 0x0

    invoke-direct {p0, v1, p1, v0, p3}, Lcom/ibm/icu/text/MessageFormat;->format([Ljava/lang/Object;Ljava/util/Map;Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;Ljava/text/FieldPosition;)V

    return-object p2
.end method

.method public final format([Ljava/lang/Object;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;
    .locals 2

    .line 937
    new-instance v0, Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;

    invoke-direct {v0, p2}, Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;-><init>(Ljava/lang/StringBuffer;)V

    const/4 v1, 0x0

    invoke-direct {p0, p1, v1, v0, p3}, Lcom/ibm/icu/text/MessageFormat;->format([Ljava/lang/Object;Ljava/util/Map;Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;Ljava/text/FieldPosition;)V

    return-object p2
.end method

.method public formatToCharacterIterator(Ljava/lang/Object;)Ljava/text/AttributedCharacterIterator;
    .locals 5

    if-eqz p1, :cond_1

    .line 1098
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1099
    new-instance v1, Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;

    invoke-direct {v1, v0}, Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;-><init>(Ljava/lang/StringBuilder;)V

    .line 1100
    invoke-virtual {v1}, Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;->useAttributes()V

    const/4 v2, 0x0

    .line 1101
    invoke-direct {p0, p1, v1, v2}, Lcom/ibm/icu/text/MessageFormat;->format(Ljava/lang/Object;Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;Ljava/text/FieldPosition;)V

    .line 1102
    new-instance p1, Ljava/text/AttributedString;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/text/AttributedString;-><init>(Ljava/lang/String;)V

    .line 1103
    invoke-static {v1}, Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;->access$000(Lcom/ibm/icu/text/MessageFormat$AppendableWrapper;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ibm/icu/text/MessageFormat$AttributeAndPosition;

    .line 1104
    invoke-static {v1}, Lcom/ibm/icu/text/MessageFormat$AttributeAndPosition;->access$100(Lcom/ibm/icu/text/MessageFormat$AttributeAndPosition;)Ljava/text/AttributedCharacterIterator$Attribute;

    move-result-object v2

    invoke-static {v1}, Lcom/ibm/icu/text/MessageFormat$AttributeAndPosition;->access$200(Lcom/ibm/icu/text/MessageFormat$AttributeAndPosition;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v1}, Lcom/ibm/icu/text/MessageFormat$AttributeAndPosition;->access$300(Lcom/ibm/icu/text/MessageFormat$AttributeAndPosition;)I

    move-result v4

    invoke-static {v1}, Lcom/ibm/icu/text/MessageFormat$AttributeAndPosition;->access$400(Lcom/ibm/icu/text/MessageFormat$AttributeAndPosition;)I

    move-result v1

    invoke-virtual {p1, v2, v3, v4, v1}, Ljava/text/AttributedString;->addAttribute(Ljava/text/AttributedCharacterIterator$Attribute;Ljava/lang/Object;II)V

    goto :goto_0

    .line 1106
    :cond_0
    invoke-virtual {p1}, Ljava/text/AttributedString;->getIterator()Ljava/text/AttributedCharacterIterator;

    move-result-object p1

    return-object p1

    .line 1095
    :cond_1
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "formatToCharacterIterator must be passed non-null object"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method

.method public getApostropheMode()Lcom/ibm/icu/text/MessagePattern$ApostropheMode;
    .locals 1

    .line 487
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    if-nez v0, :cond_0

    .line 488
    new-instance v0, Lcom/ibm/icu/text/MessagePattern;

    invoke-direct {v0}, Lcom/ibm/icu/text/MessagePattern;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    .line 490
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v0}, Lcom/ibm/icu/text/MessagePattern;->getApostropheMode()Lcom/ibm/icu/text/MessagePattern$ApostropheMode;

    move-result-object v0

    return-object v0
.end method

.method public getArgumentNames()Ljava/util/Set;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 833
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    const/4 v1, 0x0

    .line 834
    :goto_0
    invoke-direct {p0, v1}, Lcom/ibm/icu/text/MessageFormat;->nextTopLevelArgStart(I)I

    move-result v1

    if-ltz v1, :cond_0

    add-int/lit8 v2, v1, 0x1

    .line 835
    invoke-direct {p0, v2}, Lcom/ibm/icu/text/MessageFormat;->getArgName(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public getFormatByArgumentName(Ljava/lang/String;)Ljava/text/Format;
    .locals 4

    .line 849
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 852
    :cond_0
    invoke-static {p1}, Lcom/ibm/icu/text/MessagePattern;->validateArgumentName(Ljava/lang/String;)I

    move-result v0

    const/4 v2, -0x1

    if-ge v0, v2, :cond_1

    return-object v1

    :cond_1
    const/4 v2, 0x0

    .line 856
    :cond_2
    invoke-direct {p0, v2}, Lcom/ibm/icu/text/MessageFormat;->nextTopLevelArgStart(I)I

    move-result v2

    if-ltz v2, :cond_3

    add-int/lit8 v3, v2, 0x1

    .line 857
    invoke-direct {p0, v3, p1, v0}, Lcom/ibm/icu/text/MessageFormat;->argNameMatches(ILjava/lang/String;I)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 858
    iget-object p1, p0, Lcom/ibm/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/text/Format;

    return-object p1

    :cond_3
    return-object v1
.end method

.method public getFormats()[Ljava/text/Format;
    .locals 4

    .line 818
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 819
    :goto_0
    invoke-direct {p0, v1}, Lcom/ibm/icu/text/MessageFormat;->nextTopLevelArgStart(I)I

    move-result v1

    if-ltz v1, :cond_1

    .line 820
    iget-object v2, p0, Lcom/ibm/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    if-nez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_1

    :cond_0
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/text/Format;

    :goto_1
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 822
    :cond_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Ljava/text/Format;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/text/Format;

    return-object v0
.end method

.method public getFormatsByArgumentIndex()[Ljava/text/Format;
    .locals 5

    .line 780
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v0}, Lcom/ibm/icu/text/MessagePattern;->hasNamedArguments()Z

    move-result v0

    if-nez v0, :cond_3

    .line 785
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 786
    :goto_0
    invoke-direct {p0, v1}, Lcom/ibm/icu/text/MessageFormat;->nextTopLevelArgStart(I)I

    move-result v1

    if-ltz v1, :cond_2

    .line 787
    iget-object v2, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    add-int/lit8 v3, v1, 0x1

    invoke-virtual {v2, v3}, Lcom/ibm/icu/text/MessagePattern;->getPart(I)Lcom/ibm/icu/text/MessagePattern$Part;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ibm/icu/text/MessagePattern$Part;->getValue()I

    move-result v2

    .line 788
    :goto_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    if-lt v2, v3, :cond_0

    .line 789
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 791
    :cond_0
    iget-object v3, p0, Lcom/ibm/icu/text/MessageFormat;->cachedFormatters:Ljava/util/Map;

    if-nez v3, :cond_1

    goto :goto_2

    :cond_1
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Ljava/text/Format;

    :goto_2
    invoke-virtual {v0, v2, v4}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 793
    :cond_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Ljava/text/Format;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/text/Format;

    return-object v0

    .line 781
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "This method is not available in MessageFormat objects that use alphanumeric argument names."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_4

    :goto_3
    throw v0

    :goto_4
    goto :goto_3
.end method

.method public getLocale()Ljava/util/Locale;
    .locals 1

    .line 417
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    invoke-virtual {v0}, Lcom/ibm/icu/util/ULocale;->toLocale()Ljava/util/Locale;

    move-result-object v0

    return-object v0
.end method

.method public getULocale()Lcom/ibm/icu/util/ULocale;
    .locals 1

    .line 427
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    .line 1472
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v0}, Lcom/ibm/icu/text/MessagePattern;->getPatternString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public parse(Ljava/lang/String;)[Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 1203
    new-instance v0, Ljava/text/ParsePosition;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/text/ParsePosition;-><init>(I)V

    .line 1204
    invoke-virtual {p0, p1, v0}, Lcom/ibm/icu/text/MessageFormat;->parse(Ljava/lang/String;Ljava/text/ParsePosition;)[Ljava/lang/Object;

    move-result-object p1

    .line 1205
    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    if-eqz v1, :cond_0

    return-object p1

    .line 1206
    :cond_0
    new-instance p1, Ljava/text/ParseException;

    invoke-virtual {v0}, Ljava/text/ParsePosition;->getErrorIndex()I

    move-result v0

    const-string v1, "MessageFormat parse error!"

    invoke-direct {p1, v1, v0}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw p1
.end method

.method public parse(Ljava/lang/String;Ljava/text/ParsePosition;)[Ljava/lang/Object;
    .locals 8

    .line 1140
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v0}, Lcom/ibm/icu/text/MessagePattern;->hasNamedArguments()Z

    move-result v0

    if-nez v0, :cond_3

    const/4 v0, -0x1

    const/4 v1, 0x0

    .line 1148
    :cond_0
    :goto_0
    invoke-direct {p0, v1}, Lcom/ibm/icu/text/MessageFormat;->nextTopLevelArgStart(I)I

    move-result v1

    if-ltz v1, :cond_1

    .line 1149
    iget-object v2, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    add-int/lit8 v3, v1, 0x1

    invoke-virtual {v2, v3}, Lcom/ibm/icu/text/MessagePattern;->getPart(I)Lcom/ibm/icu/text/MessagePattern$Part;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ibm/icu/text/MessagePattern$Part;->getValue()I

    move-result v2

    if-le v2, v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    .line 1154
    new-array v0, v0, [Ljava/lang/Object;

    .line 1156
    invoke-virtual {p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v7

    const/4 v2, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, v0

    .line 1157
    invoke-direct/range {v1 .. v6}, Lcom/ibm/icu/text/MessageFormat;->parse(ILjava/lang/String;Ljava/text/ParsePosition;[Ljava/lang/Object;Ljava/util/Map;)V

    .line 1158
    invoke-virtual {p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result p1

    if-ne p1, v7, :cond_2

    const/4 p1, 0x0

    return-object p1

    :cond_2
    return-object v0

    .line 1141
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "This method is not available in MessageFormat objects that use named argument."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method

.method public parseObject(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/lang/Object;
    .locals 1

    .line 1404
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v0}, Lcom/ibm/icu/text/MessagePattern;->hasNamedArguments()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1405
    invoke-virtual {p0, p1, p2}, Lcom/ibm/icu/text/MessageFormat;->parse(Ljava/lang/String;Ljava/text/ParsePosition;)[Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 1407
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/ibm/icu/text/MessageFormat;->parseToMap(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/util/Map;

    move-result-object p1

    return-object p1
.end method

.method public parseToMap(Ljava/lang/String;)Ljava/util/Map;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 1366
    new-instance v6, Ljava/text/ParsePosition;

    const/4 v0, 0x0

    invoke-direct {v6, v0}, Ljava/text/ParsePosition;-><init>(I)V

    .line 1367
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    const/4 v1, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v3, v6

    move-object v5, v7

    .line 1368
    invoke-direct/range {v0 .. v5}, Lcom/ibm/icu/text/MessageFormat;->parse(ILjava/lang/String;Ljava/text/ParsePosition;[Ljava/lang/Object;Ljava/util/Map;)V

    .line 1369
    invoke-virtual {v6}, Ljava/text/ParsePosition;->getIndex()I

    move-result p1

    if-eqz p1, :cond_0

    return-object v7

    .line 1370
    :cond_0
    new-instance p1, Ljava/text/ParseException;

    invoke-virtual {v6}, Ljava/text/ParsePosition;->getErrorIndex()I

    move-result v0

    const-string v1, "MessageFormat parse error!"

    invoke-direct {p1, v1, v0}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw p1
.end method

.method public parseToMap(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/util/Map;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/text/ParsePosition;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 1179
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 1180
    invoke-virtual {p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v7

    const/4 v1, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v5, v6

    .line 1181
    invoke-direct/range {v0 .. v5}, Lcom/ibm/icu/text/MessageFormat;->parse(ILjava/lang/String;Ljava/text/ParsePosition;[Ljava/lang/Object;Ljava/util/Map;)V

    .line 1182
    invoke-virtual {p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result p1

    if-ne p1, v7, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    return-object v6
.end method

.method public setFormat(ILjava/text/Format;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 745
    :goto_0
    invoke-direct {p0, v0}, Lcom/ibm/icu/text/MessageFormat;->nextTopLevelArgStart(I)I

    move-result v0

    if-ltz v0, :cond_1

    if-ne v1, p1, :cond_0

    .line 747
    invoke-direct {p0, v0, p2}, Lcom/ibm/icu/text/MessageFormat;->setCustomArgStartFormat(ILjava/text/Format;)V

    return-void

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 752
    :cond_1
    new-instance p2, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-direct {p2, p1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(I)V

    goto :goto_2

    :goto_1
    throw p2

    :goto_2
    goto :goto_1
.end method

.method public setFormatByArgumentIndex(ILjava/text/Format;)V
    .locals 3

    .line 682
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v0}, Lcom/ibm/icu/text/MessagePattern;->hasNamedArguments()Z

    move-result v0

    if-nez v0, :cond_2

    const/4 v0, 0x0

    .line 687
    :cond_0
    :goto_0
    invoke-direct {p0, v0}, Lcom/ibm/icu/text/MessageFormat;->nextTopLevelArgStart(I)I

    move-result v0

    if-ltz v0, :cond_1

    .line 688
    iget-object v1, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    add-int/lit8 v2, v0, 0x1

    invoke-virtual {v1, v2}, Lcom/ibm/icu/text/MessagePattern;->getPart(I)Lcom/ibm/icu/text/MessagePattern$Part;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ibm/icu/text/MessagePattern$Part;->getValue()I

    move-result v1

    if-ne v1, p1, :cond_0

    .line 689
    invoke-direct {p0, v0, p2}, Lcom/ibm/icu/text/MessageFormat;->setCustomArgStartFormat(ILjava/text/Format;)V

    goto :goto_0

    :cond_1
    return-void

    .line 683
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "This method is not available in MessageFormat objects that use alphanumeric argument names."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method

.method public setFormatByArgumentName(Ljava/lang/String;Ljava/text/Format;)V
    .locals 3

    .line 714
    invoke-static {p1}, Lcom/ibm/icu/text/MessagePattern;->validateArgumentName(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-ge v0, v1, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 718
    :cond_1
    :goto_0
    invoke-direct {p0, v1}, Lcom/ibm/icu/text/MessageFormat;->nextTopLevelArgStart(I)I

    move-result v1

    if-ltz v1, :cond_2

    add-int/lit8 v2, v1, 0x1

    .line 719
    invoke-direct {p0, v2, p1, v0}, Lcom/ibm/icu/text/MessageFormat;->argNameMatches(ILjava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 720
    invoke-direct {p0, v1, p2}, Lcom/ibm/icu/text/MessageFormat;->setCustomArgStartFormat(ILjava/text/Format;)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method public setFormats([Ljava/text/Format;)V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 653
    :goto_0
    array-length v2, p1

    if-ge v0, v2, :cond_0

    invoke-direct {p0, v1}, Lcom/ibm/icu/text/MessageFormat;->nextTopLevelArgStart(I)I

    move-result v1

    if-ltz v1, :cond_0

    .line 654
    aget-object v2, p1, v0

    invoke-direct {p0, v1, v2}, Lcom/ibm/icu/text/MessageFormat;->setCustomArgStartFormat(ILjava/text/Format;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setFormatsByArgumentIndex([Ljava/text/Format;)V
    .locals 3

    .line 583
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v0}, Lcom/ibm/icu/text/MessagePattern;->hasNamedArguments()Z

    move-result v0

    if-nez v0, :cond_2

    const/4 v0, 0x0

    .line 588
    :cond_0
    :goto_0
    invoke-direct {p0, v0}, Lcom/ibm/icu/text/MessageFormat;->nextTopLevelArgStart(I)I

    move-result v0

    if-ltz v0, :cond_1

    .line 589
    iget-object v1, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    add-int/lit8 v2, v0, 0x1

    invoke-virtual {v1, v2}, Lcom/ibm/icu/text/MessagePattern;->getPart(I)Lcom/ibm/icu/text/MessagePattern$Part;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ibm/icu/text/MessagePattern$Part;->getValue()I

    move-result v1

    .line 590
    array-length v2, p1

    if-ge v1, v2, :cond_0

    .line 591
    aget-object v1, p1, v1

    invoke-direct {p0, v0, v1}, Lcom/ibm/icu/text/MessageFormat;->setCustomArgStartFormat(ILjava/text/Format;)V

    goto :goto_0

    :cond_1
    return-void

    .line 584
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "This method is not available in MessageFormat objects that use alphanumeric argument names."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method

.method public setFormatsByArgumentName(Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/text/Format;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 618
    :cond_0
    :goto_0
    invoke-direct {p0, v0}, Lcom/ibm/icu/text/MessageFormat;->nextTopLevelArgStart(I)I

    move-result v0

    if-ltz v0, :cond_1

    add-int/lit8 v1, v0, 0x1

    .line 619
    invoke-direct {p0, v1}, Lcom/ibm/icu/text/MessageFormat;->getArgName(I)Ljava/lang/String;

    move-result-object v1

    .line 620
    invoke-interface {p1, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 621
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/text/Format;

    invoke-direct {p0, v0, v1}, Lcom/ibm/icu/text/MessageFormat;->setCustomArgStartFormat(ILjava/text/Format;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public setLocale(Lcom/ibm/icu/util/ULocale;)V
    .locals 1

    .line 401
    invoke-virtual {p0}, Lcom/ibm/icu/text/MessageFormat;->toPattern()Ljava/lang/String;

    move-result-object v0

    .line 402
    iput-object p1, p0, Lcom/ibm/icu/text/MessageFormat;->ulocale:Lcom/ibm/icu/util/ULocale;

    const/4 p1, 0x0

    .line 405
    iput-object p1, p0, Lcom/ibm/icu/text/MessageFormat;->stockDateFormatter:Ljava/text/Format;

    iput-object p1, p0, Lcom/ibm/icu/text/MessageFormat;->stockNumberFormatter:Ljava/text/Format;

    .line 406
    iput-object p1, p0, Lcom/ibm/icu/text/MessageFormat;->pluralProvider:Lcom/ibm/icu/text/MessageFormat$PluralSelectorProvider;

    .line 407
    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/MessageFormat;->applyPattern(Ljava/lang/String;)V

    return-void
.end method

.method public setLocale(Ljava/util/Locale;)V
    .locals 0

    .line 385
    invoke-static {p1}, Lcom/ibm/icu/util/ULocale;->forLocale(Ljava/util/Locale;)Lcom/ibm/icu/util/ULocale;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/MessageFormat;->setLocale(Lcom/ibm/icu/util/ULocale;)V

    return-void
.end method

.method public toPattern()Ljava/lang/String;
    .locals 2

    .line 507
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->customFormatArgStarts:Ljava/util/Set;

    if-nez v0, :cond_2

    .line 512
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    const-string v1, ""

    if-nez v0, :cond_0

    return-object v1

    .line 515
    :cond_0
    invoke-virtual {v0}, Lcom/ibm/icu/text/MessagePattern;->getPatternString()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    move-object v1, v0

    :goto_0
    return-object v1

    .line 508
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "toPattern() is not supported after custom Format objects have been set via setFormat() or similar APIs"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public usesNamedArguments()Z
    .locals 1

    .line 1022
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat;->msgPattern:Lcom/ibm/icu/text/MessagePattern;

    invoke-virtual {v0}, Lcom/ibm/icu/text/MessagePattern;->hasNamedArguments()Z

    move-result v0

    return v0
.end method
