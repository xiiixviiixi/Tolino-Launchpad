.class public Lde/telekom/epub/ui/views/KeyboardView;
.super Landroid/widget/LinearLayout;
.source "KeyboardView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/views/KeyboardView$PagingKeyboardEventListener;,
        Lde/telekom/epub/ui/views/KeyboardView$OnNumberKeyPressedClickListener;
    }
.end annotation


# instance fields
.field private final button0:Landroid/widget/Button;

.field private final button1:Landroid/widget/Button;

.field private final button2:Landroid/widget/Button;

.field private final button3:Landroid/widget/Button;

.field private final button4:Landroid/widget/Button;

.field private final button5:Landroid/widget/Button;

.field private final button6:Landroid/widget/Button;

.field private final button7:Landroid/widget/Button;

.field private final button8:Landroid/widget/Button;

.field private final button9:Landroid/widget/Button;

.field private final buttonBack:Landroid/view/View;

.field private final buttonCancel:Landroid/view/View;

.field private final buttonClear:Landroid/view/View;

.field private final buttonOk:Landroid/view/View;

.field private final editTextField:Landroid/widget/EditText;

.field private final editTextFieldArea:Landroid/widget/LinearLayout;

.field private externalInputFiled:Landroid/widget/EditText;

.field private keyboardEventListener:Lde/telekom/epub/ui/views/KeyboardView$PagingKeyboardEventListener;

.field private maxValue:I

.field private minValue:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 105
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, -0x1

    .line 92
    iput p2, p0, Lde/telekom/epub/ui/views/KeyboardView;->maxValue:I

    .line 93
    iput p2, p0, Lde/telekom/epub/ui/views/KeyboardView;->minValue:I

    .line 106
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const p2, 0x7f0b00ca

    const/4 v0, 0x1

    invoke-virtual {p1, p2, p0, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 109
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result p1

    const/4 p2, 0x0

    if-eq p1, v0, :cond_0

    .line 111
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/KeyboardView;->getRootView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0, p2}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    :cond_0
    const p1, 0x7f0800a8

    .line 113
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/KeyboardView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->editTextField:Landroid/widget/EditText;

    const p1, 0x7f0800a9

    .line 114
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/KeyboardView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->editTextFieldArea:Landroid/widget/LinearLayout;

    const p1, 0x7f08009a

    .line 115
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/KeyboardView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->button0:Landroid/widget/Button;

    const p1, 0x7f08009b

    .line 116
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/KeyboardView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->button1:Landroid/widget/Button;

    const p1, 0x7f08009c

    .line 117
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/KeyboardView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->button2:Landroid/widget/Button;

    const p1, 0x7f08009d

    .line 118
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/KeyboardView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->button3:Landroid/widget/Button;

    const p1, 0x7f08009e

    .line 119
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/KeyboardView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->button4:Landroid/widget/Button;

    const p1, 0x7f08009f

    .line 120
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/KeyboardView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->button5:Landroid/widget/Button;

    const p1, 0x7f0800a0

    .line 121
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/KeyboardView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->button6:Landroid/widget/Button;

    const p1, 0x7f0800a1

    .line 122
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/KeyboardView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->button7:Landroid/widget/Button;

    const p1, 0x7f0800a2

    .line 123
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/KeyboardView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->button8:Landroid/widget/Button;

    const p1, 0x7f0800a3

    .line 124
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/KeyboardView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->button9:Landroid/widget/Button;

    const p1, 0x7f0800a6

    .line 125
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/KeyboardView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->buttonClear:Landroid/view/View;

    const p1, 0x7f0800a7

    .line 126
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/KeyboardView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->buttonOk:Landroid/view/View;

    const p1, 0x7f0800a4

    .line 127
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/KeyboardView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->buttonBack:Landroid/view/View;

    const p1, 0x7f0800a5

    .line 128
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/KeyboardView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->buttonCancel:Landroid/view/View;

    .line 130
    iget-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->button0:Landroid/widget/Button;

    invoke-virtual {p1, p2, v0}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 131
    iget-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->button1:Landroid/widget/Button;

    invoke-virtual {p1, p2, v0}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 132
    iget-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->button2:Landroid/widget/Button;

    invoke-virtual {p1, p2, v0}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 133
    iget-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->button3:Landroid/widget/Button;

    invoke-virtual {p1, p2, v0}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 134
    iget-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->button4:Landroid/widget/Button;

    invoke-virtual {p1, p2, v0}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 135
    iget-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->button5:Landroid/widget/Button;

    invoke-virtual {p1, p2, v0}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 136
    iget-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->button6:Landroid/widget/Button;

    invoke-virtual {p1, p2, v0}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 137
    iget-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->button7:Landroid/widget/Button;

    invoke-virtual {p1, p2, v0}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 138
    iget-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->button8:Landroid/widget/Button;

    invoke-virtual {p1, p2, v0}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 139
    iget-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->button9:Landroid/widget/Button;

    invoke-virtual {p1, p2, v0}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 141
    new-instance p1, Lde/telekom/epub/ui/views/KeyboardView$OnNumberKeyPressedClickListener;

    invoke-direct {p1, p0, p2}, Lde/telekom/epub/ui/views/KeyboardView$OnNumberKeyPressedClickListener;-><init>(Lde/telekom/epub/ui/views/KeyboardView;Lde/telekom/epub/ui/views/KeyboardView$1;)V

    .line 142
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/KeyboardView;->initListener(Lde/telekom/epub/ui/views/KeyboardView$OnNumberKeyPressedClickListener;)V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/views/KeyboardView;)Landroid/widget/EditText;
    .locals 0

    .line 25
    iget-object p0, p0, Lde/telekom/epub/ui/views/KeyboardView;->externalInputFiled:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/views/KeyboardView;)Landroid/widget/EditText;
    .locals 0

    .line 25
    iget-object p0, p0, Lde/telekom/epub/ui/views/KeyboardView;->editTextField:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/views/KeyboardView;)I
    .locals 0

    .line 25
    iget p0, p0, Lde/telekom/epub/ui/views/KeyboardView;->maxValue:I

    return p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/views/KeyboardView;)I
    .locals 0

    .line 25
    iget p0, p0, Lde/telekom/epub/ui/views/KeyboardView;->minValue:I

    return p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/views/KeyboardView;)Landroid/view/View;
    .locals 0

    .line 25
    iget-object p0, p0, Lde/telekom/epub/ui/views/KeyboardView;->buttonClear:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/views/KeyboardView;)Lde/telekom/epub/ui/views/KeyboardView$PagingKeyboardEventListener;
    .locals 0

    .line 25
    iget-object p0, p0, Lde/telekom/epub/ui/views/KeyboardView;->keyboardEventListener:Lde/telekom/epub/ui/views/KeyboardView$PagingKeyboardEventListener;

    return-object p0
.end method

.method private initListener(Lde/telekom/epub/ui/views/KeyboardView$OnNumberKeyPressedClickListener;)V
    .locals 1

    .line 147
    iget-object v0, p0, Lde/telekom/epub/ui/views/KeyboardView;->button0:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 148
    iget-object v0, p0, Lde/telekom/epub/ui/views/KeyboardView;->button1:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 149
    iget-object v0, p0, Lde/telekom/epub/ui/views/KeyboardView;->button2:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 150
    iget-object v0, p0, Lde/telekom/epub/ui/views/KeyboardView;->button3:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 151
    iget-object v0, p0, Lde/telekom/epub/ui/views/KeyboardView;->button4:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 152
    iget-object v0, p0, Lde/telekom/epub/ui/views/KeyboardView;->button5:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 153
    iget-object v0, p0, Lde/telekom/epub/ui/views/KeyboardView;->button6:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 154
    iget-object v0, p0, Lde/telekom/epub/ui/views/KeyboardView;->button7:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 155
    iget-object v0, p0, Lde/telekom/epub/ui/views/KeyboardView;->button8:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 156
    iget-object v0, p0, Lde/telekom/epub/ui/views/KeyboardView;->button9:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 158
    iget-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->buttonClear:Landroid/view/View;

    new-instance v0, Lde/telekom/epub/ui/views/KeyboardView$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/views/KeyboardView$1;-><init>(Lde/telekom/epub/ui/views/KeyboardView;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 171
    iget-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->buttonClear:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 173
    iget-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->buttonOk:Landroid/view/View;

    new-instance v0, Lde/telekom/epub/ui/views/KeyboardView$2;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/views/KeyboardView$2;-><init>(Lde/telekom/epub/ui/views/KeyboardView;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 198
    iget-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->buttonBack:Landroid/view/View;

    new-instance v0, Lde/telekom/epub/ui/views/KeyboardView$3;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/views/KeyboardView$3;-><init>(Lde/telekom/epub/ui/views/KeyboardView;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 217
    iget-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->buttonCancel:Landroid/view/View;

    new-instance v0, Lde/telekom/epub/ui/views/KeyboardView$4;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/views/KeyboardView$4;-><init>(Lde/telekom/epub/ui/views/KeyboardView;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public checkAndSetRightValues()V
    .locals 4

    .line 232
    iget-object v0, p0, Lde/telekom/epub/ui/views/KeyboardView;->externalInputFiled:Landroid/widget/EditText;

    if-nez v0, :cond_0

    .line 234
    iget-object v0, p0, Lde/telekom/epub/ui/views/KeyboardView;->editTextField:Landroid/widget/EditText;

    .line 236
    :cond_0
    iget v1, p0, Lde/telekom/epub/ui/views/KeyboardView;->maxValue:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_1

    iget v1, p0, Lde/telekom/epub/ui/views/KeyboardView;->minValue:I

    if-eq v1, v2, :cond_3

    .line 237
    :cond_1
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 239
    :try_start_0
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 240
    iget v3, p0, Lde/telekom/epub/ui/views/KeyboardView;->maxValue:I

    if-eq v3, v2, :cond_2

    iget v3, p0, Lde/telekom/epub/ui/views/KeyboardView;->maxValue:I

    if-le v1, v3, :cond_2

    .line 241
    iget v3, p0, Lde/telekom/epub/ui/views/KeyboardView;->maxValue:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 243
    :cond_2
    iget v3, p0, Lde/telekom/epub/ui/views/KeyboardView;->minValue:I

    if-eq v3, v2, :cond_3

    iget v2, p0, Lde/telekom/epub/ui/views/KeyboardView;->minValue:I

    if-ge v1, v2, :cond_3

    .line 244
    iget v1, p0, Lde/telekom/epub/ui/views/KeyboardView;->minValue:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_3
    return-void
.end method

.method public clearExternalInput()V
    .locals 1

    const/4 v0, 0x0

    .line 267
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/KeyboardView;->setExternalInput(Landroid/widget/EditText;)V

    return-void
.end method

.method public getButtonOk()Landroid/view/View;
    .locals 1

    .line 259
    iget-object v0, p0, Lde/telekom/epub/ui/views/KeyboardView;->buttonOk:Landroid/view/View;

    return-object v0
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 273
    invoke-super/range {p0 .. p5}, Landroid/widget/LinearLayout;->onLayout(ZIIII)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public setExternalInput(Landroid/widget/EditText;)V
    .locals 3

    .line 294
    iget-object v0, p0, Lde/telekom/epub/ui/views/KeyboardView;->externalInputFiled:Landroid/widget/EditText;

    if-eqz v0, :cond_0

    if-nez p1, :cond_0

    .line 295
    iget-object v0, p0, Lde/telekom/epub/ui/views/KeyboardView;->editTextField:Landroid/widget/EditText;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setVisibility(I)V

    .line 296
    iget-object v0, p0, Lde/telekom/epub/ui/views/KeyboardView;->editTextFieldArea:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 297
    iget-object v0, p0, Lde/telekom/epub/ui/views/KeyboardView;->editTextFieldArea:Landroid/widget/LinearLayout;

    const v1, 0x7f070074

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    goto :goto_0

    .line 298
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/KeyboardView;->externalInputFiled:Landroid/widget/EditText;

    if-nez v0, :cond_1

    if-eqz p1, :cond_1

    .line 299
    iget-object v0, p0, Lde/telekom/epub/ui/views/KeyboardView;->editTextField:Landroid/widget/EditText;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setVisibility(I)V

    .line 300
    iget-object v0, p0, Lde/telekom/epub/ui/views/KeyboardView;->editTextFieldArea:Landroid/widget/LinearLayout;

    const v2, 0x7f0701ae

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 301
    iget-object v0, p0, Lde/telekom/epub/ui/views/KeyboardView;->editTextFieldArea:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 303
    :cond_1
    :goto_0
    iput-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->externalInputFiled:Landroid/widget/EditText;

    return-void
.end method

.method public setKeyBoardEventListener(Lde/telekom/epub/ui/views/KeyboardView$PagingKeyboardEventListener;)V
    .locals 0

    .line 308
    iput-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->keyboardEventListener:Lde/telekom/epub/ui/views/KeyboardView$PagingKeyboardEventListener;

    return-void
.end method

.method public setMax(I)V
    .locals 0

    .line 319
    iput p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->maxValue:I

    return-void
.end method

.method public setMin(I)V
    .locals 0

    .line 330
    iput p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->minValue:I

    return-void
.end method

.method public showBackButton(Z)V
    .locals 2

    const/4 v0, 0x0

    const/16 v1, 0x8

    if-eqz p1, :cond_0

    .line 336
    iget-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->buttonCancel:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 337
    iget-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->buttonBack:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 339
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->buttonBack:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 340
    iget-object p1, p0, Lde/telekom/epub/ui/views/KeyboardView;->buttonCancel:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method
