.class synthetic Lde/telekom/epub/reader/menu/ReaderMenuView$5;
.super Ljava/lang/Object;
.source "ReaderMenuView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/menu/ReaderMenuView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$de$telekom$epub$reader$menu$FontSettings$LetterSpaceOptions:[I

.field static final synthetic $SwitchMap$de$telekom$epub$reader$menu$FontSettings$LineHeightOptions:[I

.field static final synthetic $SwitchMap$de$telekom$epub$reader$menu$FontSettings$PageMarginOptions:[I

.field static final synthetic $SwitchMap$de$telekom$epub$reader$menu$FontSettings$TextAlignOptions:[I

.field static final synthetic $SwitchMap$de$telekom$epub$reader$menu$FontSettings$WordSpacingOptions:[I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 669
    invoke-static {}, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;->values()[Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lde/telekom/epub/reader/menu/ReaderMenuView$5;->$SwitchMap$de$telekom$epub$reader$menu$FontSettings$LetterSpaceOptions:[I

    const/4 v1, 0x1

    :try_start_0
    sget-object v2, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;->DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;

    invoke-virtual {v2}, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x2

    :try_start_1
    sget-object v2, Lde/telekom/epub/reader/menu/ReaderMenuView$5;->$SwitchMap$de$telekom$epub$reader$menu$FontSettings$LetterSpaceOptions:[I

    sget-object v3, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;->SLIGHTLY_BIGGER:Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;

    invoke-virtual {v3}, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;->ordinal()I

    move-result v3

    aput v0, v2, v3
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    const/4 v2, 0x3

    :try_start_2
    sget-object v3, Lde/telekom/epub/reader/menu/ReaderMenuView$5;->$SwitchMap$de$telekom$epub$reader$menu$FontSettings$LetterSpaceOptions:[I

    sget-object v4, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;->BIG:Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;

    invoke-virtual {v4}, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    .line 648
    :catch_2
    invoke-static {}, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;->values()[Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;

    move-result-object v3

    array-length v3, v3

    new-array v3, v3, [I

    sput-object v3, Lde/telekom/epub/reader/menu/ReaderMenuView$5;->$SwitchMap$de$telekom$epub$reader$menu$FontSettings$WordSpacingOptions:[I

    :try_start_3
    sget-object v4, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;->DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;

    invoke-virtual {v4}, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;->ordinal()I

    move-result v4

    aput v1, v3, v4
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    :try_start_4
    sget-object v3, Lde/telekom/epub/reader/menu/ReaderMenuView$5;->$SwitchMap$de$telekom$epub$reader$menu$FontSettings$WordSpacingOptions:[I

    sget-object v4, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;->NARROW:Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;

    invoke-virtual {v4}, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;->ordinal()I

    move-result v4

    aput v0, v3, v4
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    :try_start_5
    sget-object v3, Lde/telekom/epub/reader/menu/ReaderMenuView$5;->$SwitchMap$de$telekom$epub$reader$menu$FontSettings$WordSpacingOptions:[I

    sget-object v4, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;->WIDE:Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;

    invoke-virtual {v4}, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_5

    .line 627
    :catch_5
    invoke-static {}, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;->values()[Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;

    move-result-object v3

    array-length v3, v3

    new-array v3, v3, [I

    sput-object v3, Lde/telekom/epub/reader/menu/ReaderMenuView$5;->$SwitchMap$de$telekom$epub$reader$menu$FontSettings$LineHeightOptions:[I

    :try_start_6
    sget-object v4, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;->DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;

    invoke-virtual {v4}, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;->ordinal()I

    move-result v4

    aput v1, v3, v4
    :try_end_6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6 .. :try_end_6} :catch_6

    :catch_6
    :try_start_7
    sget-object v3, Lde/telekom/epub/reader/menu/ReaderMenuView$5;->$SwitchMap$de$telekom$epub$reader$menu$FontSettings$LineHeightOptions:[I

    sget-object v4, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;->WIDE:Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;

    invoke-virtual {v4}, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;->ordinal()I

    move-result v4

    aput v0, v3, v4
    :try_end_7
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_7} :catch_7

    :catch_7
    :try_start_8
    sget-object v3, Lde/telekom/epub/reader/menu/ReaderMenuView$5;->$SwitchMap$de$telekom$epub$reader$menu$FontSettings$LineHeightOptions:[I

    sget-object v4, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;->NARROW:Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;

    invoke-virtual {v4}, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_8} :catch_8

    .line 605
    :catch_8
    invoke-static {}, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->values()[Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    move-result-object v3

    array-length v3, v3

    new-array v3, v3, [I

    sput-object v3, Lde/telekom/epub/reader/menu/ReaderMenuView$5;->$SwitchMap$de$telekom$epub$reader$menu$FontSettings$TextAlignOptions:[I

    :try_start_9
    sget-object v4, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    invoke-virtual {v4}, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->ordinal()I

    move-result v4

    aput v1, v3, v4
    :try_end_9
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_9} :catch_9

    :catch_9
    :try_start_a
    sget-object v3, Lde/telekom/epub/reader/menu/ReaderMenuView$5;->$SwitchMap$de$telekom$epub$reader$menu$FontSettings$TextAlignOptions:[I

    sget-object v4, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->LEFT:Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    invoke-virtual {v4}, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->ordinal()I

    move-result v4

    aput v0, v3, v4
    :try_end_a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a .. :try_end_a} :catch_a

    :catch_a
    :try_start_b
    sget-object v3, Lde/telekom/epub/reader/menu/ReaderMenuView$5;->$SwitchMap$de$telekom$epub$reader$menu$FontSettings$TextAlignOptions:[I

    sget-object v4, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->JUSTIFY:Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    invoke-virtual {v4}, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_b .. :try_end_b} :catch_b

    :catch_b
    :try_start_c
    sget-object v3, Lde/telekom/epub/reader/menu/ReaderMenuView$5;->$SwitchMap$de$telekom$epub$reader$menu$FontSettings$TextAlignOptions:[I

    sget-object v4, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->CENTER:Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    invoke-virtual {v4}, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->ordinal()I

    move-result v4

    const/4 v5, 0x4

    aput v5, v3, v4
    :try_end_c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_c} :catch_c

    .line 583
    :catch_c
    invoke-static {}, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;->values()[Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;

    move-result-object v3

    array-length v3, v3

    new-array v3, v3, [I

    sput-object v3, Lde/telekom/epub/reader/menu/ReaderMenuView$5;->$SwitchMap$de$telekom$epub$reader$menu$FontSettings$PageMarginOptions:[I

    :try_start_d
    sget-object v4, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;->DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;

    invoke-virtual {v4}, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;->ordinal()I

    move-result v4

    aput v1, v3, v4
    :try_end_d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_d .. :try_end_d} :catch_d

    :catch_d
    :try_start_e
    sget-object v1, Lde/telekom/epub/reader/menu/ReaderMenuView$5;->$SwitchMap$de$telekom$epub$reader$menu$FontSettings$PageMarginOptions:[I

    sget-object v3, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;->NONE:Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;

    invoke-virtual {v3}, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;->ordinal()I

    move-result v3

    aput v0, v1, v3
    :try_end_e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_e .. :try_end_e} :catch_e

    :catch_e
    :try_start_f
    sget-object v0, Lde/telekom/epub/reader/menu/ReaderMenuView$5;->$SwitchMap$de$telekom$epub$reader$menu$FontSettings$PageMarginOptions:[I

    sget-object v1, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;->BIG:Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;

    invoke-virtual {v1}, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;->ordinal()I

    move-result v1

    aput v2, v0, v1
    :try_end_f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_f .. :try_end_f} :catch_f

    :catch_f
    return-void
.end method
