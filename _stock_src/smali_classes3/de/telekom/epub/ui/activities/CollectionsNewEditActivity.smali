.class public Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "CollectionsNewEditActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$InputWatcher;,
        Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$CollectionsNewEditClickListener;
    }
.end annotation


# instance fields
.field private mBackButton:Landroid/view/View;

.field private mCancelButton:Landroid/widget/Button;

.field private mCollectionNameEditText:Landroid/widget/EditText;

.field private mCollectionToEdit:Lde/telekom/epub/business/beans/BeanCollections;

.field private mCreateButton:Landroid/widget/Button;

.field private mIsInEditMode:Z

.field private pick:Z

.field private wasCreated:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 41
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 156
    iput-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->mCollectionToEdit:Lde/telekom/epub/business/beans/BeanCollections;

    const/4 v0, 0x0

    .line 157
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->mIsInEditMode:Z

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)Landroid/widget/Button;
    .locals 0

    .line 41
    iget-object p0, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->mCreateButton:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)Landroid/widget/EditText;
    .locals 0

    .line 41
    iget-object p0, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->mCollectionNameEditText:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)Z
    .locals 0

    .line 41
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->mIsInEditMode:Z

    return p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)Z
    .locals 0

    .line 41
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->wasCreated:Z

    return p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)Lde/telekom/epub/business/beans/BeanCollections;
    .locals 0

    .line 41
    iget-object p0, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->mCollectionToEdit:Lde/telekom/epub/business/beans/BeanCollections;

    return-object p0
.end method

.method static synthetic access$402(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;Lde/telekom/epub/business/beans/BeanCollections;)Lde/telekom/epub/business/beans/BeanCollections;
    .locals 0

    .line 41
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->mCollectionToEdit:Lde/telekom/epub/business/beans/BeanCollections;

    return-object p1
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->closeNewEditCollection()V

    return-void
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;Ljava/lang/String;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->showErrorCollectionWithThisNameAlreadyExists(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)Z
    .locals 0

    .line 41
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->pick:Z

    return p0
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)Landroid/view/View;
    .locals 0

    .line 41
    iget-object p0, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->mBackButton:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)Landroid/widget/Button;
    .locals 0

    .line 41
    iget-object p0, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->mCancelButton:Landroid/widget/Button;

    return-object p0
.end method

.method private closeKeyboard()V
    .locals 3

    const-string v0, "input_method"

    .line 166
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->mCollectionNameEditText:Landroid/widget/EditText;

    .line 167
    invoke-virtual {v1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x2

    .line 166
    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    return-void
.end method

.method private closeNewEditCollection()V
    .locals 0

    .line 172
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->closeKeyboard()V

    .line 173
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->finish()V

    return-void
.end method

.method private handleIntent()V
    .locals 4

    .line 187
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "de.telekom.epub.intent.EXTRA_COLLECTION"

    .line 188
    invoke-virtual {v0, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    .line 189
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanCollections;

    iput-object v2, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->mCollectionToEdit:Lde/telekom/epub/business/beans/BeanCollections;

    .line 190
    iput-boolean v3, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->mIsInEditMode:Z

    :cond_0
    const-string v2, "de.telekom.epub.intent.EXTRA_COLLECTION_IS_NEW"

    .line 192
    invoke-virtual {v0, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 193
    iput-boolean v3, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->wasCreated:Z

    .line 194
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/beans/BeanCollections;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->mCollectionToEdit:Lde/telekom/epub/business/beans/BeanCollections;

    .line 195
    invoke-static {v1}, Lde/telekom/epub/business/DataFacade;->deleteCollection(Lde/telekom/epub/business/beans/BeanCollections;)V

    .line 197
    :cond_1
    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.action.PICK"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 198
    iput-boolean v3, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->pick:Z

    :cond_2
    return-void
.end method

.method private initCommonViews()V
    .locals 7

    const v0, 0x7f080190

    .line 203
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    const v1, 0x7f080191

    .line 204
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomTextView;

    const v2, 0x7f080192

    .line 205
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    const v3, 0x7f08018e

    .line 206
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/EditText;

    iput-object v3, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->mCollectionNameEditText:Landroid/widget/EditText;

    const v3, 0x7f0800b9

    .line 207
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/views/TelekomTextView;

    const v4, 0x7f08018d

    .line 208
    invoke-virtual {p0, v4}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    iput-object v4, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->mCancelButton:Landroid/widget/Button;

    const v4, 0x7f08018f

    .line 209
    invoke-virtual {p0, v4}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    iput-object v4, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->mCreateButton:Landroid/widget/Button;

    const v4, 0x7f0800ba

    .line 210
    invoke-virtual {p0, v4}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    iput-object v4, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->mBackButton:Landroid/view/View;

    const v5, 0x7f060108

    .line 211
    invoke-static {p0, v4, v5}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    .line 213
    new-instance v4, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$CollectionsNewEditClickListener;

    const/4 v5, 0x0

    invoke-direct {v4, p0, v5}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$CollectionsNewEditClickListener;-><init>(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$1;)V

    .line 214
    iget-object v6, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->mCancelButton:Landroid/widget/Button;

    invoke-virtual {v6, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 215
    iget-object v6, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->mCreateButton:Landroid/widget/Button;

    invoke-virtual {v6, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 216
    iget-object v6, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->mBackButton:Landroid/view/View;

    invoke-virtual {v6, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 218
    iget-object v4, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->mCollectionNameEditText:Landroid/widget/EditText;

    new-instance v6, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$InputWatcher;

    invoke-direct {v6, p0, v5}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$InputWatcher;-><init>(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$1;)V

    invoke-virtual {v4, v6}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 219
    iget-object v4, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->mCollectionNameEditText:Landroid/widget/EditText;

    const-string v5, ""

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 220
    iget-boolean v4, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->mIsInEditMode:Z

    const/4 v5, 0x0

    const/16 v6, 0x8

    if-eqz v4, :cond_0

    .line 221
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 222
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 223
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->mCollectionToEdit:Lde/telekom/epub/business/beans/BeanCollections;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanCollections;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 224
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->mCollectionNameEditText:Landroid/widget/EditText;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->mCollectionToEdit:Lde/telekom/epub/business/beans/BeanCollections;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanCollections;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0e0128

    .line 225
    invoke-virtual {v3, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(I)V

    goto :goto_0

    .line 227
    :cond_0
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 228
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const v0, 0x7f0e0129

    .line 229
    invoke-virtual {v3, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(I)V

    .line 231
    :goto_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->openKeyboard()V

    .line 232
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->mCollectionNameEditText:Landroid/widget/EditText;

    new-instance v1, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$1;-><init>(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    return-void
.end method

.method private openKeyboard()V
    .locals 4

    .line 285
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->mCollectionNameEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 286
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->mCollectionNameEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelection(I)V

    .line 287
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    .line 288
    new-instance v1, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$2;-><init>(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    return-void
.end method

.method private showErrorCollectionWithThisNameAlreadyExists(Ljava/lang/String;)V
    .locals 4

    .line 307
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->closeKeyboard()V

    const v0, 0x7f0e01b6

    .line 308
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const p1, 0x7f0e0127

    .line 309
    invoke-virtual {p0, p1, v2}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 311
    invoke-virtual {p0, v0, p1, v3, v1}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->showErrorDialog(Ljava/lang/String;Ljava/lang/String;ZZ)V

    return-void
.end method


# virtual methods
.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f08018c

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 253
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b0048

    .line 254
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->setContentView(I)V

    .line 255
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->handleIntent()V

    .line 256
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->initCommonViews()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    return-void
.end method

.method protected onWifiRequestCanceled()V
    .locals 0

    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 0

    return-void
.end method
