.class public Lde/telekom/epub/reader/book_overview/BookOverviewActivity;
.super Landroid/app/Activity;
.source "BookOverviewActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/reader/book_overview/BookOverviewActivity$ChapterListTouchController;,
        Lde/telekom/epub/reader/book_overview/BookOverviewActivity$BookOverViewTouchController;
    }
.end annotation


# static fields
.field public static final ABOUT_TAB:I = 0x1

.field public static final CHAPTER_LIST:Ljava/lang/String; = "chapter list"

.field public static final CHAPTER_TAB:I = 0x2

.field public static final CURRENT_PAGE:Ljava/lang/String; = "current page"

.field public static final HIDE_PAGENUMS:Ljava/lang/String; = "hide_page_nums"

.field public static final JUMP_TO_PAGE:Ljava/lang/String; = "jump to page"

.field public static final REQUEST_JUMP:I = 0xa

.field public static final RESULT_CLOSE_READER:I = 0xc

.field public static final RESULT_JUMP:I = 0xb

.field public static final SELECT_TAB:Ljava/lang/String; = "select tab"


# instance fields
.field private aboutTab:Landroid/view/View;

.field private aboutTabContent:Landroid/view/View;

.field private abstractText:Landroid/widget/TextView;

.field private bookAuthorView:Landroid/widget/TextView;

.field private bookCoverImageView:Landroid/widget/ImageView;

.field private bookFamilySharingView:Landroid/widget/TextView;

.field private bookFileSizeView:Landroid/widget/TextView;

.field private bookFormatView:Landroid/widget/TextView;

.field private bookSaveLocationView:Landroid/widget/TextView;

.field private bookTitleView:Landroid/widget/TextView;

.field private chapterList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/reader/menu/ChapterItem;",
            ">;"
        }
    .end annotation
.end field

.field private chapterListView:Landroidx/recyclerview/widget/RecyclerView;

.field private closeButton:Landroid/view/View;

.field private continueReading:Landroid/widget/Button;

.field private currentPage:I

.field private currentTab:I

.field private customStatusBar:Lde/telekom/epub/reader/menu/CustomStatusBar;

.field private documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

.field private lastReadingDateView:Landroid/widget/TextView;

.field private notesTabContent:Landroid/view/View;

.field private progressBar:Landroid/widget/ProgressBar;

.field private showMore:Landroid/view/View;

.field private tableOfContentTab:Landroid/view/View;

.field private tableOfContentTabContent:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/reader/book_overview/BookOverviewActivity;)Lde/telekom/epub/reader/model/DocumentInfo;
    .locals 0

    .line 31
    iget-object p0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/reader/book_overview/BookOverviewActivity;I)V
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->selectTab(I)V

    return-void
.end method

.method private getBookFileSizeText()Ljava/lang/String;
    .locals 6

    .line 196
    invoke-virtual {p0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0e03fc

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 198
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/DocumentInfo;->getContentPath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 199
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-lez v5, :cond_0

    .line 201
    invoke-static {v1, v2}, Lde/telekom/epub/utils/Utils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string v1, ""

    .line 203
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getBookFormatText()Ljava/lang/String;
    .locals 3

    .line 207
    invoke-virtual {p0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0e03f1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 209
    iget-object v1, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/DocumentInfo;->getDocumentType()I

    move-result v1

    invoke-static {v1}, Lde/telekom/epub/business/types/DocumentType;->fromInt(I)Lde/telekom/epub/business/types/DocumentType;

    move-result-object v1

    .line 210
    sget-object v2, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    if-ne v1, v2, :cond_0

    const-string v1, "ePub"

    goto :goto_0

    .line 212
    :cond_0
    sget-object v2, Lde/telekom/epub/business/types/DocumentType;->pdf:Lde/telekom/epub/business/types/DocumentType;

    if-ne v1, v2, :cond_1

    const-string v1, "PDF"

    goto :goto_0

    .line 214
    :cond_1
    sget-object v2, Lde/telekom/epub/business/types/DocumentType;->txt:Lde/telekom/epub/business/types/DocumentType;

    if-ne v1, v2, :cond_2

    const-string v1, "TXT"

    goto :goto_0

    .line 216
    :cond_2
    sget-object v2, Lde/telekom/epub/business/types/DocumentType;->acsm:Lde/telekom/epub/business/types/DocumentType;

    if-ne v1, v2, :cond_3

    const-string v1, "ACSM"

    goto :goto_0

    :cond_3
    const-string v1, ""

    .line 219
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getBookLastOpenDateText()Ljava/lang/String;
    .locals 6

    .line 182
    invoke-virtual {p0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0e00ac

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 185
    iget-object v1, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/DocumentInfo;->getLastReadingDate()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    .line 186
    invoke-virtual {p0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0e03f2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 187
    iget-object v2, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/DocumentInfo;->getLastReadingDate()J

    move-result-wide v2

    invoke-static {v0, v2, v3}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 189
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0e03e5

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 190
    iget-object v2, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/DocumentInfo;->getPurchaseDate()J

    move-result-wide v2

    invoke-static {v0, v2, v3}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 192
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getFamilySharingString()Ljava/lang/String;
    .locals 2

    .line 228
    invoke-virtual {p0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0e00de

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getStorageLocationString()Ljava/lang/String;
    .locals 2

    .line 223
    invoke-virtual {p0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0e03ff

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 224
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/DocumentInfo;->getLocationString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private initTouch()V
    .locals 2

    .line 116
    new-instance v0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity$BookOverViewTouchController;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity$BookOverViewTouchController;-><init>(Lde/telekom/epub/reader/book_overview/BookOverviewActivity;Lde/telekom/epub/reader/book_overview/BookOverviewActivity$1;)V

    .line 117
    iget-object v1, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->closeButton:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 118
    iget-object v1, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->aboutTab:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 119
    iget-object v1, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->tableOfContentTab:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 120
    iget-object v1, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->continueReading:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 121
    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->showMore:Landroid/view/View;

    new-instance v1, Lde/telekom/epub/reader/book_overview/BookOverviewActivity$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity$1;-><init>(Lde/telekom/epub/reader/book_overview/BookOverviewActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initViews()V
    .locals 1

    const v0, 0x7f08012e

    .line 94
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->closeButton:Landroid/view/View;

    const v0, 0x7f080123

    .line 95
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->aboutTab:Landroid/view/View;

    const v0, 0x7f080122

    .line 96
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->aboutTabContent:Landroid/view/View;

    const v0, 0x7f080135

    .line 97
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->tableOfContentTab:Landroid/view/View;

    const v0, 0x7f080134

    .line 98
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->tableOfContentTabContent:Landroid/view/View;

    const v0, 0x7f080132

    .line 99
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->notesTabContent:Landroid/view/View;

    const v0, 0x7f08012b

    .line 100
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->bookTitleView:Landroid/widget/TextView;

    const v0, 0x7f080130

    .line 101
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->bookCoverImageView:Landroid/widget/ImageView;

    const v0, 0x7f08012f

    .line 102
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->continueReading:Landroid/widget/Button;

    const v0, 0x7f080125

    .line 103
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->bookAuthorView:Landroid/widget/TextView;

    const v0, 0x7f080133

    .line 104
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->progressBar:Landroid/widget/ProgressBar;

    const v0, 0x7f08012c

    .line 105
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->chapterListView:Landroidx/recyclerview/widget/RecyclerView;

    const v0, 0x7f080128

    .line 106
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->lastReadingDateView:Landroid/widget/TextView;

    const v0, 0x7f08012a

    .line 107
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->bookFileSizeView:Landroid/widget/TextView;

    const v0, 0x7f080127

    .line 108
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->bookFormatView:Landroid/widget/TextView;

    const v0, 0x7f080129

    .line 109
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->bookSaveLocationView:Landroid/widget/TextView;

    const v0, 0x7f080126

    .line 110
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->bookFamilySharingView:Landroid/widget/TextView;

    const v0, 0x7f080479

    .line 111
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->abstractText:Landroid/widget/TextView;

    const v0, 0x7f080124

    .line 112
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->showMore:Landroid/view/View;

    return-void
.end method

.method private selectTab(I)V
    .locals 1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 243
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->showChapterTab()V

    goto :goto_0

    .line 240
    :cond_1
    invoke-direct {p0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->showAboutTab()V

    :goto_0
    return-void
.end method

.method private showAboutTab()V
    .locals 2

    .line 252
    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->aboutTab:Landroid/view/View;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setSelected(Z)V

    .line 253
    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->aboutTabContent:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 254
    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->tableOfContentTab:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setSelected(Z)V

    .line 255
    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->tableOfContentTabContent:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 256
    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->notesTabContent:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private showChapterTab()V
    .locals 4

    .line 260
    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->aboutTab:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setSelected(Z)V

    .line 261
    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->aboutTabContent:Landroid/view/View;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 262
    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->tableOfContentTab:Landroid/view/View;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/view/View;->setSelected(Z)V

    .line 263
    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->tableOfContentTabContent:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 264
    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->notesTabContent:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private updateUI()V
    .locals 5

    .line 141
    iget v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->currentTab:I

    invoke-direct {p0, v0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->selectTab(I)V

    .line 143
    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/DocumentInfo;->getPageCount()I

    move-result v0

    if-lez v0, :cond_0

    .line 145
    iget-object v1, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->progressBar:Landroid/widget/ProgressBar;

    iget v2, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->currentPage:I

    add-int/lit8 v2, v2, 0x1

    mul-int/lit8 v2, v2, 0x64

    div-int/2addr v2, v0

    invoke-virtual {v1, v2}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 147
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->bookTitleView:Landroid/widget/TextView;

    iget-object v1, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/DocumentInfo;->getBookTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 148
    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->bookAuthorView:Landroid/widget/TextView;

    iget-object v1, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/DocumentInfo;->getAuthorName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 149
    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {p0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/utils/Utils;->createBookOverviewCover(Lde/telekom/epub/reader/model/DocumentInfo;Landroid/content/res/Resources;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 150
    iget-object v1, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->bookCoverImageView:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 151
    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->lastReadingDateView:Landroid/widget/TextView;

    invoke-direct {p0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->getBookLastOpenDateText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 152
    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->bookFileSizeView:Landroid/widget/TextView;

    invoke-direct {p0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->getBookFileSizeText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 153
    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->bookFormatView:Landroid/widget/TextView;

    invoke-direct {p0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->getBookFormatText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 154
    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->bookSaveLocationView:Landroid/widget/TextView;

    invoke-direct {p0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->getStorageLocationString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 155
    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->bookFamilySharingView:Landroid/widget/TextView;

    invoke-direct {p0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->getFamilySharingString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 156
    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->abstractText:Landroid/widget/TextView;

    iget-object v1, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/DocumentInfo;->getAbstact()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/utils/Utils;->renderHtmlText(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 157
    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/DocumentInfo;->getAbstact()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 158
    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->showMore:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 161
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->chapterList:Ljava/util/ArrayList;

    if-eqz v0, :cond_2

    .line 162
    new-instance v1, Lde/telekom/epub/reader/book_overview/ChapterListAdapter;

    iget v2, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->currentPage:I

    new-instance v3, Lde/telekom/epub/reader/book_overview/BookOverviewActivity$ChapterListTouchController;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity$ChapterListTouchController;-><init>(Lde/telekom/epub/reader/book_overview/BookOverviewActivity;Lde/telekom/epub/reader/book_overview/BookOverviewActivity$1;)V

    invoke-direct {v1, p0, v0, v2, v3}, Lde/telekom/epub/reader/book_overview/ChapterListAdapter;-><init>(Landroid/content/Context;Ljava/util/ArrayList;ILde/telekom/epub/reader/book_overview/ChapterListAdapter$IChapterItemClickListener;)V

    .line 163
    invoke-virtual {p0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const/4 v2, 0x0

    const-string v3, "hide_page_nums"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {v1, v0}, Lde/telekom/epub/reader/book_overview/ChapterListAdapter;->setPageNumberHidden(Z)V

    .line 164
    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->chapterListView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 165
    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->chapterListView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {v1, p0}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    :cond_2
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 73
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b003d

    .line 74
    invoke-virtual {p0, p1}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->setContentView(I)V

    .line 75
    new-instance p1, Lde/telekom/epub/reader/menu/CustomStatusBar;

    invoke-direct {p1, p0}, Lde/telekom/epub/reader/menu/CustomStatusBar;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->customStatusBar:Lde/telekom/epub/reader/menu/CustomStatusBar;

    .line 76
    invoke-virtual {p0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/menu/CustomStatusBar;->init(Landroid/view/View;)V

    .line 77
    invoke-direct {p0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->initViews()V

    .line 78
    invoke-direct {p0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->initTouch()V

    return-void
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p2, 0x4

    if-ne p1, p2, :cond_0

    const/16 p1, 0xc

    .line 132
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->setResult(ILandroid/content/Intent;)V

    .line 133
    invoke-virtual {p0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->finish()V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method protected onResume()V
    .locals 4

    .line 83
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    const/4 v0, 0x0

    .line 84
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->showAospStatusBar(Z)V

    .line 85
    invoke-virtual {p0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "select tab"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->currentTab:I

    .line 86
    invoke-virtual {p0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "current page"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->currentPage:I

    .line 87
    invoke-virtual {p0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "documentInfo"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/reader/model/DocumentInfo;

    iput-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    .line 88
    invoke-virtual {p0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "chapter list"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getParcelableArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->chapterList:Ljava/util/ArrayList;

    .line 89
    invoke-direct {p0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->updateUI()V

    .line 90
    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->customStatusBar:Lde/telekom/epub/reader/menu/CustomStatusBar;

    invoke-virtual {v0}, Lde/telekom/epub/reader/menu/CustomStatusBar;->update()V

    return-void
.end method

.method public showAospStatusBar(Z)V
    .locals 2

    const/16 v0, 0x800

    const/16 v1, 0x400

    if-eqz p1, :cond_0

    .line 173
    invoke-virtual {p0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 174
    invoke-virtual {p0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/Window;->clearFlags(I)V

    goto :goto_0

    .line 176
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/Window;->addFlags(I)V

    .line 177
    invoke-virtual {p0}, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->clearFlags(I)V

    :goto_0
    return-void
.end method
