.class public Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;
.super Landroid/app/Dialog;
.source "BookmarkBrowserDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$BookmarkBrowserStorageListener;,
        Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$UrlInputFieldTextWatcher;,
        Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;
    }
.end annotation


# instance fields
.field private bookmark:Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

.field private bookmarkBrowserStorageListener:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$BookmarkBrowserStorageListener;

.field private cancelButton:Landroid/widget/Button;

.field private clearTitleView:Landroid/view/View;

.field private clearUrlView:Landroid/view/View;

.field private closeButton:Landroid/view/View;

.field private context:Landroid/content/Context;

.field private dialogClickListener:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;

.field private doubleEntryDetected:Z

.field private doubleEntryWarning:Landroid/widget/LinearLayout;

.field private saveButton:Landroid/widget/Button;

.field private titleEditText:Landroid/widget/EditText;

.field private urlEditText:Landroid/widget/EditText;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const v0, 0x7f0f01a0

    .line 139
    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const/4 v0, 0x0

    .line 155
    iput-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->bookmark:Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    .line 156
    iput-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->bookmarkBrowserStorageListener:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$BookmarkBrowserStorageListener;

    const/4 v0, 0x0

    .line 158
    iput-boolean v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->doubleEntryDetected:Z

    .line 140
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->context:Landroid/content/Context;

    .line 141
    new-instance p1, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    invoke-direct {p1}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->bookmark:Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanBookmarkBrowser;Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$BookmarkBrowserStorageListener;)V
    .locals 1

    const v0, 0x7f0f01a0

    .line 163
    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const/4 v0, 0x0

    .line 155
    iput-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->bookmark:Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    .line 156
    iput-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->bookmarkBrowserStorageListener:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$BookmarkBrowserStorageListener;

    const/4 v0, 0x0

    .line 158
    iput-boolean v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->doubleEntryDetected:Z

    .line 164
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->context:Landroid/content/Context;

    .line 165
    iput-object p2, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->bookmark:Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    if-nez p2, :cond_0

    .line 167
    new-instance p1, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    invoke-direct {p1}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->bookmark:Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    .line 169
    :cond_0
    iput-object p3, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->bookmarkBrowserStorageListener:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$BookmarkBrowserStorageListener;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Landroid/view/View;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->closeButton:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Landroid/widget/Button;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->cancelButton:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->handleDoubleEntry()V

    return-void
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Landroid/widget/LinearLayout;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->doubleEntryWarning:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$1300(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->dialogClickListener:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$BookmarkBrowserStorageListener;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->bookmarkBrowserStorageListener:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$BookmarkBrowserStorageListener;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Landroid/widget/Button;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->saveButton:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Landroid/view/View;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->clearTitleView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Landroid/widget/EditText;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->titleEditText:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Landroid/view/View;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->clearUrlView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Landroid/widget/EditText;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->urlEditText:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Z
    .locals 0

    .line 27
    iget-boolean p0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->doubleEntryDetected:Z

    return p0
.end method

.method static synthetic access$802(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;Z)Z
    .locals 0

    .line 27
    iput-boolean p1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->doubleEntryDetected:Z

    return p1
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Lde/telekom/epub/business/beans/BeanBookmarkBrowser;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->bookmark:Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    return-object p0
.end method

.method private handleDoubleEntry()V
    .locals 2

    .line 97
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->saveButton:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 98
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->doubleEntryWarning:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    const v0, 0x7f080259

    .line 99
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->doubleEntryWarning:Landroid/widget/LinearLayout;

    .line 101
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->doubleEntryWarning:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 102
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->urlEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    return-void
.end method

.method private initCommonViews()V
    .locals 2

    .line 291
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->initDialogTitle()V

    .line 292
    new-instance v0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;-><init>(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->dialogClickListener:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;

    const v0, 0x7f080254

    .line 293
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->closeButton:Landroid/view/View;

    .line 294
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->dialogClickListener:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f080253

    .line 295
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->cancelButton:Landroid/widget/Button;

    .line 296
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->dialogClickListener:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f080255

    .line 297
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->saveButton:Landroid/widget/Button;

    .line 298
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->dialogClickListener:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 299
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->initInputFields()V

    return-void
.end method

.method private initDialogTitle()V
    .locals 6

    const v0, 0x7f080258

    .line 195
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 197
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->bookmark:Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->getPrimaryKey()J

    move-result-wide v1

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    .line 198
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->context:Landroid/content/Context;

    const v2, 0x7f0e017d

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 200
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->context:Landroid/content/Context;

    const v2, 0x7f0e017e

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 202
    :goto_0
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private initInputFields()V
    .locals 6

    const v0, 0x7f080256

    .line 207
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0800af

    .line 208
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/EditText;

    iput-object v2, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->titleEditText:Landroid/widget/EditText;

    const v2, 0x7f0800ae

    .line 210
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->clearTitleView:Landroid/view/View;

    .line 211
    iget-object v3, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->dialogClickListener:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;

    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 213
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->titleEditText:Landroid/widget/EditText;

    new-instance v3, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$1;

    invoke-direct {v3, p0}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$1;-><init>(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)V

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    const v0, 0x7f080257

    .line 226
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 227
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->urlEditText:Landroid/widget/EditText;

    .line 229
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->clearUrlView:Landroid/view/View;

    .line 230
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->dialogClickListener:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 232
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->urlEditText:Landroid/widget/EditText;

    new-instance v1, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$2;-><init>(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 244
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->urlEditText:Landroid/widget/EditText;

    new-instance v1, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$UrlInputFieldTextWatcher;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$UrlInputFieldTextWatcher;-><init>(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$1;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 246
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->bookmark:Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->getTitle()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 248
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->titleEditText:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 250
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->bookmark:Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->getUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 251
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 252
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->urlEditText:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 253
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->bookmark:Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->getPrimaryKey()J

    move-result-wide v1

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-nez v5, :cond_1

    .line 254
    invoke-static {v0, v3, v4}, Lde/telekom/epub/business/DataFacade;->doesBookmarkAlreadyExists(Ljava/lang/String;J)Z

    move-result v0

    iput-boolean v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->doubleEntryDetected:Z

    if-eqz v0, :cond_3

    .line 256
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->handleDoubleEntry()V

    goto :goto_0

    .line 259
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->saveButton:Landroid/widget/Button;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    goto :goto_0

    .line 262
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->saveButton:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 265
    :cond_3
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->titleEditText:Landroid/widget/EditText;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 266
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->urlEditText:Landroid/widget/EditText;

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 267
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->urlEditText:Landroid/widget/EditText;

    new-instance v1, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$3;-><init>(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 279
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->bookmark:Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->getUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->bookmark:Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 280
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 281
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->titleEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->clearFocus()V

    .line 282
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->urlEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->clearFocus()V

    goto :goto_1

    .line 284
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->titleEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 285
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    :goto_1
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 178
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b007c

    .line 179
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->setContentView(I)V

    .line 180
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->initCommonViews()V

    return-void
.end method
