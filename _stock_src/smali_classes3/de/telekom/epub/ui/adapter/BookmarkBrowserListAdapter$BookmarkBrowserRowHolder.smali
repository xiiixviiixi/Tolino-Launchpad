.class Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;
.super Ljava/lang/Object;
.source "BookmarkBrowserListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "BookmarkBrowserRowHolder"
.end annotation


# instance fields
.field private checkBox:Landroid/widget/CheckBox;

.field private editModeIcon:Landroid/view/View;

.field private navigateIcon:Landroid/view/View;

.field private title:Landroid/widget/TextView;

.field private url:Landroid/widget/TextView;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$1;)V
    .locals 0

    .line 51
    invoke-direct {p0}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;-><init>()V

    return-void
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;)Landroid/widget/TextView;
    .locals 0

    .line 51
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;->title:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$202(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;Landroid/widget/TextView;)Landroid/widget/TextView;
    .locals 0

    .line 51
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;->title:Landroid/widget/TextView;

    return-object p1
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;)Landroid/widget/TextView;
    .locals 0

    .line 51
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;->url:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$302(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;Landroid/widget/TextView;)Landroid/widget/TextView;
    .locals 0

    .line 51
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;->url:Landroid/widget/TextView;

    return-object p1
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;)Landroid/widget/CheckBox;
    .locals 0

    .line 51
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;->checkBox:Landroid/widget/CheckBox;

    return-object p0
.end method

.method static synthetic access$402(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;Landroid/widget/CheckBox;)Landroid/widget/CheckBox;
    .locals 0

    .line 51
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;->checkBox:Landroid/widget/CheckBox;

    return-object p1
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;)Landroid/view/View;
    .locals 0

    .line 51
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;->editModeIcon:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$502(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;Landroid/view/View;)Landroid/view/View;
    .locals 0

    .line 51
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;->editModeIcon:Landroid/view/View;

    return-object p1
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;)Landroid/view/View;
    .locals 0

    .line 51
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;->navigateIcon:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$602(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;Landroid/view/View;)Landroid/view/View;
    .locals 0

    .line 51
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;->navigateIcon:Landroid/view/View;

    return-object p1
.end method
