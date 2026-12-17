.class Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;
.super Ljava/lang/Object;
.source "SearchListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/adapter/SearchListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SearchResultRowHolder"
.end annotation


# instance fields
.field private additionalText:Landroid/widget/TextView;

.field private coverImage:Lde/telekom/epub/ui/views/ListCoverImageView;

.field private finishedReadingMark:Landroid/view/View;

.field private title:Landroid/widget/TextView;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/adapter/SearchListAdapter$1;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;-><init>()V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;)Landroid/widget/TextView;
    .locals 0

    .line 31
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;->additionalText:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$102(Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;Landroid/widget/TextView;)Landroid/widget/TextView;
    .locals 0

    .line 31
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;->additionalText:Landroid/widget/TextView;

    return-object p1
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;)Landroid/widget/TextView;
    .locals 0

    .line 31
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;->title:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$202(Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;Landroid/widget/TextView;)Landroid/widget/TextView;
    .locals 0

    .line 31
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;->title:Landroid/widget/TextView;

    return-object p1
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;)Lde/telekom/epub/ui/views/ListCoverImageView;
    .locals 0

    .line 31
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;->coverImage:Lde/telekom/epub/ui/views/ListCoverImageView;

    return-object p0
.end method

.method static synthetic access$302(Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;Lde/telekom/epub/ui/views/ListCoverImageView;)Lde/telekom/epub/ui/views/ListCoverImageView;
    .locals 0

    .line 31
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;->coverImage:Lde/telekom/epub/ui/views/ListCoverImageView;

    return-object p1
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;)Landroid/view/View;
    .locals 0

    .line 31
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;->finishedReadingMark:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$402(Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;Landroid/view/View;)Landroid/view/View;
    .locals 0

    .line 31
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/SearchListAdapter$SearchResultRowHolder;->finishedReadingMark:Landroid/view/View;

    return-object p1
.end method
