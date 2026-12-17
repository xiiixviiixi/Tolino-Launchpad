.class Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "ContentListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/adapter/ContentListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ViewHolder"
.end annotation


# instance fields
.field checkbox:Lde/telekom/epub/ui/views/TelekomCheckBox;

.field coverImage:Lde/telekom/epub/ui/views/ListCoverImageView;

.field finishedReadingMark:Landroid/view/View;

.field firstText:Lde/telekom/epub/ui/views/TelekomTextView;

.field indicatorExtractText:Lde/telekom/epub/ui/views/TelekomTextView;

.field indicatorLoanText:Lde/telekom/epub/ui/views/TelekomTextView;

.field indicatorNewText:Lde/telekom/epub/ui/views/TelekomTextView;

.field itemCounter:Lde/telekom/epub/ui/views/TelekomTextView;

.field locationText:Lde/telekom/epub/ui/views/TelekomTextView;

.field pageInfoText:Lde/telekom/epub/ui/views/TelekomTextView;

.field productDetailButton:Landroid/view/View;

.field readingProgressBar:Landroid/widget/ProgressBar;

.field secondText:Lde/telekom/epub/ui/views/TelekomTextView;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/adapter/ContentListAdapter$1;)V
    .locals 0

    .line 95
    invoke-direct {p0}, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;-><init>()V

    return-void
.end method
