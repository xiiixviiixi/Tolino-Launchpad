.class public final Lde/telekom/epub/ui/news/FeedSettingsDialog;
.super Ljava/lang/Object;
.source "FeedSettingsDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/news/FeedSettingsDialog$Listener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "TOLINO_NEWS"


# instance fields
.field private final categoryField:Landroid/widget/EditText;

.field private final clearButton:Landroid/widget/TextView;

.field private final context:Landroid/content/Context;

.field private final dialog:Landroid/app/Dialog;

.field private editingIndex:I

.field private final listBox:Landroid/widget/LinearLayout;

.field private final listener:Lde/telekom/epub/ui/news/FeedSettingsDialog$Listener;

.field private final saveButton:Landroid/widget/TextView;

.field private final urlField:Landroid/widget/EditText;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lde/telekom/epub/ui/news/FeedSettingsDialog$Listener;)V
    .registers 7

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    const/4 v0, -0x1

    iput v0, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->editingIndex:I

    .line 45
    iput-object p1, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->context:Landroid/content/Context;

    .line 46
    iput-object p2, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->listener:Lde/telekom/epub/ui/news/FeedSettingsDialog$Listener;

    .line 47
    new-instance p2, Landroid/app/Dialog;

    const v0, 0x103000e

    invoke-direct {p2, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object p2, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->dialog:Landroid/app/Dialog;

    .line 48
    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 50
    const-string v0, "dialog_manage_feeds"

    const-string v1, "layout"

    invoke-static {p1, v0, v1}, Lde/telekom/epub/ui/news/NewsUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 51
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 52
    invoke-virtual {p2, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 54
    const-string p2, "news_settings_list"

    invoke-static {p1, p2}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    iput-object p2, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->listBox:Landroid/widget/LinearLayout;

    .line 55
    const-string p2, "news_settings_url"

    invoke-static {p1, p2}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/EditText;

    iput-object p2, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->urlField:Landroid/widget/EditText;

    .line 56
    const-string v1, "news_settings_category"

    invoke-static {p1, v1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    iput-object v1, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->categoryField:Landroid/widget/EditText;

    .line 57
    const-string v1, "news_settings_save"

    invoke-static {p1, v1}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->saveButton:Landroid/widget/TextView;

    .line 58
    const-string v2, "news_settings_clear"

    invoke-static {p1, v2}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->clearButton:Landroid/widget/TextView;

    .line 60
    if-eqz p2, :cond_79

    const/16 v3, 0x11

    invoke-virtual {p2, v3}, Landroid/widget/EditText;->setInputType(I)V

    .line 63
    :cond_79
    const-string p2, "news_settings_close"

    invoke-static {p1, p2}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    .line 64
    if-eqz p2, :cond_8d

    .line 65
    new-instance v3, Lde/telekom/epub/ui/news/FeedSettingsDialog$1;

    invoke-direct {v3, p0}, Lde/telekom/epub/ui/news/FeedSettingsDialog$1;-><init>(Lde/telekom/epub/ui/news/FeedSettingsDialog;)V

    invoke-virtual {p2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 73
    :cond_8d
    if-eqz v1, :cond_97

    .line 74
    new-instance p2, Lde/telekom/epub/ui/news/FeedSettingsDialog$2;

    invoke-direct {p2, p0}, Lde/telekom/epub/ui/news/FeedSettingsDialog$2;-><init>(Lde/telekom/epub/ui/news/FeedSettingsDialog;)V

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 81
    :cond_97
    if-eqz v2, :cond_a1

    .line 82
    new-instance p2, Lde/telekom/epub/ui/news/FeedSettingsDialog$3;

    invoke-direct {p2, p0}, Lde/telekom/epub/ui/news/FeedSettingsDialog$3;-><init>(Lde/telekom/epub/ui/news/FeedSettingsDialog;)V

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 89
    :cond_a1
    const-string p2, "news_settings_reset"

    invoke-static {p1, p2}, Lde/telekom/epub/ui/news/NewsUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    .line 90
    if-eqz p2, :cond_b5

    .line 91
    new-instance v0, Lde/telekom/epub/ui/news/FeedSettingsDialog$4;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/ui/news/FeedSettingsDialog$4;-><init>(Lde/telekom/epub/ui/news/FeedSettingsDialog;Landroid/content/Context;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 103
    :cond_b5
    invoke-direct {p0}, Lde/telekom/epub/ui/news/FeedSettingsDialog;->refreshList()V

    .line 104
    invoke-direct {p0}, Lde/telekom/epub/ui/news/FeedSettingsDialog;->clearForm()V

    .line 105
    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/news/FeedSettingsDialog;)Landroid/app/Dialog;
    .registers 1

    .line 26
    iget-object p0, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->dialog:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/news/FeedSettingsDialog;)V
    .registers 1

    .line 26
    invoke-direct {p0}, Lde/telekom/epub/ui/news/FeedSettingsDialog;->saveFeed()V

    return-void
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/news/FeedSettingsDialog;)V
    .registers 1

    .line 26
    invoke-direct {p0}, Lde/telekom/epub/ui/news/FeedSettingsDialog;->clearForm()V

    return-void
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/news/FeedSettingsDialog;)V
    .registers 1

    .line 26
    invoke-direct {p0}, Lde/telekom/epub/ui/news/FeedSettingsDialog;->refreshList()V

    return-void
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/news/FeedSettingsDialog;)V
    .registers 1

    .line 26
    invoke-direct {p0}, Lde/telekom/epub/ui/news/FeedSettingsDialog;->notifyChanged()V

    return-void
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/news/FeedSettingsDialog;Ljava/lang/String;)V
    .registers 2

    .line 26
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/news/FeedSettingsDialog;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/news/FeedSettingsDialog;I)V
    .registers 2

    .line 26
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/news/FeedSettingsDialog;->loadForEdit(I)V

    return-void
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/news/FeedSettingsDialog;I)V
    .registers 2

    .line 26
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/news/FeedSettingsDialog;->deleteAt(I)V

    return-void
.end method

.method private clearForm()V
    .registers 3

    .line 211
    const/4 v0, -0x1

    iput v0, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->editingIndex:I

    .line 212
    iget-object v0, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->urlField:Landroid/widget/EditText;

    const-string v1, ""

    if-eqz v0, :cond_c

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 213
    :cond_c
    iget-object v0, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->categoryField:Landroid/widget/EditText;

    if-eqz v0, :cond_13

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 214
    :cond_13
    iget-object v0, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->saveButton:Landroid/widget/TextView;

    if-eqz v0, :cond_1c

    const-string v1, "ADD FEED"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 215
    :cond_1c
    iget-object v0, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->clearButton:Landroid/widget/TextView;

    if-eqz v0, :cond_25

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 216
    :cond_25
    return-void
.end method

.method private deleteAt(I)V
    .registers 3

    .line 261
    iget-object v0, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->context:Landroid/content/Context;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/news/FeedRepository;->deleteCustom(Landroid/content/Context;I)V

    .line 262
    iget v0, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->editingIndex:I

    if-ne v0, p1, :cond_d

    .line 263
    invoke-direct {p0}, Lde/telekom/epub/ui/news/FeedSettingsDialog;->clearForm()V

    goto :goto_13

    .line 264
    :cond_d
    if-le v0, p1, :cond_13

    .line 265
    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->editingIndex:I

    .line 267
    :cond_13
    :goto_13
    invoke-direct {p0}, Lde/telekom/epub/ui/news/FeedSettingsDialog;->refreshList()V

    .line 268
    invoke-direct {p0}, Lde/telekom/epub/ui/news/FeedSettingsDialog;->notifyChanged()V

    .line 269
    const-string p1, "Feed deleted"

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/news/FeedSettingsDialog;->toast(Ljava/lang/String;)V

    .line 270
    return-void
.end method

.method private loadForEdit(I)V
    .registers 4

    .line 200
    iget-object v0, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->context:Landroid/content/Context;

    invoke-static {v0}, Lde/telekom/epub/ui/news/FeedRepository;->customFeeds(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v0

    .line 201
    if-ltz p1, :cond_3b

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt p1, v1, :cond_f

    goto :goto_3b

    .line 202
    :cond_f
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/news/Feed;

    .line 203
    iput p1, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->editingIndex:I

    .line 204
    iget-object p1, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->urlField:Landroid/widget/EditText;

    if-eqz p1, :cond_20

    iget-object v1, v0, Lde/telekom/epub/ui/news/Feed;->url:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 205
    :cond_20
    iget-object p1, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->categoryField:Landroid/widget/EditText;

    if-eqz p1, :cond_29

    iget-object v0, v0, Lde/telekom/epub/ui/news/Feed;->category:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 206
    :cond_29
    iget-object p1, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->saveButton:Landroid/widget/TextView;

    if-eqz p1, :cond_32

    const-string v0, "UPDATE FEED"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 207
    :cond_32
    iget-object p1, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->clearButton:Landroid/widget/TextView;

    if-eqz p1, :cond_3a

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 208
    :cond_3a
    return-void

    .line 201
    :cond_3b
    :goto_3b
    return-void
.end method

.method private makeButton(Ljava/lang/String;)Landroid/widget/TextView;
    .registers 7

    .line 178
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 179
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 180
    const/4 p1, 0x2

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 181
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 182
    const/high16 p1, -0x1000000

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 183
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 184
    iget-object p1, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->context:Landroid/content/Context;

    const/high16 v1, 0x42400000    # 48.0f

    invoke-static {p1, v1}, Lde/telekom/epub/ui/news/NewsUi;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 185
    iget-object p1, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->context:Landroid/content/Context;

    invoke-static {p1, v1}, Lde/telekom/epub/ui/news/NewsUi;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 186
    iget-object p1, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->context:Landroid/content/Context;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p1, v1}, Lde/telekom/epub/ui/news/NewsUi;->dp(Landroid/content/Context;F)I

    move-result p1

    iget-object v2, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->context:Landroid/content/Context;

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v2, v3}, Lde/telekom/epub/ui/news/NewsUi;->dp(Landroid/content/Context;F)I

    move-result v2

    iget-object v4, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->context:Landroid/content/Context;

    .line 187
    invoke-static {v4, v1}, Lde/telekom/epub/ui/news/NewsUi;->dp(Landroid/content/Context;F)I

    move-result v1

    iget-object v4, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->context:Landroid/content/Context;

    invoke-static {v4, v3}, Lde/telekom/epub/ui/news/NewsUi;->dp(Landroid/content/Context;F)I

    move-result v3

    .line 186
    invoke-virtual {v0, p1, v2, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 188
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 189
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 190
    iget-object p1, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->context:Landroid/content/Context;

    const-string v1, "news_button_bg"

    const-string v2, "drawable"

    invoke-static {p1, v1, v2}, Lde/telekom/epub/ui/news/NewsUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 191
    if-eqz p1, :cond_68

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 192
    :cond_68
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {p1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 194
    iget-object v1, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->context:Landroid/content/Context;

    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {v1, v2}, Lde/telekom/epub/ui/news/NewsUi;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 195
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 196
    return-object v0
.end method

.method private notifyChanged()V
    .registers 2

    .line 273
    iget-object v0, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->listener:Lde/telekom/epub/ui/news/FeedSettingsDialog$Listener;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lde/telekom/epub/ui/news/FeedSettingsDialog$Listener;->onFeedsChanged()V

    .line 274
    :cond_7
    return-void
.end method

.method private refreshList()V
    .registers 13

    .line 118
    iget-object v0, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->listBox:Landroid/widget/LinearLayout;

    if-nez v0, :cond_5

    return-void

    .line 119
    :cond_5
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 120
    iget-object v0, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->context:Landroid/content/Context;

    invoke-static {v0}, Lde/telekom/epub/ui/news/FeedRepository;->customFeeds(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v0

    .line 121
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    const/high16 v2, -0x1000000

    const/high16 v3, 0x41500000    # 13.0f

    const/4 v4, 0x2

    const/4 v5, 0x0

    if-eqz v1, :cond_43

    .line 122
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 123
    const-string v1, "No custom feeds. Default Kagi feeds are active."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 124
    invoke-virtual {v0, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 125
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 126
    iget-object v1, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->context:Landroid/content/Context;

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v1, v2}, Lde/telekom/epub/ui/news/NewsUi;->dp(Landroid/content/Context;F)I

    move-result v1

    iget-object v3, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->context:Landroid/content/Context;

    invoke-static {v3, v2}, Lde/telekom/epub/ui/news/NewsUi;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v5, v1, v5, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 127
    iget-object v1, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->listBox:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 128
    return-void

    .line 130
    :cond_43
    const/4 v1, 0x0

    :goto_44
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v1, v6, :cond_fd

    .line 131
    nop

    .line 132
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lde/telekom/epub/ui/news/Feed;

    .line 133
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v8, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->context:Landroid/content/Context;

    invoke-direct {v7, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 134
    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 135
    const/16 v8, 0x10

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 136
    iget-object v8, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->context:Landroid/content/Context;

    const/high16 v9, 0x40400000    # 3.0f

    invoke-static {v8, v9}, Lde/telekom/epub/ui/news/NewsUi;->dp(Landroid/content/Context;F)I

    move-result v8

    iget-object v10, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->context:Landroid/content/Context;

    invoke-static {v10, v9}, Lde/telekom/epub/ui/news/NewsUi;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v7, v5, v8, v5, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 138
    new-instance v8, Landroid/widget/TextView;

    iget-object v9, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->context:Landroid/content/Context;

    invoke-direct {v8, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 139
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v6, Lde/telekom/epub/ui/news/Feed;->category:Ljava/lang/String;

    sget-object v11, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v10, v11}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " \u00b7 "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v6, v6, Lde/telekom/epub/ui/news/Feed;->url:Ljava/lang/String;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v8, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 140
    invoke-virtual {v8, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 141
    invoke-virtual {v8, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 142
    const/4 v6, 0x1

    invoke-virtual {v8, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 143
    sget-object v9, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 144
    iget-object v9, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->context:Landroid/content/Context;

    const/high16 v10, 0x41400000    # 12.0f

    invoke-static {v9, v10}, Lde/telekom/epub/ui/news/NewsUi;->dp(Landroid/content/Context;F)I

    move-result v9

    iget-object v11, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->context:Landroid/content/Context;

    invoke-static {v11, v10}, Lde/telekom/epub/ui/news/NewsUi;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v8, v5, v9, v5, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 145
    invoke-virtual {v8, v6}, Landroid/widget/TextView;->setClickable(Z)V

    .line 146
    new-instance v6, Lde/telekom/epub/ui/news/FeedSettingsDialog$5;

    invoke-direct {v6, p0, v1}, Lde/telekom/epub/ui/news/FeedSettingsDialog$5;-><init>(Lde/telekom/epub/ui/news/FeedSettingsDialog;I)V

    invoke-virtual {v8, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 152
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v6, v5, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v8, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    const-string v6, "EDIT"

    invoke-direct {p0, v6}, Lde/telekom/epub/ui/news/FeedSettingsDialog;->makeButton(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    .line 156
    new-instance v8, Lde/telekom/epub/ui/news/FeedSettingsDialog$6;

    invoke-direct {v8, p0, v1}, Lde/telekom/epub/ui/news/FeedSettingsDialog$6;-><init>(Lde/telekom/epub/ui/news/FeedSettingsDialog;I)V

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 162
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 164
    const-string v6, "DELETE"

    invoke-direct {p0, v6}, Lde/telekom/epub/ui/news/FeedSettingsDialog;->makeButton(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    .line 165
    new-instance v8, Lde/telekom/epub/ui/news/FeedSettingsDialog$7;

    invoke-direct {v8, p0, v1}, Lde/telekom/epub/ui/news/FeedSettingsDialog$7;-><init>(Lde/telekom/epub/ui/news/FeedSettingsDialog;I)V

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 171
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 173
    iget-object v6, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->listBox:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 130
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_44

    .line 175
    :cond_fd
    return-void
.end method

.method private saveFeed()V
    .registers 8

    .line 219
    iget-object v0, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->urlField:Landroid/widget/EditText;

    const-string v1, ""

    if-nez v0, :cond_8

    move-object v0, v1

    goto :goto_14

    :cond_8
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 220
    :goto_14
    iget-object v2, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->categoryField:Landroid/widget/EditText;

    if-nez v2, :cond_19

    goto :goto_25

    :cond_19
    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 221
    :goto_25
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_31

    .line 222
    const-string v0, "Enter a feed URL"

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/news/FeedSettingsDialog;->toast(Ljava/lang/String;)V

    .line 223
    return-void

    .line 225
    :cond_31
    const-string v2, "http://"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_52

    const-string v2, "https://"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_52

    .line 226
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 228
    :cond_52
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const-string v3, "Enter a category"

    if-nez v2, :cond_5e

    .line 229
    invoke-direct {p0, v3}, Lde/telekom/epub/ui/news/FeedSettingsDialog;->toast(Ljava/lang/String;)V

    .line 230
    return-void

    .line 232
    :cond_5e
    iget-object v2, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->context:Landroid/content/Context;

    invoke-static {v2, v1}, Lde/telekom/epub/ui/news/FeedRepository;->canonicalCategory(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 233
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_6e

    .line 234
    invoke-direct {p0, v3}, Lde/telekom/epub/ui/news/FeedSettingsDialog;->toast(Ljava/lang/String;)V

    .line 235
    return-void

    .line 237
    :cond_6e
    iget-object v2, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->context:Landroid/content/Context;

    invoke-static {v2}, Lde/telekom/epub/ui/news/FeedRepository;->customFeeds(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v2

    .line 238
    const/4 v3, 0x0

    :goto_75
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_97

    .line 239
    iget v4, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->editingIndex:I

    if-ne v3, v4, :cond_80

    goto :goto_94

    .line 240
    :cond_80
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/ui/news/Feed;

    iget-object v4, v4, Lde/telekom/epub/ui/news/Feed;->url:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_94

    .line 241
    const-string v0, "Feed already exists"

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/news/FeedSettingsDialog;->toast(Ljava/lang/String;)V

    .line 242
    return-void

    .line 238
    :cond_94
    :goto_94
    add-int/lit8 v3, v3, 0x1

    goto :goto_75

    .line 245
    :cond_97
    new-instance v3, Lde/telekom/epub/ui/news/Feed;

    invoke-direct {v3, v1, v1, v0}, Lde/telekom/epub/ui/news/Feed;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 246
    iget v4, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->editingIndex:I

    const-string v5, " "

    const-string v6, "TOLINO_NEWS"

    if-ltz v4, :cond_d5

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v4, v2, :cond_d5

    .line 247
    iget-object v2, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->context:Landroid/content/Context;

    iget v4, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->editingIndex:I

    invoke-static {v2, v4, v3}, Lde/telekom/epub/ui/news/FeedRepository;->updateCustom(Landroid/content/Context;ILde/telekom/epub/ui/news/Feed;)V

    .line 248
    const-string v2, "Feed updated"

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/news/FeedSettingsDialog;->toast(Ljava/lang/String;)V

    .line 249
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "feed updated "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_fd

    .line 251
    :cond_d5
    iget-object v2, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->context:Landroid/content/Context;

    invoke-static {v2, v3}, Lde/telekom/epub/ui/news/FeedRepository;->addCustom(Landroid/content/Context;Lde/telekom/epub/ui/news/Feed;)V

    .line 252
    const-string v2, "Feed added"

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/news/FeedSettingsDialog;->toast(Ljava/lang/String;)V

    .line 253
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "feed added "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 255
    :goto_fd
    invoke-direct {p0}, Lde/telekom/epub/ui/news/FeedSettingsDialog;->clearForm()V

    .line 256
    invoke-direct {p0}, Lde/telekom/epub/ui/news/FeedSettingsDialog;->refreshList()V

    .line 257
    invoke-direct {p0}, Lde/telekom/epub/ui/news/FeedSettingsDialog;->notifyChanged()V

    .line 258
    return-void
.end method

.method private toast(Ljava/lang/String;)V
    .registers 4

    .line 277
    iget-object v0, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->context:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 278
    return-void
.end method


# virtual methods
.method public show()V
    .registers 4

    .line 108
    iget-object v0, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 109
    iget-object v0, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 110
    if-eqz v0, :cond_19

    .line 111
    const/4 v1, -0x1

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setLayout(II)V

    .line 113
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v2, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 115
    :cond_19
    return-void
.end method
