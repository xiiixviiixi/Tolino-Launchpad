.class public Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;
.super Lde/telekom/epub/ui/dialog/TelekomReaderDialog;
.source "FontSettingsDialogNG.java"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontNavigationOnClickListener;,
        Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$DialogControlButtonListener;,
        Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$ResetButtonOnClickListener;,
        Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$TextFrameOnClickListener;,
        Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$TextAlignOnClickListener;,
        Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$LineHeightOnClickListener;,
        Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontFaceButtonOnClickListener;,
        Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontSizeSeekbarListener;,
        Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontChangeListener;
    }
.end annotation


# static fields
.field private static final COUNT_PRE_INSTALLED_FONTS:I = 0x7


# instance fields
.field private backButton:Landroid/view/View;

.field private buttonAlignCenter:Landroid/view/View;

.field private buttonAlignJustify:Landroid/view/View;

.field private buttonAlignLeft:Landroid/view/View;

.field private buttonFrameLarge:Landroid/view/View;

.field private buttonFrameMedium:Landroid/view/View;

.field private buttonFrameSmall:Landroid/view/View;

.field private buttonLineHeightLarge:Landroid/view/View;

.field private buttonLineHeightMedium:Landroid/view/View;

.field private buttonLineHeightSmall:Landroid/view/View;

.field private closeButton:Landroid/view/View;

.field private context:Landroid/content/Context;

.field private currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

.field private displayNames:[Ljava/lang/String;

.field private ellipsisCharacterWidth:I

.field private fontChangeListener:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontChangeListener;

.field private fontFaceButton1:Lde/telekom/epub/ui/views/TelekomRadioButton;

.field private fontFaceButton2:Lde/telekom/epub/ui/views/TelekomRadioButton;

.field private fontFaceButton3:Lde/telekom/epub/ui/views/TelekomRadioButton;

.field private fontFaceButton4:Lde/telekom/epub/ui/views/TelekomRadioButton;

.field private fontFaceButton5:Lde/telekom/epub/ui/views/TelekomRadioButton;

.field private fontFaceButton6:Lde/telekom/epub/ui/views/TelekomRadioButton;

.field private fontFaceButton7:Lde/telekom/epub/ui/views/TelekomRadioButton;

.field private fontFaceOnClickListener:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontFaceButtonOnClickListener;

.field private fontSettingsFontMoreArea:Landroid/widget/LinearLayout;

.field private fontSettingsFontMoreLabel:Lde/telekom/epub/ui/views/TelekomTextView;

.field private fontSizeSeekbar:Landroid/widget/SeekBar;

.field private fontSizeSeekbarListener:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontSizeSeekbarListener;

.field private hideJustifyOption:Z

.field private ignoreCheckedChangeAction:Z

.field protected ignoreFurtherInputs:Z

.field private isCollapsed:Z

.field private isLandscape:Z

.field private labelFontSizes:[I

.field private moreFontFaceButtons:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/views/TelekomRadioButton;",
            ">;"
        }
    .end annotation
.end field

.field private navigationIndex:I

.field private navigationOnClickListener:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontNavigationOnClickListener;

.field private navigationPageCount:I

.field private nextPageButton:Landroid/view/View;

.field private final numberOfFontSizeOptions:I

.field private originFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

.field private previousPageButton:Landroid/view/View;

.field private publisherDefaultSettingsCheckbox:Lde/telekom/epub/ui/views/TelekomSwitchButton;

.field private radioButtonFontSizes:[I

.field private readerType:I

.field private startScreenLocation:Ljava/lang/String;

.field private textPageView:Lde/telekom/epub/ui/views/TelekomTextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontChangeListener;Lde/telekom/epub/ui/utils/DocumentFontSettings;I)V
    .locals 2

    const v0, 0x7f0f01a1

    .line 362
    invoke-direct {p0, p1, v0}, Lde/telekom/epub/ui/dialog/TelekomReaderDialog;-><init>(Landroid/content/Context;I)V

    .line 50
    invoke-static {}, Lde/telekom/epub/ui/types/FontSizeCategory;->getMaximumFontSizeCategory()Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontSizeCategory;->getElementsEnumIndex()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->numberOfFontSizeOptions:I

    .line 332
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->moreFontFaceButtons:Ljava/util/List;

    .line 334
    new-instance v0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontNavigationOnClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontNavigationOnClickListener;-><init>(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->navigationOnClickListener:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontNavigationOnClickListener;

    const/4 v0, 0x0

    .line 336
    iput-boolean v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->isLandscape:Z

    .line 337
    iput-boolean v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->isCollapsed:Z

    const/4 v1, 0x1

    .line 343
    iput v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->navigationIndex:I

    .line 345
    iput-boolean v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->hideJustifyOption:Z

    .line 346
    iput-boolean v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->ignoreFurtherInputs:Z

    .line 347
    iput-boolean v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->ignoreCheckedChangeAction:Z

    const/4 v0, -0x1

    .line 348
    iput v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->ellipsisCharacterWidth:I

    .line 363
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->context:Landroid/content/Context;

    .line 364
    iput-object p2, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontChangeListener:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontChangeListener;

    .line 365
    iput-object p3, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    .line 366
    invoke-virtual {p0, p0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 367
    iput p4, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->readerType:I

    .line 368
    sget-object p1, Lde/telekom/epub/business/types/DocumentType;->txt:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {p1}, Lde/telekom/epub/business/types/DocumentType;->toInt()I

    move-result p1

    if-ne p4, p1, :cond_0

    .line 369
    iput-boolean v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->hideJustifyOption:Z

    :cond_0
    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Lde/telekom/epub/ui/utils/DocumentFontSettings;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Landroid/widget/SeekBar;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontSizeSeekbar:Landroid/widget/SeekBar;

    return-object p0
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)V
    .locals 0

    .line 48
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->setLineHeightSelection()V

    return-void
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Landroid/view/View;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->buttonAlignCenter:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1200(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Landroid/view/View;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->buttonAlignJustify:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1300(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Landroid/view/View;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->buttonAlignLeft:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1400(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)V
    .locals 0

    .line 48
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->setTextAlignmentSelection()V

    return-void
.end method

.method static synthetic access$1500(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Landroid/view/View;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->buttonFrameSmall:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1600(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Landroid/view/View;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->buttonFrameMedium:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1700(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Landroid/view/View;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->buttonFrameLarge:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1800(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)V
    .locals 0

    .line 48
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->setTextFrameSizeSelection()V

    return-void
.end method

.method static synthetic access$1900(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Lde/telekom/epub/ui/views/TelekomSwitchButton;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->publisherDefaultSettingsCheckbox:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)I
    .locals 0

    .line 48
    iget p0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->numberOfFontSizeOptions:I

    return p0
.end method

.method static synthetic access$2000(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Landroid/view/View;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->closeButton:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$2102(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;Lde/telekom/epub/ui/utils/DocumentFontSettings;)Lde/telekom/epub/ui/utils/DocumentFontSettings;
    .locals 0

    .line 48
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->originFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    return-object p1
.end method

.method static synthetic access$2200(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Landroid/view/View;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->backButton:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$2300(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Landroid/widget/LinearLayout;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontSettingsFontMoreArea:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$2400(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Landroid/view/View;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->previousPageButton:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$2508(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)I
    .locals 2

    .line 48
    iget v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->navigationIndex:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->navigationIndex:I

    return v0
.end method

.method static synthetic access$2510(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)I
    .locals 2

    .line 48
    iget v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->navigationIndex:I

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->navigationIndex:I

    return v0
.end method

.method static synthetic access$2600(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)V
    .locals 0

    .line 48
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->navigateMoreFontFaceButtons()V

    return-void
.end method

.method static synthetic access$2700(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Landroid/view/View;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->nextPageButton:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontChangeListener;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontChangeListener:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontChangeListener;

    return-object p0
.end method

.method static synthetic access$3100(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Landroid/content/Context;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$3200(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontSizeSeekbarListener;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontSizeSeekbarListener:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontSizeSeekbarListener;

    return-object p0
.end method

.method static synthetic access$3700(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Z
    .locals 0

    .line 48
    iget-boolean p0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->ignoreCheckedChangeAction:Z

    return p0
.end method

.method static synthetic access$3702(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;Z)Z
    .locals 0

    .line 48
    iput-boolean p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->ignoreCheckedChangeAction:Z

    return p1
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)V
    .locals 0

    .line 48
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->clearFontFaceButtons()V

    return-void
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)V
    .locals 0

    .line 48
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->resetCheckBoxWithoutTriggeredAction()V

    return-void
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Ljava/lang/String;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->startScreenLocation:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$602(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 48
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->startScreenLocation:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Landroid/view/View;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->buttonLineHeightSmall:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Landroid/view/View;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->buttonLineHeightMedium:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Landroid/view/View;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->buttonLineHeightLarge:Landroid/view/View;

    return-object p0
.end method

.method private assignFontToButton(Lde/telekom/epub/ui/views/TelekomRadioButton;Ljava/lang/String;)V
    .locals 2

    .line 518
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontFaceOnClickListener:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontFaceButtonOnClickListener;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 519
    invoke-static {}, Lde/telekom/epub/ui/types/FontType;->getUserfontsMap()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lde/telekom/epub/ui/types/FontType;

    .line 520
    iget v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->readerType:I

    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->txt:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v1}, Lde/telekom/epub/business/types/DocumentType;->toInt()I

    move-result v1

    if-ne v0, v1, :cond_0

    invoke-virtual {p2}, Lde/telekom/epub/ui/types/FontType;->toShortString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/ui/types/FontType;->PUBLISHERS_DEFAULT:Lde/telekom/epub/ui/types/FontType;

    invoke-virtual {v1}, Lde/telekom/epub/ui/types/FontType;->toShortString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 521
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->context:Landroid/content/Context;

    const v1, 0x7f0e05cd

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 523
    :cond_0
    invoke-virtual {p2}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->stripeText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setText(Ljava/lang/CharSequence;)V

    .line 525
    :goto_0
    invoke-virtual {p2}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setOrigText(Ljava/lang/String;)V

    .line 526
    invoke-virtual {p2}, Lde/telekom/epub/ui/types/FontType;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setTypeface(Landroid/graphics/Typeface;)V

    .line 527
    invoke-direct {p0, p2, p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->setFontFaceButtonSize(Lde/telekom/epub/ui/types/FontType;Lde/telekom/epub/ui/views/TelekomRadioButton;)V

    return-void
.end method

.method private clearFontFaceButtons()V
    .locals 2

    .line 628
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontFaceButton1:Lde/telekom/epub/ui/views/TelekomRadioButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setChecked(Z)V

    .line 629
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontFaceButton2:Lde/telekom/epub/ui/views/TelekomRadioButton;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setChecked(Z)V

    .line 630
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontFaceButton3:Lde/telekom/epub/ui/views/TelekomRadioButton;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setChecked(Z)V

    .line 631
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontFaceButton4:Lde/telekom/epub/ui/views/TelekomRadioButton;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setChecked(Z)V

    .line 632
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontFaceButton5:Lde/telekom/epub/ui/views/TelekomRadioButton;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setChecked(Z)V

    .line 633
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontFaceButton6:Lde/telekom/epub/ui/views/TelekomRadioButton;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setChecked(Z)V

    .line 634
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontFaceButton7:Lde/telekom/epub/ui/views/TelekomRadioButton;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setChecked(Z)V

    return-void
.end method

.method private getTextForPaint(Landroid/graphics/Paint;Ljava/lang/String;Z)Ljava/lang/String;
    .locals 2

    .line 837
    invoke-direct {p0, p2}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->stripeText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 838
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    if-eqz p3, :cond_0

    .line 841
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const v0, 0x7f060336

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    goto :goto_0

    .line 843
    :cond_0
    iget-boolean p3, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->isLandscape:Z

    if-eqz p3, :cond_1

    .line 844
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const v0, 0x7f060338

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    goto :goto_0

    .line 846
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const v0, 0x7f060337

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    :goto_0
    int-to-float v0, p3

    cmpl-float v0, p1, v0

    if-lez v0, :cond_3

    .line 850
    iget v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->ellipsisCharacterWidth:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_2

    .line 851
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f060334

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->ellipsisCharacterWidth:I

    .line 853
    :cond_2
    iget v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->ellipsisCharacterWidth:I

    sub-int/2addr p3, v0

    int-to-float p3, p3

    div-float/2addr p3, p1

    .line 854
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    int-to-float p1, p1

    mul-float p1, p1, p3

    float-to-int p1, p1

    .line 855
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v0, 0x0

    invoke-virtual {p2, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u2026"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3
    return-object p2
.end method

.method private initDialogControlButtons()V
    .locals 2

    .line 450
    new-instance v0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$DialogControlButtonListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$DialogControlButtonListener;-><init>(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$1;)V

    const v1, 0x7f0806e0

    .line 451
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->closeButton:Landroid/view/View;

    .line 452
    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initFontFaceOptions()V
    .locals 7

    .line 457
    new-instance v0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontFaceButtonOnClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontFaceButtonOnClickListener;-><init>(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontFaceOnClickListener:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontFaceButtonOnClickListener;

    .line 460
    invoke-static {}, Lde/telekom/epub/ui/types/FontType;->getDisplayNamesArray()[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->displayNames:[Ljava/lang/String;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    .line 461
    array-length v0, v0

    const/4 v4, 0x7

    if-le v0, v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->isCollapsed:Z

    const v0, 0x7f080342

    .line 464
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ViewSwitcher;

    .line 466
    invoke-virtual {v0}, Landroid/widget/ViewSwitcher;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    .line 468
    iget-boolean v5, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->isCollapsed:Z

    if-eqz v5, :cond_1

    iget-object v5, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->context:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f060328

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v5

    goto :goto_1

    :cond_1
    iget-object v5, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->context:Landroid/content/Context;

    .line 469
    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f060327

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v5

    :goto_1
    float-to-int v5, v5

    iput v5, v4, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 470
    invoke-virtual {v0, v4}, Landroid/widget/ViewSwitcher;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 474
    invoke-static {}, Lde/telekom/epub/ui/types/FontType;->getUserfontsMap()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {}, Lde/telekom/epub/ui/types/FontType;->getUserfontsMap()Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontType()Lde/telekom/epub/ui/types/FontType;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/ui/types/FontType;->toShortString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lde/telekom/epub/ui/types/FontType;

    :cond_2
    if-eqz v1, :cond_3

    .line 476
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->setFontType(Lde/telekom/epub/ui/types/FontType;)V

    .line 477
    invoke-static {v1}, Lde/telekom/epub/ui/types/FontType;->refreshFontSizeArray(Lde/telekom/epub/ui/types/FontType;)V

    goto :goto_2

    .line 479
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    sget-object v1, Lde/telekom/epub/ui/types/FontType;->PUBLISHERS_DEFAULT:Lde/telekom/epub/ui/types/FontType;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->setFontType(Lde/telekom/epub/ui/types/FontType;)V

    .line 480
    sget-object v1, Lde/telekom/epub/ui/types/FontType;->PUBLISHERS_DEFAULT:Lde/telekom/epub/ui/types/FontType;

    :goto_2
    const v0, 0x7f08031e

    .line 483
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomRadioButton;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontFaceButton1:Lde/telekom/epub/ui/views/TelekomRadioButton;

    const v0, 0x7f08031f

    .line 484
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomRadioButton;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontFaceButton2:Lde/telekom/epub/ui/views/TelekomRadioButton;

    const v0, 0x7f080320

    .line 485
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomRadioButton;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontFaceButton3:Lde/telekom/epub/ui/views/TelekomRadioButton;

    const v0, 0x7f080321

    .line 486
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomRadioButton;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontFaceButton4:Lde/telekom/epub/ui/views/TelekomRadioButton;

    const v0, 0x7f080322

    .line 487
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomRadioButton;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontFaceButton5:Lde/telekom/epub/ui/views/TelekomRadioButton;

    const v0, 0x7f080323

    .line 488
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomRadioButton;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontFaceButton6:Lde/telekom/epub/ui/views/TelekomRadioButton;

    const v0, 0x7f080324

    .line 489
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomRadioButton;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontFaceButton7:Lde/telekom/epub/ui/views/TelekomRadioButton;

    const v0, 0x7f08033c

    .line 490
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontSettingsFontMoreArea:Landroid/widget/LinearLayout;

    const v0, 0x7f08033d

    .line 491
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontSettingsFontMoreLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    .line 493
    iget-boolean v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->isCollapsed:Z

    const/16 v4, 0x8

    if-eqz v0, :cond_4

    .line 494
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontSettingsFontMoreArea:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 495
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontSettingsFontMoreArea:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 496
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontSettingsFontMoreArea:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->navigationOnClickListener:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontNavigationOnClickListener;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 498
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontSettingsFontMoreLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/types/FontType;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 499
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontSettingsFontMoreLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    invoke-virtual {v1}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v2, v1, v3}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->getTextForPaint(Landroid/graphics/Paint;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f08033e

    .line 501
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f08033f

    .line 502
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f080340

    .line 503
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f080341

    .line 504
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_3

    .line 506
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontSettingsFontMoreArea:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 507
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontFaceButton1:Lde/telekom/epub/ui/views/TelekomRadioButton;

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->displayNames:[Ljava/lang/String;

    aget-object v1, v1, v3

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->assignFontToButton(Lde/telekom/epub/ui/views/TelekomRadioButton;Ljava/lang/String;)V

    .line 508
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontFaceButton2:Lde/telekom/epub/ui/views/TelekomRadioButton;

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->displayNames:[Ljava/lang/String;

    aget-object v1, v1, v2

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->assignFontToButton(Lde/telekom/epub/ui/views/TelekomRadioButton;Ljava/lang/String;)V

    .line 509
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontFaceButton3:Lde/telekom/epub/ui/views/TelekomRadioButton;

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->displayNames:[Ljava/lang/String;

    const/4 v2, 0x2

    aget-object v1, v1, v2

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->assignFontToButton(Lde/telekom/epub/ui/views/TelekomRadioButton;Ljava/lang/String;)V

    .line 510
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontFaceButton4:Lde/telekom/epub/ui/views/TelekomRadioButton;

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->displayNames:[Ljava/lang/String;

    const/4 v2, 0x3

    aget-object v1, v1, v2

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->assignFontToButton(Lde/telekom/epub/ui/views/TelekomRadioButton;Ljava/lang/String;)V

    .line 511
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontFaceButton5:Lde/telekom/epub/ui/views/TelekomRadioButton;

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->displayNames:[Ljava/lang/String;

    const/4 v2, 0x4

    aget-object v1, v1, v2

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->assignFontToButton(Lde/telekom/epub/ui/views/TelekomRadioButton;Ljava/lang/String;)V

    .line 512
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontFaceButton6:Lde/telekom/epub/ui/views/TelekomRadioButton;

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->displayNames:[Ljava/lang/String;

    const/4 v2, 0x5

    aget-object v1, v1, v2

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->assignFontToButton(Lde/telekom/epub/ui/views/TelekomRadioButton;Ljava/lang/String;)V

    .line 513
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontFaceButton7:Lde/telekom/epub/ui/views/TelekomRadioButton;

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->displayNames:[Ljava/lang/String;

    const/4 v2, 0x6

    aget-object v1, v1, v2

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->assignFontToButton(Lde/telekom/epub/ui/views/TelekomRadioButton;Ljava/lang/String;)V

    :goto_3
    return-void
.end method

.method private initFontSizeOptions()V
    .locals 3

    .line 638
    new-instance v0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontSizeSeekbarListener;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontSizeSeekbarListener;-><init>(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)V

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontSizeSeekbarListener:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontSizeSeekbarListener;

    const v0, 0x7f080281

    .line 640
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontSizeSeekbar:Landroid/widget/SeekBar;

    .line 641
    iget v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->numberOfFontSizeOptions:I

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 642
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontSizeSeekbar:Landroid/widget/SeekBar;

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontSizeSeekbarListener:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontSizeSeekbarListener;

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const v0, 0x7f080333

    .line 644
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f08033b

    .line 645
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 647
    new-instance v2, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$2;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$2;-><init>(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 654
    new-instance v0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$3;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$3;-><init>(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initFrameSizeOptions()V
    .locals 2

    .line 709
    new-instance v0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$TextFrameOnClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$TextFrameOnClickListener;-><init>(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$1;)V

    const v1, 0x7f0806e6

    .line 711
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->buttonFrameSmall:Landroid/view/View;

    .line 712
    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0806e5

    .line 714
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->buttonFrameMedium:Landroid/view/View;

    .line 715
    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0806e4

    .line 717
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->buttonFrameLarge:Landroid/view/View;

    .line 718
    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initLineHeightOptions()V
    .locals 2

    .line 668
    new-instance v0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$LineHeightOnClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$LineHeightOnClickListener;-><init>(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$1;)V

    const v1, 0x7f0806e9

    .line 670
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->buttonLineHeightSmall:Landroid/view/View;

    .line 671
    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0806e8

    .line 673
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->buttonLineHeightMedium:Landroid/view/View;

    .line 674
    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0806e7

    .line 676
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->buttonLineHeightLarge:Landroid/view/View;

    .line 677
    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initMoreFontFaceButton(Lde/telekom/epub/ui/views/TelekomRadioButton;I)V
    .locals 3

    if-eqz p1, :cond_1

    .line 805
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->displayNames:[Ljava/lang/String;

    array-length v0, v0

    if-ge p2, v0, :cond_0

    .line 806
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontFaceOnClickListener:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontFaceButtonOnClickListener;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 807
    invoke-static {}, Lde/telekom/epub/ui/types/FontType;->getUserfontsMap()Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->displayNames:[Ljava/lang/String;

    aget-object p2, v1, p2

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lde/telekom/epub/ui/types/FontType;

    .line 808
    invoke-virtual {p2}, Lde/telekom/epub/ui/types/FontType;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 v0, 0x0

    .line 809
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setVisibility(I)V

    .line 810
    invoke-direct {p0, p2, p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->setFontFaceButtonSize(Lde/telekom/epub/ui/types/FontType;Lde/telekom/epub/ui/views/TelekomRadioButton;)V

    .line 811
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    invoke-virtual {p2}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->getTextForPaint(Landroid/graphics/Paint;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setText(Ljava/lang/CharSequence;)V

    .line 812
    invoke-virtual {p2}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setOrigText(Ljava/lang/String;)V

    .line 813
    iget-object p2, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->moreFontFaceButtons:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    const/4 p2, 0x4

    .line 815
    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method private initMoreFontFaceOptions()V
    .locals 4

    const v0, 0x7f0800e3

    .line 756
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->previousPageButton:Landroid/view/View;

    const v0, 0x7f0800e2

    .line 757
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->nextPageButton:Landroid/view/View;

    const v0, 0x7f08031d

    .line 758
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->textPageView:Lde/telekom/epub/ui/views/TelekomTextView;

    .line 760
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->displayNames:[Ljava/lang/String;

    array-length v0, v0

    iget-boolean v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->isLandscape:Z

    const/16 v2, 0xc

    const/16 v3, 0xa

    if-eqz v1, :cond_0

    const/16 v1, 0xc

    goto :goto_0

    :cond_0
    const/16 v1, 0xa

    :goto_0
    add-int/lit8 v1, v1, -0x1

    add-int/2addr v0, v1

    iget-boolean v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->isLandscape:Z

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    const/16 v2, 0xa

    :goto_1
    div-int/2addr v0, v2

    iput v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->navigationPageCount:I

    .line 762
    iget v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->navigationIndex:I

    if-le v1, v0, :cond_2

    .line 763
    iput v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->navigationIndex:I

    .line 766
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->previousPageButton:Landroid/view/View;

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->navigationOnClickListener:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontNavigationOnClickListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 767
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->nextPageButton:Landroid/view/View;

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->navigationOnClickListener:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontNavigationOnClickListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 769
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->moreFontFaceButtons:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 770
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->navigateMoreFontFaceButtons()V

    return-void
.end method

.method private initPublishersDefaultCheckbox()V
    .locals 3

    .line 729
    new-instance v0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$ResetButtonOnClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$ResetButtonOnClickListener;-><init>(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$1;)V

    const v1, 0x7f0806ea

    .line 730
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomSwitchButton;

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->publisherDefaultSettingsCheckbox:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    .line 731
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 732
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->publisherDefaultSettingsCheckbox:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    new-instance v2, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$4;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$4;-><init>(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$ResetButtonOnClickListener;)V

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const v0, 0x7f0806eb

    .line 743
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 745
    new-instance v1, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$5;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$5;-><init>(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method private initTextAlignmentOptions()V
    .locals 3

    .line 687
    new-instance v0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$TextAlignOnClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$TextAlignOnClickListener;-><init>(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$1;)V

    const v1, 0x7f0806e1

    .line 689
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->buttonAlignCenter:Landroid/view/View;

    .line 690
    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0806e2

    .line 692
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->buttonAlignJustify:Landroid/view/View;

    .line 693
    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 694
    iget-boolean v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->hideJustifyOption:Z

    if-eqz v1, :cond_0

    .line 695
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->buttonAlignJustify:Landroid/view/View;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    const v1, 0x7f0806e3

    .line 698
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->buttonAlignLeft:Landroid/view/View;

    .line 699
    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private navigateMoreFontFaceButtons()V
    .locals 5

    .line 774
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->previousPageButton:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 775
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->nextPageButton:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 776
    iget v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->navigationIndex:I

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    .line 777
    iget v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->navigationPageCount:I

    iput v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->navigationIndex:I

    goto :goto_0

    .line 778
    :cond_0
    iget v2, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->navigationPageCount:I

    if-le v0, v2, :cond_1

    .line 779
    iput v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->navigationIndex:I

    .line 781
    :cond_1
    :goto_0
    iget v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->navigationIndex:I

    iget-boolean v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->isLandscape:Z

    const/16 v2, 0xc

    const/16 v3, 0xa

    if-eqz v1, :cond_2

    const/16 v1, 0xc

    goto :goto_1

    :cond_2
    const/16 v1, 0xa

    :goto_1
    mul-int v0, v0, v1

    iget-boolean v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->isLandscape:Z

    if-eqz v1, :cond_3

    goto :goto_2

    :cond_3
    const/16 v2, 0xa

    :goto_2
    sub-int/2addr v0, v2

    .line 783
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->textPageView:Lde/telekom/epub/ui/views/TelekomTextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0e05e7

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->navigationIndex:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->navigationPageCount:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f080325

    .line 785
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomRadioButton;

    add-int/lit8 v2, v0, 0x1

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->initMoreFontFaceButton(Lde/telekom/epub/ui/views/TelekomRadioButton;I)V

    const v0, 0x7f080329

    .line 786
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomRadioButton;

    add-int/lit8 v1, v2, 0x1

    invoke-direct {p0, v0, v2}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->initMoreFontFaceButton(Lde/telekom/epub/ui/views/TelekomRadioButton;I)V

    const v0, 0x7f08032a

    .line 787
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomRadioButton;

    add-int/lit8 v2, v1, 0x1

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->initMoreFontFaceButton(Lde/telekom/epub/ui/views/TelekomRadioButton;I)V

    const v0, 0x7f08032b

    .line 788
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomRadioButton;

    add-int/lit8 v1, v2, 0x1

    invoke-direct {p0, v0, v2}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->initMoreFontFaceButton(Lde/telekom/epub/ui/views/TelekomRadioButton;I)V

    const v0, 0x7f08032c

    .line 789
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomRadioButton;

    add-int/lit8 v2, v1, 0x1

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->initMoreFontFaceButton(Lde/telekom/epub/ui/views/TelekomRadioButton;I)V

    const v0, 0x7f08032d

    .line 790
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomRadioButton;

    add-int/lit8 v1, v2, 0x1

    invoke-direct {p0, v0, v2}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->initMoreFontFaceButton(Lde/telekom/epub/ui/views/TelekomRadioButton;I)V

    const v0, 0x7f08032e

    .line 791
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomRadioButton;

    add-int/lit8 v2, v1, 0x1

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->initMoreFontFaceButton(Lde/telekom/epub/ui/views/TelekomRadioButton;I)V

    const v0, 0x7f08032f

    .line 792
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomRadioButton;

    add-int/lit8 v1, v2, 0x1

    invoke-direct {p0, v0, v2}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->initMoreFontFaceButton(Lde/telekom/epub/ui/views/TelekomRadioButton;I)V

    const v0, 0x7f080330

    .line 793
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomRadioButton;

    add-int/lit8 v2, v1, 0x1

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->initMoreFontFaceButton(Lde/telekom/epub/ui/views/TelekomRadioButton;I)V

    const v0, 0x7f080326

    .line 794
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomRadioButton;

    add-int/lit8 v1, v2, 0x1

    invoke-direct {p0, v0, v2}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->initMoreFontFaceButton(Lde/telekom/epub/ui/views/TelekomRadioButton;I)V

    .line 795
    iget-boolean v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->isLandscape:Z

    if-eqz v0, :cond_4

    const v0, 0x7f080327

    .line 796
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomRadioButton;

    add-int/lit8 v2, v1, 0x1

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->initMoreFontFaceButton(Lde/telekom/epub/ui/views/TelekomRadioButton;I)V

    const v0, 0x7f080328

    .line 797
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomRadioButton;

    invoke-direct {p0, v0, v2}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->initMoreFontFaceButton(Lde/telekom/epub/ui/views/TelekomRadioButton;I)V

    .line 800
    :cond_4
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->setMoreFontFaceSelection()V

    return-void
.end method

.method private resetCheckBoxWithoutTriggeredAction()V
    .locals 2

    .line 430
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->publisherDefaultSettingsCheckbox:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 431
    iput-boolean v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->ignoreCheckedChangeAction:Z

    .line 432
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->publisherDefaultSettingsCheckbox:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setChecked(Z)V

    :cond_0
    return-void
.end method

.method private setEllipsizedTextForCustomFonts(Lde/telekom/epub/ui/views/TelekomTextView;Ljava/lang/String;Landroid/graphics/Typeface;)V
    .locals 2

    .line 611
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/TelekomTextView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$1;

    invoke-direct {v1, p0, p1, p3, p2}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$1;-><init>(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;Lde/telekom/epub/ui/views/TelekomTextView;Landroid/graphics/Typeface;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

.method private setFontFaceButtonSize(Lde/telekom/epub/ui/types/FontType;Lde/telekom/epub/ui/views/TelekomRadioButton;)V
    .locals 3

    .line 531
    invoke-virtual {p1}, Lde/telekom/epub/ui/types/FontType;->toShortString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/ui/types/FontType;->PUBLISHERS_DEFAULT:Lde/telekom/epub/ui/types/FontType;

    invoke-virtual {v1}, Lde/telekom/epub/ui/types/FontType;->toShortString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x7

    if-eqz v0, :cond_0

    .line 532
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->radioButtonFontSizes:[I

    aget p1, p1, v1

    int-to-float p1, p1

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setTextSize(F)V

    goto/16 :goto_0

    .line 533
    :cond_0
    invoke-virtual {p1}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Bitter Pro"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 534
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->radioButtonFontSizes:[I

    const/4 v0, 0x0

    aget p1, p1, v0

    int-to-float p1, p1

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setTextSize(F)V

    goto/16 :goto_0

    .line 535
    :cond_1
    invoke-virtual {p1}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Noto Sans"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 536
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->radioButtonFontSizes:[I

    const/4 v0, 0x1

    aget p1, p1, v0

    int-to-float p1, p1

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setTextSize(F)V

    goto/16 :goto_0

    .line 537
    :cond_2
    invoke-virtual {p1}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Ubuntu"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 538
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->radioButtonFontSizes:[I

    const/4 v0, 0x2

    aget p1, p1, v0

    int-to-float p1, p1

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setTextSize(F)V

    goto :goto_0

    .line 539
    :cond_3
    invoke-virtual {p1}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "OpenDyslexicAlta"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 540
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->radioButtonFontSizes:[I

    const/4 v0, 0x3

    aget p1, p1, v0

    int-to-float p1, p1

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setTextSize(F)V

    goto :goto_0

    .line 541
    :cond_4
    invoke-virtual {p1}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Atkinson Hyperlegible"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 542
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->radioButtonFontSizes:[I

    const/4 v0, 0x4

    aget p1, p1, v0

    int-to-float p1, p1

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setTextSize(F)V

    goto :goto_0

    .line 543
    :cond_5
    invoke-virtual {p1}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Vollkorn"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 544
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->radioButtonFontSizes:[I

    const/4 v0, 0x5

    aget p1, p1, v0

    int-to-float p1, p1

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setTextSize(F)V

    goto :goto_0

    .line 545
    :cond_6
    invoke-virtual {p1}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Texturina"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 546
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->radioButtonFontSizes:[I

    const/4 v0, 0x6

    aget p1, p1, v0

    int-to-float p1, p1

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setTextSize(F)V

    goto :goto_0

    .line 548
    :cond_7
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->radioButtonFontSizes:[I

    aget p1, p1, v1

    int-to-float p1, p1

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setTextSize(F)V

    :goto_0
    return-void
.end method

.method private setFontFaceButtonSize(Lde/telekom/epub/ui/types/FontType;Lde/telekom/epub/ui/views/TelekomTextView;)V
    .locals 3

    .line 553
    invoke-virtual {p1}, Lde/telekom/epub/ui/types/FontType;->toShortString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/ui/types/FontType;->PUBLISHERS_DEFAULT:Lde/telekom/epub/ui/types/FontType;

    invoke-virtual {v1}, Lde/telekom/epub/ui/types/FontType;->toShortString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x7

    if-eqz v0, :cond_0

    .line 554
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->labelFontSizes:[I

    aget p1, p1, v1

    int-to-float p1, p1

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextSize(F)V

    goto/16 :goto_0

    .line 555
    :cond_0
    invoke-virtual {p1}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Bitter Pro"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 556
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->labelFontSizes:[I

    const/4 v0, 0x0

    aget p1, p1, v0

    int-to-float p1, p1

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextSize(F)V

    goto/16 :goto_0

    .line 557
    :cond_1
    invoke-virtual {p1}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Noto Sans"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 558
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->labelFontSizes:[I

    const/4 v0, 0x1

    aget p1, p1, v0

    int-to-float p1, p1

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextSize(F)V

    goto/16 :goto_0

    .line 559
    :cond_2
    invoke-virtual {p1}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Ubuntu"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 560
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->labelFontSizes:[I

    const/4 v0, 0x2

    aget p1, p1, v0

    int-to-float p1, p1

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextSize(F)V

    goto :goto_0

    .line 561
    :cond_3
    invoke-virtual {p1}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "OpenDyslexicAlta"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 562
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->labelFontSizes:[I

    const/4 v0, 0x3

    aget p1, p1, v0

    int-to-float p1, p1

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextSize(F)V

    goto :goto_0

    .line 563
    :cond_4
    invoke-virtual {p1}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Atkinson Hyperlegible"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 564
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->labelFontSizes:[I

    const/4 v0, 0x4

    aget p1, p1, v0

    int-to-float p1, p1

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextSize(F)V

    goto :goto_0

    .line 565
    :cond_5
    invoke-virtual {p1}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Vollkorn"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 566
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->labelFontSizes:[I

    const/4 v0, 0x5

    aget p1, p1, v0

    int-to-float p1, p1

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextSize(F)V

    goto :goto_0

    .line 567
    :cond_6
    invoke-virtual {p1}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Texturina"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 568
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->labelFontSizes:[I

    const/4 v0, 0x6

    aget p1, p1, v0

    int-to-float p1, p1

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextSize(F)V

    goto :goto_0

    .line 570
    :cond_7
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->labelFontSizes:[I

    aget p1, p1, v1

    int-to-float p1, p1

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextSize(F)V

    :goto_0
    return-void
.end method

.method private setFontFaceSelection()V
    .locals 4

    .line 575
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {v0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontType()Lde/telekom/epub/ui/types/FontType;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 577
    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    return-void

    .line 581
    :cond_0
    iget-boolean v2, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->isCollapsed:Z

    if-eqz v2, :cond_1

    .line 582
    iget-object v2, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontSettingsFontMoreLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontType;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 583
    iget-object v2, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontSettingsFontMoreLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-direct {p0, v0, v2}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->setFontFaceButtonSize(Lde/telekom/epub/ui/types/FontType;Lde/telekom/epub/ui/views/TelekomTextView;)V

    .line 584
    iget-object v2, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontSettingsFontMoreLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v2, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 585
    iget-object v2, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontSettingsFontMoreLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontType;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    invoke-direct {p0, v2, v1, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->setEllipsizedTextForCustomFonts(Lde/telekom/epub/ui/views/TelekomTextView;Ljava/lang/String;Landroid/graphics/Typeface;)V

    goto :goto_0

    .line 588
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontFaceButton1:Lde/telekom/epub/ui/views/TelekomRadioButton;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomRadioButton;->getOrigText()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setChecked(Z)V

    .line 589
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontFaceButton2:Lde/telekom/epub/ui/views/TelekomRadioButton;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomRadioButton;->getOrigText()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setChecked(Z)V

    .line 590
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontFaceButton3:Lde/telekom/epub/ui/views/TelekomRadioButton;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomRadioButton;->getOrigText()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setChecked(Z)V

    .line 591
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontFaceButton4:Lde/telekom/epub/ui/views/TelekomRadioButton;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomRadioButton;->getOrigText()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setChecked(Z)V

    .line 592
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontFaceButton5:Lde/telekom/epub/ui/views/TelekomRadioButton;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomRadioButton;->getOrigText()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setChecked(Z)V

    .line 593
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontFaceButton6:Lde/telekom/epub/ui/views/TelekomRadioButton;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomRadioButton;->getOrigText()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setChecked(Z)V

    .line 594
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontFaceButton7:Lde/telekom/epub/ui/views/TelekomRadioButton;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomRadioButton;->getOrigText()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setChecked(Z)V

    :cond_2
    :goto_0
    return-void
.end method

.method private setFontSizeCategorySelection()V
    .locals 2

    .line 664
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->fontSizeSeekbar:Landroid/widget/SeekBar;

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontSizeCategory()Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/ui/types/FontSizeCategory;->getElementsEnumIndex()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    return-void
.end method

.method private setLineHeightSelection()V
    .locals 5

    .line 681
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->buttonLineHeightSmall:Landroid/view/View;

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontLineHeightMultiplier()Lde/telekom/epub/ui/types/LineHeightMultiplier;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/ui/types/LineHeightMultiplier;->S:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ne v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setSelected(Z)V

    .line 682
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->buttonLineHeightMedium:Landroid/view/View;

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontLineHeightMultiplier()Lde/telekom/epub/ui/types/LineHeightMultiplier;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/ui/types/LineHeightMultiplier;->M:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    if-ne v1, v2, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {v0, v1}, Landroid/view/View;->setSelected(Z)V

    .line 683
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->buttonLineHeightLarge:Landroid/view/View;

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontLineHeightMultiplier()Lde/telekom/epub/ui/types/LineHeightMultiplier;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/ui/types/LineHeightMultiplier;->L:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    if-ne v1, v2, :cond_2

    goto :goto_2

    :cond_2
    const/4 v3, 0x0

    :goto_2
    invoke-virtual {v0, v3}, Landroid/view/View;->setSelected(Z)V

    return-void
.end method

.method private setMoreFontFaceSelection()V
    .locals 4

    .line 862
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {v0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontType()Lde/telekom/epub/ui/types/FontType;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 863
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->moreFontFaceButtons:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomRadioButton;

    .line 864
    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->getOrigText()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {v3}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontType()Lde/telekom/epub/ui/types/FontType;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setChecked(Z)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private setTextAlignmentSelection()V
    .locals 5

    .line 703
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->buttonAlignCenter:Landroid/view/View;

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getTextAlignType()Lde/telekom/epub/ui/types/TextAlignType;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/ui/types/TextAlignType;->CENTER:Lde/telekom/epub/ui/types/TextAlignType;

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ne v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setSelected(Z)V

    .line 704
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->buttonAlignJustify:Landroid/view/View;

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getTextAlignType()Lde/telekom/epub/ui/types/TextAlignType;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/ui/types/TextAlignType;->JUSTIFY:Lde/telekom/epub/ui/types/TextAlignType;

    if-ne v1, v2, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {v0, v1}, Landroid/view/View;->setSelected(Z)V

    .line 705
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->buttonAlignLeft:Landroid/view/View;

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getTextAlignType()Lde/telekom/epub/ui/types/TextAlignType;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/ui/types/TextAlignType;->LEFT:Lde/telekom/epub/ui/types/TextAlignType;

    if-ne v1, v2, :cond_2

    goto :goto_2

    :cond_2
    const/4 v3, 0x0

    :goto_2
    invoke-virtual {v0, v3}, Landroid/view/View;->setSelected(Z)V

    return-void
.end method

.method private setTextFrameSizeSelection()V
    .locals 5

    .line 723
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->buttonFrameSmall:Landroid/view/View;

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFrameSizeType()Lde/telekom/epub/ui/types/FrameSizeType;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/ui/types/FrameSizeType;->S:Lde/telekom/epub/ui/types/FrameSizeType;

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ne v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setSelected(Z)V

    .line 724
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->buttonFrameMedium:Landroid/view/View;

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFrameSizeType()Lde/telekom/epub/ui/types/FrameSizeType;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/ui/types/FrameSizeType;->M:Lde/telekom/epub/ui/types/FrameSizeType;

    if-ne v1, v2, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {v0, v1}, Landroid/view/View;->setSelected(Z)V

    .line 725
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->buttonFrameLarge:Landroid/view/View;

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFrameSizeType()Lde/telekom/epub/ui/types/FrameSizeType;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/ui/types/FrameSizeType;->L:Lde/telekom/epub/ui/types/FrameSizeType;

    if-ne v1, v2, :cond_2

    goto :goto_2

    :cond_2
    const/4 v3, 0x0

    :goto_2
    invoke-virtual {v0, v3}, Landroid/view/View;->setSelected(Z)V

    return-void
.end method

.method private stripeText(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, ".*( OT| O| Pro)$"

    .line 822
    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    const-string v1, " "

    .line 823
    invoke-virtual {p1, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 892
    iget-boolean v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->ignoreFurtherInputs:Z

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 895
    :cond_0
    invoke-super {p0, p1}, Lde/telekom/epub/ui/dialog/TelekomReaderDialog;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 378
    invoke-super {p0, p1}, Lde/telekom/epub/ui/dialog/TelekomReaderDialog;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 379
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->requestWindowFeature(I)Z

    .line 381
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 382
    iput-boolean p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->isLandscape:Z

    const p1, 0x7f0b0083

    .line 383
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->setContentView(I)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 385
    iput-boolean p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->isLandscape:Z

    const p1, 0x7f0b0082

    .line 386
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->setContentView(I)V

    .line 388
    :goto_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f020002

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->radioButtonFontSizes:[I

    .line 389
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f020003

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->labelFontSizes:[I

    .line 391
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->initDialogControlButtons()V

    .line 392
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->initFontSizeOptions()V

    .line 393
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->initFontFaceOptions()V

    .line 394
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->initLineHeightOptions()V

    .line 395
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->initTextAlignmentOptions()V

    .line 396
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->initFrameSizeOptions()V

    .line 397
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->initPublishersDefaultCheckbox()V

    .line 398
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->initMoreFontFaceOptions()V

    const p1, 0x7f0806df

    .line 400
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->backButton:Landroid/view/View;

    .line 401
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->navigationOnClickListener:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontNavigationOnClickListener;

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public onDetachedFromWindow()V
    .locals 3

    .line 882
    invoke-super {p0}, Lde/telekom/epub/ui/dialog/TelekomReaderDialog;->onDetachedFromWindow()V

    .line 884
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "enableSuspend"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 885
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->context:Landroid/content/Context;

    instance-of v1, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;

    if-eqz v1, :cond_0

    .line 886
    check-cast v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->updateContentDescription()V

    :cond_0
    return-void
.end method

.method public onShow(Landroid/content/DialogInterface;)V
    .locals 0

    .line 407
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->clone()Lde/telekom/epub/ui/utils/DocumentFontSettings;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->originFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    .line 408
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->setUI()V

    return-void
.end method

.method public setIgnoreFurtherInputs(Z)V
    .locals 0

    .line 437
    iput-boolean p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->ignoreFurtherInputs:Z

    return-void
.end method

.method public setSelectedSettings(Lde/telekom/epub/ui/utils/DocumentFontSettings;)V
    .locals 0

    .line 446
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    return-void
.end method

.method public setStartScreenLocation(Ljava/lang/String;)V
    .locals 0

    .line 875
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->startScreenLocation:Ljava/lang/String;

    return-void
.end method

.method public setUI()V
    .locals 2

    .line 412
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->setFontFaceSelection()V

    .line 413
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->setFontSizeCategorySelection()V

    .line 414
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->setLineHeightSelection()V

    .line 415
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->setTextAlignmentSelection()V

    .line 416
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->setTextFrameSizeSelection()V

    const/4 v0, 0x1

    .line 417
    iput-boolean v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->ignoreCheckedChangeAction:Z

    .line 418
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->publisherDefaultSettingsCheckbox:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->isDefault()Z

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setChecked(Z)V

    const/4 v0, 0x0

    .line 419
    iput-boolean v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->ignoreCheckedChangeAction:Z

    .line 420
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->setMoreFontFaceSelection()V

    return-void
.end method
