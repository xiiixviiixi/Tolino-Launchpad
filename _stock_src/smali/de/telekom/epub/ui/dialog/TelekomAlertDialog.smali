.class public Lde/telekom/epub/ui/dialog/TelekomAlertDialog;
.super Landroid/app/AlertDialog;
.source "TelekomAlertDialog.java"


# static fields
.field public static final ICONONLY:I = 0x1

.field public static final ICONONLY_MESSAGE:I = 0x4

.field public static final ICONONLY_SUBMESSAGE:I = 0x2

.field public static final NORMAL:I = 0x0

.field public static final NORMAL_LEGACY:I = 0x5


# instance fields
.field private activity:Landroid/app/Activity;

.field protected animateDialogImage:Z

.field protected buttonIsVertical:Z

.field protected final closeButton:Landroid/view/View;

.field private creationActivityName:Ljava/lang/String;

.field private editTextInput:Landroid/widget/EditText;

.field protected isAutoCloseEnabled:Z

.field private messageView:Landroid/widget/TextView;

.field protected shouldFinishActivityAfterAutoClose:Z

.field private submessageView:Landroid/widget/TextView;

.field protected timeToShow:J


# direct methods
.method public constructor <init>(Landroid/content/Context;ZI)V
    .locals 3

    .line 70
    invoke-direct {p0, p1}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 53
    iput-boolean v0, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->isAutoCloseEnabled:Z

    .line 54
    iput-boolean v0, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->shouldFinishActivityAfterAutoClose:Z

    const-wide/16 v1, 0x0

    .line 55
    iput-wide v1, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->timeToShow:J

    .line 56
    iput-boolean v0, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->buttonIsVertical:Z

    .line 57
    iput-boolean v0, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->animateDialogImage:Z

    const-string v1, ""

    .line 63
    iput-object v1, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->creationActivityName:Ljava/lang/String;

    .line 71
    move-object v1, p1

    check-cast v1, Landroid/app/Activity;

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->activity:Landroid/app/Activity;

    .line 72
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->storeCreationActivityName(Landroid/content/Context;)V

    if-eqz p2, :cond_0

    .line 74
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    const/16 v1, 0x80

    invoke-virtual {p2, v1}, Landroid/view/Window;->addFlags(I)V

    .line 76
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    const/16 v1, 0x100

    invoke-virtual {p2, v1}, Landroid/view/Window;->addFlags(I)V

    const/4 p2, 0x1

    if-eq p3, p2, :cond_4

    const/4 v1, 0x2

    if-eq p3, v1, :cond_3

    const/4 v1, 0x4

    if-eq p3, v1, :cond_2

    const/4 p2, 0x5

    if-eq p3, p2, :cond_1

    const p2, 0x7f0b00d3

    .line 93
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setContentView(I)V

    goto :goto_0

    :cond_1
    const p2, 0x7f0b00d7

    .line 90
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setContentView(I)V

    goto :goto_0

    .line 86
    :cond_2
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->requestWindowFeature(I)Z

    const p2, 0x7f0b00d5

    .line 87
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setContentView(I)V

    goto :goto_0

    :cond_3
    const p2, 0x7f0b00d6

    .line 83
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setContentView(I)V

    goto :goto_0

    .line 79
    :cond_4
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->requestWindowFeature(I)Z

    const p2, 0x7f0b00d4

    .line 80
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setContentView(I)V

    :goto_0
    const p2, 0x7f0803e3

    .line 96
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->closeButton:Landroid/view/View;

    const p2, 0x7f0803e7

    .line 97
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->messageView:Landroid/widget/TextView;

    const p2, 0x7f0803ed

    .line 98
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->submessageView:Landroid/widget/TextView;

    if-nez p3, :cond_5

    const p2, 0x7f0803e4

    .line 100
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/EditText;

    iput-object p2, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->editTextInput:Landroid/widget/EditText;

    .line 103
    :cond_5
    iget-object p2, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->closeButton:Landroid/view/View;

    const p3, 0x7f060204

    invoke-static {p1, p2, p3}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    .line 104
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setCanceledOnTouchOutside(Z)V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/dialog/TelekomAlertDialog;)Landroid/widget/TextView;
    .locals 0

    .line 42
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->submessageView:Landroid/widget/TextView;

    return-object p0
.end method

.method private storeCreationActivityName(Landroid/content/Context;)V
    .locals 3

    const/4 v0, 0x0

    .line 534
    :try_start_0
    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->creationActivityName:Ljava/lang/String;

    const-string v1, "TelekomAlertDialog: created from %s"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v0

    .line 535
    invoke-static {v1, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "TelekomAlertDialog: could not extract activity name of creation!"

    .line 537
    invoke-static {v1, v0}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 538
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method


# virtual methods
.method protected adjustButtonForVertical(Landroid/view/View;)V
    .locals 1

    .line 109
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    const/4 v0, -0x1

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    return-void
.end method

.method public animateDialogImage(Z)V
    .locals 0

    .line 114
    iput-boolean p1, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->animateDialogImage:Z

    return-void
.end method

.method public dismiss()V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 528
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->creationActivityName:Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "TelekomAlertDialog: created from %s -> dismiss()"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 529
    invoke-super {p0}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method

.method public enableAutoClose(J)V
    .locals 1

    const/4 v0, 0x1

    .line 119
    iput-boolean v0, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->isAutoCloseEnabled:Z

    .line 120
    iput-wide p1, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->timeToShow:J

    return-void
.end method

.method public getEditTextInput()Landroid/widget/EditText;
    .locals 2

    .line 317
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->editTextInput:Landroid/widget/EditText;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 318
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setVisibility(I)V

    .line 320
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->editTextInput:Landroid/widget/EditText;

    return-object v0
.end method

.method public highlightPositiveButton()V
    .locals 3

    const v0, 0x7f0803d5

    .line 128
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomButton;

    const v1, 0x7f0803d8

    .line 129
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomButton;

    const/4 v2, 0x0

    .line 130
    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/TelekomButton;->setVisibility(I)V

    const/16 v2, 0x8

    .line 131
    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomButton;->setVisibility(I)V

    .line 133
    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TelekomButton;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/TelekomButton;->setText(Ljava/lang/CharSequence;)V

    .line 134
    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TelekomButton;->getOnClickListener()Landroid/view/View$OnClickListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onDetachedFromWindow()V
    .locals 3

    .line 521
    invoke-super {p0}, Landroid/app/AlertDialog;->onDetachedFromWindow()V

    .line 523
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "enableSuspend"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 1

    .line 148
    invoke-super {p0, p1}, Landroid/app/AlertDialog;->onWindowFocusChanged(Z)V

    .line 149
    iget-boolean v0, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->animateDialogImage:Z

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    const p1, 0x7f0803e6

    .line 150
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 151
    invoke-virtual {p1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/AnimationDrawable;

    if-eqz p1, :cond_0

    .line 152
    invoke-virtual {p1}, Landroid/graphics/drawable/AnimationDrawable;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    .line 153
    invoke-virtual {p1}, Landroid/graphics/drawable/AnimationDrawable;->start()V

    :cond_0
    return-void
.end method

.method public setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V
    .locals 8

    const v0, 0x7f0803d6

    const v1, 0x7f0803d7

    const v2, 0x7f0803d8

    const/4 v3, -0x1

    if-ne p1, v3, :cond_0

    .line 170
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/views/TelekomButton;

    goto :goto_0

    :cond_0
    const/4 v3, -0x3

    if-ne p1, v3, :cond_1

    .line 172
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/views/TelekomButton;

    goto :goto_0

    :cond_1
    const/4 v3, -0x2

    if-ne p1, v3, :cond_2

    .line 174
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/views/TelekomButton;

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    :goto_0
    const/4 v4, 0x0

    if-eqz v3, :cond_4

    const v5, 0x7f0803d4

    .line 177
    invoke-virtual {p0, v5}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/view/View;->setVisibility(I)V

    const v5, 0x7f0803d3

    .line 178
    invoke-virtual {p0, v5}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/view/View;->setVisibility(I)V

    .line 179
    invoke-virtual {v3, v4}, Lde/telekom/epub/ui/views/TelekomButton;->setVisibility(I)V

    if-eqz p2, :cond_3

    .line 181
    invoke-virtual {v3, p2}, Lde/telekom/epub/ui/views/TelekomButton;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    if-eqz p3, :cond_4

    .line 184
    new-instance p2, Lde/telekom/epub/ui/dialog/TelekomAlertDialog$1;

    invoke-direct {p2, p0, p3, p1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog$1;-><init>(Lde/telekom/epub/ui/dialog/TelekomAlertDialog;Landroid/content/DialogInterface$OnClickListener;I)V

    invoke-virtual {v3, p2}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 193
    :cond_4
    iget-boolean p1, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->buttonIsVertical:Z

    const p2, 0x7f0803dc

    const p3, 0x7f0803db

    const v3, 0x7f0803da

    const v5, 0x7f0803d9

    const/16 v6, 0x8

    if-eqz p1, :cond_5

    .line 194
    invoke-virtual {p0, v5}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v6}, Landroid/view/View;->setVisibility(I)V

    .line 195
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v6}, Landroid/view/View;->setVisibility(I)V

    .line 196
    invoke-virtual {p0, p3}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v6}, Landroid/view/View;->setVisibility(I)V

    .line 197
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v6}, Landroid/view/View;->setVisibility(I)V

    goto/16 :goto_9

    .line 199
    :cond_5
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    const/4 v1, 0x1

    if-nez p1, :cond_6

    const/4 p1, 0x1

    goto :goto_1

    :cond_6
    const/4 p1, 0x0

    .line 200
    :goto_1
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_7

    const/4 v0, 0x1

    goto :goto_2

    :cond_7
    const/4 v0, 0x0

    .line 201
    :goto_2
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 202
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_8

    const/4 v2, 0x1

    goto :goto_3

    :cond_8
    const/4 v2, 0x0

    :goto_3
    if-nez p1, :cond_9

    if-nez v0, :cond_9

    if-eqz v2, :cond_9

    const/4 v7, 0x1

    goto :goto_4

    :cond_9
    const/4 v7, 0x0

    :goto_4
    if-nez v7, :cond_b

    if-eqz v0, :cond_b

    if-nez p1, :cond_a

    if-eqz v2, :cond_b

    :cond_a
    const/4 v0, 0x1

    goto :goto_5

    :cond_b
    const/4 v0, 0x0

    :goto_5
    if-nez v7, :cond_c

    if-eqz p1, :cond_c

    if-eqz v2, :cond_c

    goto :goto_6

    :cond_c
    const/4 v1, 0x0

    :goto_6
    if-eqz v7, :cond_d

    .line 209
    invoke-virtual {p0, v5}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v4}, Landroid/view/View;->setVisibility(I)V

    .line 210
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_7

    .line 212
    :cond_d
    invoke-virtual {p0, v5}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v6}, Landroid/view/View;->setVisibility(I)V

    .line 213
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v6}, Landroid/view/View;->setVisibility(I)V

    :goto_7
    if-eqz v0, :cond_e

    .line 217
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_8

    .line 219
    :cond_e
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v6}, Landroid/view/View;->setVisibility(I)V

    :goto_8
    if-eqz v1, :cond_f

    .line 223
    invoke-virtual {p0, p3}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_9

    .line 225
    :cond_f
    invoke-virtual {p0, p3}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v6}, Landroid/view/View;->setVisibility(I)V

    :goto_9
    return-void
.end method

.method public setButtonOrientationToVertical()V
    .locals 2

    const/4 v0, 0x1

    .line 235
    iput-boolean v0, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->buttonIsVertical:Z

    const v1, 0x7f0803d4

    .line 236
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 237
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v0, 0x7f0803d9

    .line 238
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f0803da

    .line 239
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f0803db

    .line 240
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f0803dc

    .line 241
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f0803d6

    .line 242
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->adjustButtonForVertical(Landroid/view/View;)V

    const v0, 0x7f0803d7

    .line 243
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->adjustButtonForVertical(Landroid/view/View;)V

    const v0, 0x7f0803d8

    .line 244
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->adjustButtonForVertical(Landroid/view/View;)V

    const v0, 0x7f0803d5

    .line 245
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->adjustButtonForVertical(Landroid/view/View;)V

    return-void
.end method

.method public setCornerCloseListener(Landroid/content/DialogInterface$OnClickListener;)V
    .locals 2

    .line 253
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->closeButton:Landroid/view/View;

    new-instance v1, Lde/telekom/epub/ui/dialog/TelekomAlertDialog$2;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog$2;-><init>(Lde/telekom/epub/ui/dialog/TelekomAlertDialog;Landroid/content/DialogInterface$OnClickListener;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setDialogImage(I)V
    .locals 2

    const v0, 0x7f0803e6

    .line 267
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 268
    instance-of v1, v0, Landroid/widget/ImageView;

    if-eqz v1, :cond_0

    .line 269
    move-object v1, v0

    check-cast v1, Landroid/widget/ImageView;

    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 270
    :cond_0
    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_1

    .line 271
    move-object v1, v0

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(I)V

    :cond_1
    :goto_0
    const/4 p1, 0x0

    .line 273
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public setFooterMessage(Ljava/lang/String;)V
    .locals 1

    const v0, 0x7f0803e5

    .line 283
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz p1, :cond_0

    .line 285
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    .line 286
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 288
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public setFooterMessageGravity(I)V
    .locals 1

    const v0, 0x7f0803e5

    .line 294
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 295
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    return-void
.end method

.method public setMessage(Landroid/text/SpannableString;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 330
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->messageView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 331
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->messageView:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 333
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->messageView:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public setMessage(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 306
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->messageView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 307
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->messageView:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 309
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->messageView:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public setMessageFontSize(F)V
    .locals 1

    .line 516
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->messageView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    return-void
.end method

.method public setMessageGravity(I)V
    .locals 1

    .line 339
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->messageView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    return-void
.end method

.method public setShouldFinishActivityAfterAutoClose(Z)V
    .locals 0

    .line 344
    iput-boolean p1, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->shouldFinishActivityAfterAutoClose:Z

    return-void
.end method

.method public setSubmessage(Ljava/lang/String;)V
    .locals 1

    const/4 v0, -0x1

    .line 354
    invoke-virtual {p0, p1, v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setSubmessage(Ljava/lang/String;I)V

    return-void
.end method

.method public setSubmessage(Ljava/lang/String;I)V
    .locals 1

    if-eqz p1, :cond_1

    .line 366
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->submessageView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-lez p2, :cond_0

    .line 368
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->submessageView:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 370
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->submessageView:Landroid/widget/TextView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 372
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->submessageView:Landroid/widget/TextView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public setSubmessageColorAndSize(II)V
    .locals 1

    .line 378
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->submessageView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 379
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->submessageView:Landroid/widget/TextView;

    int-to-float p2, p2

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    return-void
.end method

.method public setSubmessageExtra(Landroid/text/Spanned;)V
    .locals 2

    const v0, 0x7f0803ee

    .line 384
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz p1, :cond_0

    .line 386
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    const v1, 0x3fb33333    # 1.4f

    .line 387
    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/4 p1, 0x0

    .line 388
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 390
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public setSubmessageExtra(Ljava/lang/String;)V
    .locals 1

    const v0, 0x7f0803ee

    .line 396
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz p1, :cond_0

    .line 398
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    .line 399
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 401
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public setSubmessageGravity(I)V
    .locals 1

    .line 407
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->submessageView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    return-void
.end method

.method public setSubmessageVisibilitySwitchable(I)V
    .locals 1

    .line 412
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->submessageView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 413
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->messageView:Landroid/widget/TextView;

    new-instance v0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog$3;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog$3;-><init>(Lde/telekom/epub/ui/dialog/TelekomAlertDialog;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

.method public setTitle(I)V
    .locals 1

    .line 446
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setTitle(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setTitle(Ljava/lang/CharSequence;)V
    .locals 3

    const v0, 0x7f0803ef

    .line 431
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f0803f0

    .line 432
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz p1, :cond_0

    const/4 v2, 0x0

    .line 434
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 435
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 436
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 438
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 439
    invoke-virtual {v1, p1}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public show()V
    .locals 4

    .line 455
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 456
    invoke-super {p0}, Landroid/app/AlertDialog;->show()V

    .line 457
    iget-boolean v0, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->isAutoCloseEnabled:Z

    if-eqz v0, :cond_0

    .line 458
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    .line 459
    new-instance v1, Lde/telekom/epub/ui/dialog/TelekomAlertDialog$4;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog$4;-><init>(Lde/telekom/epub/ui/dialog/TelekomAlertDialog;)V

    iget-wide v2, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->timeToShow:J

    invoke-virtual {v0, v1, v2, v3}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    :cond_0
    return-void
.end method

.method public showCheckboxArea(Ljava/lang/String;Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
    .locals 4

    const v0, 0x7f0803e0

    .line 477
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    const v1, 0x7f0803df

    .line 478
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    const v2, 0x7f0803e1

    .line 479
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const v3, 0x7f0803e2

    .line 480
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 482
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 483
    new-instance p1, Lde/telekom/epub/ui/dialog/TelekomAlertDialog$5;

    invoke-direct {p1, p0, v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog$5;-><init>(Lde/telekom/epub/ui/dialog/TelekomAlertDialog;Landroid/widget/CheckBox;)V

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    if-eqz p2, :cond_0

    .line 491
    invoke-virtual {v0, p2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    :cond_0
    const/4 p1, 0x0

    .line 493
    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 494
    invoke-virtual {v3, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public showCornerCloseButton(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 505
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->closeButton:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 507
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->closeButton:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method
