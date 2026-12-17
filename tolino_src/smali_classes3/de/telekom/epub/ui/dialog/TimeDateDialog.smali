.class public Lde/telekom/epub/ui/dialog/TimeDateDialog;
.super Landroid/app/Dialog;
.source "TimeDateDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/dialog/TimeDateDialog$KeyBoardListener;,
        Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;,
        Lde/telekom/epub/ui/dialog/TimeDateDialog$CloseWithoutSaveAction;,
        Lde/telekom/epub/ui/dialog/TimeDateDialog$CloseAndSaveAction;
    }
.end annotation


# instance fields
.field private mCurrentEditText:Landroid/widget/EditText;

.field private mCurrentInputValue:Ljava/lang/String;

.field private mDayInputField:Landroid/widget/EditText;

.field private mHourInputField:Landroid/widget/EditText;

.field private mKeyboard:Lde/telekom/epub/ui/views/KeyboardView;

.field private mMinuteInputField:Landroid/widget/EditText;

.field private mMonthInputField:Landroid/widget/EditText;

.field private mYearInputField:Landroid/widget/EditText;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const v0, 0x7f0f01a1

    .line 180
    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Lde/telekom/epub/ui/views/KeyboardView;
    .locals 0

    .line 31
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mKeyboard:Lde/telekom/epub/ui/views/KeyboardView;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/dialog/TimeDateDialog;ZZ)V
    .locals 0

    .line 31
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->clearKeyboard(ZZ)V

    return-void
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/dialog/TimeDateDialog;Landroid/widget/EditText;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->getFocusOnInputField(Landroid/widget/EditText;)V

    return-void
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;
    .locals 0

    .line 31
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mYearInputField:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;
    .locals 0

    .line 31
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mMonthInputField:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;
    .locals 0

    .line 31
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mDayInputField:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;
    .locals 0

    .line 31
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mHourInputField:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;
    .locals 0

    .line 31
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mMinuteInputField:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;
    .locals 0

    .line 31
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mCurrentEditText:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$702(Lde/telekom/epub/ui/dialog/TimeDateDialog;Landroid/widget/EditText;)Landroid/widget/EditText;
    .locals 0

    .line 31
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mCurrentEditText:Landroid/widget/EditText;

    return-object p1
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Ljava/lang/String;
    .locals 0

    .line 31
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mCurrentInputValue:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$802(Lde/telekom/epub/ui/dialog/TimeDateDialog;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 31
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mCurrentInputValue:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/dialog/TimeDateDialog;II)I
    .locals 0

    .line 31
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->getMaxValueForDayInMonth(II)I

    move-result p0

    return p0
.end method

.method private clearKeyboard(ZZ)V
    .locals 1

    .line 185
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mCurrentEditText:Landroid/widget/EditText;

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    .line 186
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 187
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mCurrentEditText:Landroid/widget/EditText;

    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mCurrentInputValue:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    const/4 p1, 0x0

    .line 189
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mCurrentEditText:Landroid/widget/EditText;

    .line 190
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mKeyboard:Lde/telekom/epub/ui/views/KeyboardView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/KeyboardView;->clearExternalInput()V

    .line 191
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mKeyboard:Lde/telekom/epub/ui/views/KeyboardView;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/KeyboardView;->setMax(I)V

    .line 192
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mKeyboard:Lde/telekom/epub/ui/views/KeyboardView;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/KeyboardView;->setMin(I)V

    if-eqz p2, :cond_2

    .line 194
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mKeyboard:Lde/telekom/epub/ui/views/KeyboardView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/views/KeyboardView;->setVisibility(I)V

    :cond_2
    return-void
.end method

.method private fillDateInputFields()V
    .locals 4

    .line 200
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 202
    iget-object v2, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mDayInputField:Landroid/widget/EditText;

    const-string v3, "d"

    invoke-static {v3, v0, v1}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 203
    iget-object v2, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mMonthInputField:Landroid/widget/EditText;

    const-string v3, "M"

    invoke-static {v3, v0, v1}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 204
    iget-object v2, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mYearInputField:Landroid/widget/EditText;

    const-string v3, "yyyy"

    invoke-static {v3, v0, v1}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private fillTimeInputFields()V
    .locals 4

    .line 209
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 211
    iget-object v2, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mHourInputField:Landroid/widget/EditText;

    const-string v3, "k"

    invoke-static {v3, v0, v1}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 212
    iget-object v2, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mMinuteInputField:Landroid/widget/EditText;

    const-string v3, "m"

    invoke-static {v3, v0, v1}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private getFocusOnInputField(Landroid/widget/EditText;)V
    .locals 2

    const/4 v0, 0x1

    .line 220
    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setTextIsSelectable(Z)V

    .line 221
    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setCursorVisible(Z)V

    const/4 v1, 0x2

    .line 222
    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 223
    invoke-virtual {p1}, Landroid/widget/EditText;->length()I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setSelection(I)V

    .line 224
    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setFocusableInTouchMode(Z)V

    .line 225
    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    return-void
.end method

.method private getMaxValueForDayInMonth(II)I
    .locals 2

    .line 231
    new-instance v0, Ljava/util/GregorianCalendar;

    const/4 v1, 0x1

    sub-int/2addr p1, v1

    invoke-direct {v0, p2, p1, v1}, Ljava/util/GregorianCalendar;-><init>(III)V

    const/4 p1, 0x5

    .line 232
    invoke-virtual {v0, p1}, Ljava/util/Calendar;->getActualMaximum(I)I

    move-result p1

    return p1
.end method

.method private initCommonViews()V
    .locals 4

    .line 238
    new-instance v0, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;-><init>(Lde/telekom/epub/ui/dialog/TimeDateDialog;Lde/telekom/epub/ui/dialog/TimeDateDialog$1;)V

    .line 239
    new-instance v2, Landroid/view/GestureDetector;

    invoke-direct {v2, v0}, Landroid/view/GestureDetector;-><init>(Landroid/view/GestureDetector$OnGestureListener;)V

    .line 240
    new-instance v3, Lde/telekom/epub/ui/dialog/TimeDateDialog$1;

    invoke-direct {v3, p0, v0, v2}, Lde/telekom/epub/ui/dialog/TimeDateDialog$1;-><init>(Lde/telekom/epub/ui/dialog/TimeDateDialog;Lde/telekom/epub/ui/dialog/TimeDateDialog$InputClickGestureListener;Landroid/view/GestureDetector;)V

    const v0, 0x7f080657

    .line 250
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 251
    new-instance v2, Lde/telekom/epub/ui/dialog/TimeDateDialog$CloseWithoutSaveAction;

    invoke-direct {v2, p0, v1}, Lde/telekom/epub/ui/dialog/TimeDateDialog$CloseWithoutSaveAction;-><init>(Lde/telekom/epub/ui/dialog/TimeDateDialog;Lde/telekom/epub/ui/dialog/TimeDateDialog$1;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f080655

    .line 253
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 254
    new-instance v2, Lde/telekom/epub/ui/dialog/TimeDateDialog$CloseWithoutSaveAction;

    invoke-direct {v2, p0, v1}, Lde/telekom/epub/ui/dialog/TimeDateDialog$CloseWithoutSaveAction;-><init>(Lde/telekom/epub/ui/dialog/TimeDateDialog;Lde/telekom/epub/ui/dialog/TimeDateDialog$1;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f080656

    .line 256
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 257
    new-instance v2, Lde/telekom/epub/ui/dialog/TimeDateDialog$CloseAndSaveAction;

    invoke-direct {v2, p0, v1}, Lde/telekom/epub/ui/dialog/TimeDateDialog$CloseAndSaveAction;-><init>(Lde/telekom/epub/ui/dialog/TimeDateDialog;Lde/telekom/epub/ui/dialog/TimeDateDialog$1;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f080658

    .line 259
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mDayInputField:Landroid/widget/EditText;

    .line 260
    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 261
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mDayInputField:Landroid/widget/EditText;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setInputType(I)V

    const v0, 0x7f08065c

    .line 262
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mMonthInputField:Landroid/widget/EditText;

    .line 263
    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 264
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mMonthInputField:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setInputType(I)V

    const v0, 0x7f08065d

    .line 265
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mYearInputField:Landroid/widget/EditText;

    .line 266
    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 267
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mYearInputField:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setInputType(I)V

    const v0, 0x7f080661

    .line 269
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mHourInputField:Landroid/widget/EditText;

    .line 270
    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 271
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mHourInputField:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setInputType(I)V

    const v0, 0x7f080662

    .line 272
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mMinuteInputField:Landroid/widget/EditText;

    .line 273
    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 274
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mMinuteInputField:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setInputType(I)V

    const v0, 0x7f0805ef

    .line 276
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/KeyboardView;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mKeyboard:Lde/telekom/epub/ui/views/KeyboardView;

    .line 277
    new-instance v2, Lde/telekom/epub/ui/dialog/TimeDateDialog$KeyBoardListener;

    invoke-direct {v2, p0, v1}, Lde/telekom/epub/ui/dialog/TimeDateDialog$KeyBoardListener;-><init>(Lde/telekom/epub/ui/dialog/TimeDateDialog;Lde/telekom/epub/ui/dialog/TimeDateDialog$1;)V

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/KeyboardView;->setKeyBoardEventListener(Lde/telekom/epub/ui/views/KeyboardView$PagingKeyboardEventListener;)V

    .line 278
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mKeyboard:Lde/telekom/epub/ui/views/KeyboardView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/KeyboardView;->showBackButton(Z)V

    .line 279
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->fillDateInputFields()V

    .line 280
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->fillTimeInputFields()V

    return-void
.end method

.method private setFocusOnDayField()V
    .locals 3

    .line 285
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mDayInputField:Landroid/widget/EditText;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mCurrentEditText:Landroid/widget/EditText;

    .line 286
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mCurrentInputValue:Ljava/lang/String;

    .line 287
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mKeyboard:Lde/telekom/epub/ui/views/KeyboardView;

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mDayInputField:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/KeyboardView;->setExternalInput(Landroid/widget/EditText;)V

    .line 288
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mKeyboard:Lde/telekom/epub/ui/views/KeyboardView;

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mMonthInputField:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iget-object v2, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mYearInputField:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-direct {p0, v1, v2}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->getMaxValueForDayInMonth(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/KeyboardView;->setMax(I)V

    .line 289
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mKeyboard:Lde/telekom/epub/ui/views/KeyboardView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/KeyboardView;->setMin(I)V

    .line 290
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog;->mDayInputField:Landroid/widget/EditText;

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->getFocusOnInputField(Landroid/widget/EditText;)V

    .line 291
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 297
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b013d

    .line 298
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->setContentView(I)V

    .line 299
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/Window;

    const/4 v0, -0x1

    .line 300
    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setLayout(II)V

    .line 301
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->initCommonViews()V

    .line 302
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->setFocusOnDayField()V

    return-void
.end method
