.class public Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "SettingsPasswordActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$InputClickGestureListener;,
        Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;,
        Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$ClearTextCheckboxListener;
    }
.end annotation


# static fields
.field public static final STATE_CHECK_DELETE:I = 0x3

.field public static final STATE_CHECK_RESET:I = 0x2

.field public static final STATE_SET:I = 0x0

.field public static final STATE_SET_NEW:I = 0x1

.field public static final SUCCESSFUL_NAME:Ljava/lang/String; = "successful"

.field public static final SUCCESSFUL_VALUE_CHANGED:Ljava/lang/String; = "changed"

.field public static final SUCCESSFUL_VALUE_SAVED:Ljava/lang/String; = "saved"

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mCurrentEditText:Landroid/widget/EditText;

.field private mKeyboard:Lde/telekom/epub/ui/views/KeyboardView;

.field private passwordEditText1:Landroid/widget/EditText;

.field private passwordEditText2:Landroid/widget/EditText;

.field private state:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 210
    const-class v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 221
    iput v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->state:I

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Landroid/widget/EditText;
    .locals 0

    .line 47
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->passwordEditText1:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Landroid/widget/EditText;
    .locals 0

    .line 47
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->passwordEditText2:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Landroid/widget/EditText;
    .locals 0

    .line 47
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->mCurrentEditText:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$202(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;Landroid/widget/EditText;)Landroid/widget/EditText;
    .locals 0

    .line 47
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->mCurrentEditText:Landroid/widget/EditText;

    return-object p1
.end method

.method static synthetic access$300()Ljava/lang/String;
    .locals 1

    .line 47
    sget-object v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)I
    .locals 0

    .line 47
    iget p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->state:I

    return p0
.end method

.method static synthetic access$402(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;I)I
    .locals 0

    .line 47
    iput p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->state:I

    return p1
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Lde/telekom/epub/ui/views/KeyboardView;
    .locals 0

    .line 47
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->mKeyboard:Lde/telekom/epub/ui/views/KeyboardView;

    return-object p0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)V
    .locals 0

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->initCommonViews()V

    return-void
.end method

.method private initCommonViews()V
    .locals 10

    .line 252
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->initHeaderViews()V

    const v0, 0x7f0805ea

    .line 255
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/KeyboardView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->mKeyboard:Lde/telekom/epub/ui/views/KeyboardView;

    const/4 v1, 0x1

    .line 256
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/KeyboardView;->showBackButton(Z)V

    const v0, 0x7f0805e8

    .line 258
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomEditText;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->passwordEditText1:Landroid/widget/EditText;

    const v0, 0x7f0805e9

    .line 259
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomEditText;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->passwordEditText2:Landroid/widget/EditText;

    const v0, 0x7f0805e5

    .line 261
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    const v2, 0x7f0805e6

    .line 262
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/views/TelekomTextView;

    const v3, 0x7f0805e7

    .line 263
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/views/TelekomTextView;

    const v4, 0x7f0805e3

    .line 265
    invoke-virtual {p0, v4}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/CheckBox;

    .line 269
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->getWindow()Landroid/view/Window;

    move-result-object v5

    const/4 v6, 0x2

    invoke-virtual {v5, v6}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 270
    iget-object v5, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->passwordEditText1:Landroid/widget/EditText;

    new-instance v7, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$2;

    invoke-direct {v7, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$2;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)V

    invoke-virtual {v5, v7}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 289
    iget-object v5, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->passwordEditText2:Landroid/widget/EditText;

    new-instance v7, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$3;

    invoke-direct {v7, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$3;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)V

    invoke-virtual {v5, v7}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 310
    new-instance v5, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$InputClickGestureListener;

    const/4 v7, 0x0

    invoke-direct {v5, p0, v7}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$InputClickGestureListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$1;)V

    .line 311
    new-instance v8, Landroid/view/GestureDetector;

    invoke-direct {v8, v5}, Landroid/view/GestureDetector;-><init>(Landroid/view/GestureDetector$OnGestureListener;)V

    .line 312
    new-instance v9, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$4;

    invoke-direct {v9, p0, v5, v8}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$4;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$InputClickGestureListener;Landroid/view/GestureDetector;)V

    .line 322
    iget-object v5, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->passwordEditText1:Landroid/widget/EditText;

    invoke-virtual {v5, v9}, Landroid/widget/EditText;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 323
    iget-object v5, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->passwordEditText2:Landroid/widget/EditText;

    invoke-virtual {v5, v9}, Landroid/widget/EditText;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 326
    iget-object v5, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->mKeyboard:Lde/telekom/epub/ui/views/KeyboardView;

    iget-object v8, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->passwordEditText1:Landroid/widget/EditText;

    invoke-virtual {v5, v8}, Lde/telekom/epub/ui/views/KeyboardView;->setExternalInput(Landroid/widget/EditText;)V

    .line 327
    iget-object v5, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->passwordEditText1:Landroid/widget/EditText;

    iput-object v5, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->mCurrentEditText:Landroid/widget/EditText;

    .line 328
    iget-object v5, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->mKeyboard:Lde/telekom/epub/ui/views/KeyboardView;

    invoke-virtual {v5}, Lde/telekom/epub/ui/views/KeyboardView;->getButtonOk()Landroid/view/View;

    move-result-object v5

    const/4 v8, 0x0

    invoke-virtual {v5, v8}, Landroid/view/View;->setEnabled(Z)V

    .line 329
    iget-object v5, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->mKeyboard:Lde/telekom/epub/ui/views/KeyboardView;

    invoke-virtual {v5, v8}, Lde/telekom/epub/ui/views/KeyboardView;->setVisibility(I)V

    .line 330
    iget-object v5, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->mKeyboard:Lde/telekom/epub/ui/views/KeyboardView;

    const/16 v9, 0x270f

    invoke-virtual {v5, v9}, Lde/telekom/epub/ui/views/KeyboardView;->setMax(I)V

    .line 331
    iget-object v5, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->mKeyboard:Lde/telekom/epub/ui/views/KeyboardView;

    invoke-virtual {v5, v8}, Lde/telekom/epub/ui/views/KeyboardView;->setMin(I)V

    .line 332
    iget-object v5, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->mKeyboard:Lde/telekom/epub/ui/views/KeyboardView;

    new-instance v9, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;

    invoke-direct {v9, p0, v7}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$1;)V

    invoke-virtual {v5, v9}, Lde/telekom/epub/ui/views/KeyboardView;->setKeyBoardEventListener(Lde/telekom/epub/ui/views/KeyboardView$PagingKeyboardEventListener;)V

    .line 333
    iget-object v5, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->passwordEditText1:Landroid/widget/EditText;

    const-string v9, ""

    invoke-virtual {v5, v9}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 334
    iget-object v5, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->passwordEditText1:Landroid/widget/EditText;

    invoke-virtual {v5, v9}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 335
    iget-object v5, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->passwordEditText1:Landroid/widget/EditText;

    invoke-virtual {v5}, Landroid/widget/EditText;->requestFocus()Z

    .line 337
    new-instance v5, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$ClearTextCheckboxListener;

    invoke-direct {v5, p0, v7}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$ClearTextCheckboxListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$1;)V

    invoke-virtual {v4, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 339
    iget v4, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->state:I

    const v5, 0x7f0e04e2

    const v7, 0x7f0e02f8

    const/16 v9, 0x8

    if-ne v4, v1, :cond_0

    const v1, 0x7f0e04e3

    .line 340
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(I)V

    const v1, 0x7f0e04e5

    .line 341
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(I)V

    .line 342
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->passwordEditText2:Landroid/widget/EditText;

    invoke-virtual {v1, v8}, Landroid/widget/EditText;->setVisibility(I)V

    const v1, 0x7f0e04de

    .line 343
    invoke-static {p0, v1, v7}, Lde/telekom/epub/ui/utils/IconFontUtils;->createIconFontSpannableString(Landroid/content/Context;II)Landroid/text/SpannableString;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_0
    if-ne v4, v6, :cond_1

    const v1, 0x7f0e04dc

    .line 345
    invoke-static {p0, v1, v7}, Lde/telekom/epub/ui/utils/IconFontUtils;->createIconFontSpannableString(Landroid/content/Context;II)Landroid/text/SpannableString;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 346
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(I)V

    .line 347
    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 348
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->passwordEditText2:Landroid/widget/EditText;

    invoke-virtual {v1, v9}, Landroid/widget/EditText;->setVisibility(I)V

    goto :goto_0

    :cond_1
    const v1, 0x7f0e04dd

    .line 350
    invoke-static {p0, v1, v7}, Lde/telekom/epub/ui/utils/IconFontUtils;->createIconFontSpannableString(Landroid/content/Context;II)Landroid/text/SpannableString;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 352
    :goto_0
    iget v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->state:I

    const/4 v4, 0x3

    if-ne v1, v4, :cond_2

    const v1, 0x7f0e04db

    .line 353
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 354
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 355
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(I)V

    .line 356
    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 357
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->passwordEditText2:Landroid/widget/EditText;

    invoke-virtual {v0, v9}, Landroid/widget/EditText;->setVisibility(I)V

    :cond_2
    return-void
.end method

.method private initHeaderViews()V
    .locals 3

    const v0, 0x7f0800b9

    .line 237
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 238
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0e04e6

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0800ba

    .line 239
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f060108

    .line 240
    invoke-static {p0, v0, v1}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    .line 241
    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$1;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f0805e2

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 367
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b0126

    .line 368
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->setContentView(I)V

    .line 369
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "state"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->state:I

    .line 370
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->initCommonViews()V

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
