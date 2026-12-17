.class public final enum Lcom/hughes/android/dictionary/engine/EntryTypeName;
.super Ljava/lang/Enum;
.source "EntryTypeName.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/hughes/android/dictionary/engine/EntryTypeName;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum ANTONYM_MULTI:Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum ANTONYM_SINGLE:Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum BRACKETED:Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum DERIVED_TERM:Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum FIVE_OR_MORE_WORDS:Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum FOUR_WORDS:Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum MULTIROW_HEAD_MANY_WORDS:Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum MULTIROW_HEAD_ONE_WORD:Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum MULTIROW_TAIL_MANY_WORDS:Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum MULTIROW_TAIL_ONE_WORD:Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum ONE_WORD:Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum PARENTHESIZED:Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum PART_OF_HYPHENATED:Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum SEE_ALSO:Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum SYNONYM_MULTI:Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum SYNONYM_SINGLE:Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum THREE_WORDS:Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum TWO_WORDS:Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum WIKTIONARY_BASE_FORM_MULTI:Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum WIKTIONARY_BASE_FORM_SINGLE:Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum WIKTIONARY_ENGLISH_DEF:Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum WIKTIONARY_ENGLISH_DEF_OTHER_LANG:Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum WIKTIONARY_ENGLISH_DEF_WIKI_LINK:Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum WIKTIONARY_EXAMPLE:Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum WIKTIONARY_INFLECTD_FORM_SINGLE:Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum WIKTIONARY_INFLECTED_FORM_MULTI:Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum WIKTIONARY_IS_FORM_OF_SOMETHING_ELSE:Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum WIKTIONARY_MENTIONED:Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum WIKTIONARY_TITLE_MULTI:Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum WIKTIONARY_TITLE_MULTI_DETAIL:Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum WIKTIONARY_TITLE_SINGLE:Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum WIKTIONARY_TITLE_SINGLE_DETAIL:Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum WIKTIONARY_TRANSLATION_OTHER_TEXT:Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum WIKTIONARY_TRANSLATION_SENSE:Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum WIKTIONARY_TRANSLATION_WIKI_TEXT:Lcom/hughes/android/dictionary/engine/EntryTypeName;

.field public static final enum WIKTIONARY_TRANSLITERATION:Lcom/hughes/android/dictionary/engine/EntryTypeName;


# instance fields
.field final mainWord:Z

.field final overridesStopList:Z

.field final singleWordInstance:Lcom/hughes/android/dictionary/engine/EntryTypeName;


# direct methods
.method static constructor <clinit>()V
    .locals 27

    .line 20
    new-instance v6, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v1, "WIKTIONARY_TITLE_SINGLE_DETAIL"

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;IZZLcom/hughes/android/dictionary/engine/EntryTypeName;)V

    sput-object v6, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_TITLE_SINGLE_DETAIL:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 21
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v8, "WIKTIONARY_TITLE_SINGLE"

    const/4 v9, 0x1

    const/4 v10, 0x1

    const/4 v11, 0x1

    const/4 v12, 0x0

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;IZZLcom/hughes/android/dictionary/engine/EntryTypeName;)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_TITLE_SINGLE:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 22
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v2, "WIKTIONARY_INFLECTD_FORM_SINGLE"

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;IZZLcom/hughes/android/dictionary/engine/EntryTypeName;)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_INFLECTD_FORM_SINGLE:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 25
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v8, "ONE_WORD"

    const/4 v9, 0x3

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;IZZLcom/hughes/android/dictionary/engine/EntryTypeName;)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->ONE_WORD:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 26
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v2, "MULTIROW_HEAD_ONE_WORD"

    const/4 v3, 0x4

    const/4 v4, 0x1

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;IZZLcom/hughes/android/dictionary/engine/EntryTypeName;)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->MULTIROW_HEAD_ONE_WORD:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 27
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v8, "MULTIROW_TAIL_ONE_WORD"

    const/4 v9, 0x5

    const/4 v10, 0x0

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;IZZLcom/hughes/android/dictionary/engine/EntryTypeName;)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->MULTIROW_TAIL_ONE_WORD:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 29
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v2, "SYNONYM_SINGLE"

    const/4 v3, 0x6

    const/4 v4, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;IZZLcom/hughes/android/dictionary/engine/EntryTypeName;)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->SYNONYM_SINGLE:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 30
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v8, "ANTONYM_SINGLE"

    const/4 v9, 0x7

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;IZZLcom/hughes/android/dictionary/engine/EntryTypeName;)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->ANTONYM_SINGLE:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 32
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    sget-object v6, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_TITLE_SINGLE_DETAIL:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v2, "WIKTIONARY_TITLE_MULTI_DETAIL"

    const/16 v3, 0x8

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;IZZLcom/hughes/android/dictionary/engine/EntryTypeName;)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_TITLE_MULTI_DETAIL:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 33
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    sget-object v12, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_TITLE_SINGLE:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v8, "WIKTIONARY_TITLE_MULTI"

    const/16 v9, 0x9

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;IZZLcom/hughes/android/dictionary/engine/EntryTypeName;)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_TITLE_MULTI:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 34
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v1, "WIKTIONARY_TRANSLITERATION"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_TRANSLITERATION:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 36
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    sget-object v8, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_INFLECTD_FORM_SINGLE:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v4, "WIKTIONARY_INFLECTED_FORM_MULTI"

    const/16 v5, 0xb

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v3, v0

    invoke-direct/range {v3 .. v8}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;IZZLcom/hughes/android/dictionary/engine/EntryTypeName;)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_INFLECTED_FORM_MULTI:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 37
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v1, "WIKTIONARY_ENGLISH_DEF_WIKI_LINK"

    const/16 v3, 0xc

    invoke-direct {v0, v1, v3}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_ENGLISH_DEF_WIKI_LINK:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 38
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v1, "WIKTIONARY_ENGLISH_DEF_OTHER_LANG"

    const/16 v4, 0xd

    invoke-direct {v0, v1, v4}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_ENGLISH_DEF_OTHER_LANG:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 39
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v1, "WIKTIONARY_ENGLISH_DEF"

    const/16 v5, 0xe

    invoke-direct {v0, v1, v5}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_ENGLISH_DEF:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 41
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    sget-object v11, Lcom/hughes/android/dictionary/engine/EntryTypeName;->SYNONYM_SINGLE:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v7, "SYNONYM_MULTI"

    const/16 v8, 0xf

    const/4 v9, 0x0

    const/4 v10, 0x1

    move-object v6, v0

    invoke-direct/range {v6 .. v11}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;IZZLcom/hughes/android/dictionary/engine/EntryTypeName;)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->SYNONYM_MULTI:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 42
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    sget-object v17, Lcom/hughes/android/dictionary/engine/EntryTypeName;->ANTONYM_SINGLE:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v13, "ANTONYM_MULTI"

    const/16 v14, 0x10

    const/4 v15, 0x0

    const/16 v16, 0x1

    move-object v12, v0

    invoke-direct/range {v12 .. v17}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;IZZLcom/hughes/android/dictionary/engine/EntryTypeName;)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->ANTONYM_MULTI:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 43
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v7, "DERIVED_TERM"

    const/16 v8, 0x11

    const/4 v11, 0x0

    move-object v6, v0

    invoke-direct/range {v6 .. v11}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;IZZLcom/hughes/android/dictionary/engine/EntryTypeName;)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->DERIVED_TERM:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 45
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v1, "TWO_WORDS"

    const/16 v6, 0x12

    invoke-direct {v0, v1, v6}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->TWO_WORDS:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 46
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v1, "THREE_WORDS"

    const/16 v7, 0x13

    invoke-direct {v0, v1, v7}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->THREE_WORDS:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 47
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v1, "FOUR_WORDS"

    const/16 v8, 0x14

    invoke-direct {v0, v1, v8}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->FOUR_WORDS:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 48
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v1, "FIVE_OR_MORE_WORDS"

    const/16 v9, 0x15

    invoke-direct {v0, v1, v9}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->FIVE_OR_MORE_WORDS:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 49
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v1, "WIKTIONARY_TRANSLATION_WIKI_TEXT"

    const/16 v10, 0x16

    invoke-direct {v0, v1, v10}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_TRANSLATION_WIKI_TEXT:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 50
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v1, "WIKTIONARY_TRANSLATION_OTHER_TEXT"

    const/16 v11, 0x17

    invoke-direct {v0, v1, v11}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_TRANSLATION_OTHER_TEXT:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 53
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v13, "WIKTIONARY_IS_FORM_OF_SOMETHING_ELSE"

    const/16 v14, 0x18

    const/16 v17, 0x0

    move-object v12, v0

    invoke-direct/range {v12 .. v17}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;IZZLcom/hughes/android/dictionary/engine/EntryTypeName;)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_IS_FORM_OF_SOMETHING_ELSE:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 55
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v1, "MULTIROW_HEAD_MANY_WORDS"

    const/16 v12, 0x19

    invoke-direct {v0, v1, v12}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->MULTIROW_HEAD_MANY_WORDS:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 56
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v1, "MULTIROW_TAIL_MANY_WORDS"

    const/16 v13, 0x1a

    invoke-direct {v0, v1, v13}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->MULTIROW_TAIL_MANY_WORDS:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 57
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v1, "WIKTIONARY_EXAMPLE"

    const/16 v14, 0x1b

    invoke-direct {v0, v1, v14}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_EXAMPLE:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 60
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v1, "WIKTIONARY_BASE_FORM_SINGLE"

    const/16 v15, 0x1c

    invoke-direct {v0, v1, v15}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_BASE_FORM_SINGLE:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 61
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    sget-object v21, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_BASE_FORM_SINGLE:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v17, "WIKTIONARY_BASE_FORM_MULTI"

    const/16 v18, 0x1d

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v16, v0

    invoke-direct/range {v16 .. v21}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;IZZLcom/hughes/android/dictionary/engine/EntryTypeName;)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_BASE_FORM_MULTI:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 62
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v1, "PART_OF_HYPHENATED"

    const/16 v15, 0x1e

    invoke-direct {v0, v1, v15}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->PART_OF_HYPHENATED:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 63
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v1, "BRACKETED"

    const/16 v15, 0x1f

    invoke-direct {v0, v1, v15}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->BRACKETED:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 64
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v1, "PARENTHESIZED"

    const/16 v15, 0x20

    invoke-direct {v0, v1, v15}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->PARENTHESIZED:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 65
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v1, "WIKTIONARY_TRANSLATION_SENSE"

    const/16 v15, 0x21

    invoke-direct {v0, v1, v15}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_TRANSLATION_SENSE:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 66
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v1, "SEE_ALSO"

    const/16 v15, 0x22

    invoke-direct {v0, v1, v15}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->SEE_ALSO:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 67
    new-instance v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const-string v22, "WIKTIONARY_MENTIONED"

    const/16 v23, 0x23

    const/16 v24, 0x0

    const/16 v25, 0x1

    const/16 v26, 0x0

    move-object/from16 v21, v0

    invoke-direct/range {v21 .. v26}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;IZZLcom/hughes/android/dictionary/engine/EntryTypeName;)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_MENTIONED:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const/16 v1, 0x24

    new-array v1, v1, [Lcom/hughes/android/dictionary/engine/EntryTypeName;

    .line 18
    sget-object v21, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_TITLE_SINGLE_DETAIL:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const/16 v22, 0x0

    aput-object v21, v1, v22

    sget-object v21, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_TITLE_SINGLE:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const/16 v22, 0x1

    aput-object v21, v1, v22

    sget-object v21, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_INFLECTD_FORM_SINGLE:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const/16 v22, 0x2

    aput-object v21, v1, v22

    sget-object v21, Lcom/hughes/android/dictionary/engine/EntryTypeName;->ONE_WORD:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const/16 v22, 0x3

    aput-object v21, v1, v22

    sget-object v21, Lcom/hughes/android/dictionary/engine/EntryTypeName;->MULTIROW_HEAD_ONE_WORD:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const/16 v22, 0x4

    aput-object v21, v1, v22

    sget-object v21, Lcom/hughes/android/dictionary/engine/EntryTypeName;->MULTIROW_TAIL_ONE_WORD:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const/16 v22, 0x5

    aput-object v21, v1, v22

    sget-object v21, Lcom/hughes/android/dictionary/engine/EntryTypeName;->SYNONYM_SINGLE:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const/16 v22, 0x6

    aput-object v21, v1, v22

    sget-object v21, Lcom/hughes/android/dictionary/engine/EntryTypeName;->ANTONYM_SINGLE:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const/16 v22, 0x7

    aput-object v21, v1, v22

    sget-object v21, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_TITLE_MULTI_DETAIL:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const/16 v22, 0x8

    aput-object v21, v1, v22

    sget-object v21, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_TITLE_MULTI:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const/16 v22, 0x9

    aput-object v21, v1, v22

    sget-object v21, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_TRANSLITERATION:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    aput-object v21, v1, v2

    sget-object v2, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_INFLECTED_FORM_MULTI:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const/16 v21, 0xb

    aput-object v2, v1, v21

    sget-object v2, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_ENGLISH_DEF_WIKI_LINK:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    aput-object v2, v1, v3

    sget-object v2, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_ENGLISH_DEF_OTHER_LANG:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    aput-object v2, v1, v4

    sget-object v2, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_ENGLISH_DEF:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    aput-object v2, v1, v5

    sget-object v2, Lcom/hughes/android/dictionary/engine/EntryTypeName;->SYNONYM_MULTI:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const/16 v3, 0xf

    aput-object v2, v1, v3

    sget-object v2, Lcom/hughes/android/dictionary/engine/EntryTypeName;->ANTONYM_MULTI:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const/16 v3, 0x10

    aput-object v2, v1, v3

    sget-object v2, Lcom/hughes/android/dictionary/engine/EntryTypeName;->DERIVED_TERM:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const/16 v3, 0x11

    aput-object v2, v1, v3

    sget-object v2, Lcom/hughes/android/dictionary/engine/EntryTypeName;->TWO_WORDS:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    aput-object v2, v1, v6

    sget-object v2, Lcom/hughes/android/dictionary/engine/EntryTypeName;->THREE_WORDS:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    aput-object v2, v1, v7

    sget-object v2, Lcom/hughes/android/dictionary/engine/EntryTypeName;->FOUR_WORDS:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    aput-object v2, v1, v8

    sget-object v2, Lcom/hughes/android/dictionary/engine/EntryTypeName;->FIVE_OR_MORE_WORDS:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    aput-object v2, v1, v9

    sget-object v2, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_TRANSLATION_WIKI_TEXT:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    aput-object v2, v1, v10

    sget-object v2, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_TRANSLATION_OTHER_TEXT:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    aput-object v2, v1, v11

    sget-object v2, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_IS_FORM_OF_SOMETHING_ELSE:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const/16 v3, 0x18

    aput-object v2, v1, v3

    sget-object v2, Lcom/hughes/android/dictionary/engine/EntryTypeName;->MULTIROW_HEAD_MANY_WORDS:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    aput-object v2, v1, v12

    sget-object v2, Lcom/hughes/android/dictionary/engine/EntryTypeName;->MULTIROW_TAIL_MANY_WORDS:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    aput-object v2, v1, v13

    sget-object v2, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_EXAMPLE:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    aput-object v2, v1, v14

    sget-object v2, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_BASE_FORM_SINGLE:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const/16 v3, 0x1c

    aput-object v2, v1, v3

    sget-object v2, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_BASE_FORM_MULTI:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const/16 v3, 0x1d

    aput-object v2, v1, v3

    sget-object v2, Lcom/hughes/android/dictionary/engine/EntryTypeName;->PART_OF_HYPHENATED:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const/16 v3, 0x1e

    aput-object v2, v1, v3

    sget-object v2, Lcom/hughes/android/dictionary/engine/EntryTypeName;->BRACKETED:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const/16 v3, 0x1f

    aput-object v2, v1, v3

    sget-object v2, Lcom/hughes/android/dictionary/engine/EntryTypeName;->PARENTHESIZED:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const/16 v3, 0x20

    aput-object v2, v1, v3

    sget-object v2, Lcom/hughes/android/dictionary/engine/EntryTypeName;->WIKTIONARY_TRANSLATION_SENSE:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    const/16 v3, 0x21

    aput-object v2, v1, v3

    sget-object v2, Lcom/hughes/android/dictionary/engine/EntryTypeName;->SEE_ALSO:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    aput-object v2, v1, v15

    const/16 v2, 0x23

    aput-object v0, v1, v2

    sput-object v1, Lcom/hughes/android/dictionary/engine/EntryTypeName;->$VALUES:[Lcom/hughes/android/dictionary/engine/EntryTypeName;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    .line 75
    invoke-direct/range {v0 .. v5}, Lcom/hughes/android/dictionary/engine/EntryTypeName;-><init>(Ljava/lang/String;IZZLcom/hughes/android/dictionary/engine/EntryTypeName;)V

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IZZLcom/hughes/android/dictionary/engine/EntryTypeName;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZ",
            "Lcom/hughes/android/dictionary/engine/EntryTypeName;",
            ")V"
        }
    .end annotation

    .line 78
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 79
    iput-boolean p3, p0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->mainWord:Z

    .line 80
    iput-boolean p4, p0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->overridesStopList:Z

    if-nez p5, :cond_0

    move-object p5, p0

    .line 81
    :cond_0
    iput-object p5, p0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->singleWordInstance:Lcom/hughes/android/dictionary/engine/EntryTypeName;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/hughes/android/dictionary/engine/EntryTypeName;
    .locals 1

    .line 18
    const-class v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/hughes/android/dictionary/engine/EntryTypeName;

    return-object p0
.end method

.method public static values()[Lcom/hughes/android/dictionary/engine/EntryTypeName;
    .locals 1

    .line 18
    sget-object v0, Lcom/hughes/android/dictionary/engine/EntryTypeName;->$VALUES:[Lcom/hughes/android/dictionary/engine/EntryTypeName;

    invoke-virtual {v0}, [Lcom/hughes/android/dictionary/engine/EntryTypeName;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/hughes/android/dictionary/engine/EntryTypeName;

    return-object v0
.end method
