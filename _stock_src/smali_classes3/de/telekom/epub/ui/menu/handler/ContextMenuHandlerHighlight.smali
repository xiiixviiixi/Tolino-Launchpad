.class public Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;
.super Ljava/lang/Object;
.source "ContextMenuHandlerHighlight.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$OnHightlightChangeListener;,
        Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$InputWatcher;,
        Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$HighlightButtonListener;
    }
.end annotation


# instance fields
.field private addNote:Z

.field private cancleButton:Landroid/widget/Button;

.field private changeListener:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$OnHightlightChangeListener;

.field private closeButton:Landroid/view/View;

.field private commentInput:Landroid/widget/EditText;

.field private commentText:Ljava/lang/String;

.field private final context:Landroid/content/Context;

.field private final contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

.field private final ctxMenuControllerHighlight:Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;

.field private highlightView:Landroid/view/View;

.field private initialized:Z

.field private final rootView:Landroid/view/View;

.field private saveButton:Landroid/widget/Button;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;Landroid/view/View;)V
    .locals 2

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 88
    iput-boolean v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->initialized:Z

    const-string v1, ""

    .line 93
    iput-object v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->commentText:Ljava/lang/String;

    .line 94
    iput-boolean v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->addNote:Z

    .line 108
    iput-object p4, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->rootView:Landroid/view/View;

    .line 109
    iput-object p2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    .line 110
    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->context:Landroid/content/Context;

    .line 111
    iput-object p3, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->ctxMenuControllerHighlight:Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;)Landroid/widget/Button;
    .locals 0

    .line 26
    iget-object p0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->saveButton:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;)Landroid/widget/EditText;
    .locals 0

    .line 26
    iget-object p0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->commentInput:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;Ljava/lang/String;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->saveHighlightComment(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;)Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$OnHightlightChangeListener;
    .locals 0

    .line 26
    iget-object p0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->changeListener:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$OnHightlightChangeListener;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;)Landroid/widget/Button;
    .locals 0

    .line 26
    iget-object p0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->cancleButton:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;)Landroid/view/View;
    .locals 0

    .line 26
    iget-object p0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->closeButton:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;)Z
    .locals 0

    .line 26
    iget-boolean p0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->addNote:Z

    return p0
.end method

.method private clearHighlightArea()V
    .locals 2

    .line 116
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->commentInput:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 117
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->saveButton:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method

.method private initContent()V
    .locals 2

    .line 145
    iget-boolean v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->initialized:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 146
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->commentInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 147
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->saveButton:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    goto :goto_0

    .line 149
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->saveButton:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    :goto_0
    return-void

    .line 153
    :cond_1
    iput-boolean v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->initialized:Z

    .line 154
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->rootView:Landroid/view/View;

    const v1, 0x7f0806ec

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->highlightView:Landroid/view/View;

    .line 156
    invoke-direct {p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->initHighlightArea()V

    return-void
.end method

.method private initHighlightArea()V
    .locals 3

    .line 170
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->highlightView:Landroid/view/View;

    const v1, 0x7f0806ee

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->commentInput:Landroid/widget/EditText;

    .line 171
    new-instance v1, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$InputWatcher;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$InputWatcher;-><init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$1;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 173
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->highlightView:Landroid/view/View;

    const v1, 0x7f0806f0

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->saveButton:Landroid/widget/Button;

    .line 174
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->highlightView:Landroid/view/View;

    const v1, 0x7f0806ed

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->cancleButton:Landroid/widget/Button;

    .line 175
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->highlightView:Landroid/view/View;

    const v1, 0x7f0806ef

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->closeButton:Landroid/view/View;

    .line 177
    new-instance v0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$HighlightButtonListener;

    invoke-direct {v0, p0, v2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$HighlightButtonListener;-><init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$1;)V

    .line 178
    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->saveButton:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 179
    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->cancleButton:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 180
    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->closeButton:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 182
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->saveButton:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method

.method private saveHighlightComment(Ljava/lang/String;)V
    .locals 2

    .line 192
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->ctxMenuControllerHighlight:Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;

    if-eqz v0, :cond_1

    .line 193
    sget-object v0, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->YELLOW:Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->getId()I

    move-result v0

    if-eqz p1, :cond_0

    .line 194
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    .line 195
    sget-object v0, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->MAGENTA:Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->getId()I

    move-result v0

    .line 197
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->ctxMenuControllerHighlight:Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;

    invoke-virtual {v1, p1, v0}, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->saveHighlight(Ljava/lang/String;I)V

    .line 199
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    if-eqz p1, :cond_2

    .line 200
    invoke-virtual {p1}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->hideContextMenu()Z

    :cond_2
    return-void
.end method

.method private updateInputFieldValuesToDefault()V
    .locals 2

    .line 245
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->commentInput:Landroid/widget/EditText;

    if-eqz v0, :cond_0

    .line 246
    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->commentText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public hideMenu(ZZ)V
    .locals 2

    .line 122
    iget-boolean v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->initialized:Z

    if-nez v0, :cond_0

    return-void

    .line 125
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->handleStatusbarIsShowing(Z)V

    .line 126
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->highlightView:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    if-eqz p1, :cond_1

    .line 128
    invoke-direct {p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->clearHighlightArea()V

    goto :goto_0

    .line 130
    :cond_1
    invoke-direct {p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->updateInputFieldValuesToDefault()V

    :goto_0
    if-eqz p2, :cond_2

    .line 134
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->ctxMenuControllerHighlight:Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;

    invoke-virtual {p1}, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->deleteCurrentSelection()V

    .line 138
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->commentInput:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->clearFocus()V

    .line 139
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->context:Landroid/content/Context;

    const-string p2, "input_method"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    .line 140
    iget-object p2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->commentInput:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object p2

    const/4 v0, 0x2

    invoke-virtual {p1, p2, v0}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    return-void
.end method

.method public isEditNoteScreenShown()Z
    .locals 1

    .line 162
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->highlightView:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 163
    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public makeOnlyHighlight()V
    .locals 1

    const/4 v0, 0x0

    .line 187
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->saveHighlightComment(Ljava/lang/String;)V

    return-void
.end method

.method public setChangeListener(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$OnHightlightChangeListener;)V
    .locals 0

    .line 206
    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->changeListener:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight$OnHightlightChangeListener;

    return-void
.end method

.method public setFieldsForEdit(Lde/telekom/epub/business/beans/BeanComment;)V
    .locals 2

    .line 217
    invoke-direct {p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->initContent()V

    .line 218
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanComment;->getMarkerComment()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->commentText:Ljava/lang/String;

    .line 219
    invoke-direct {p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->updateInputFieldValuesToDefault()V

    .line 220
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->commentText:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 223
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->saveButton:Landroid/widget/Button;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    goto :goto_1

    .line 221
    :cond_1
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->saveButton:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 225
    :goto_1
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->ctxMenuControllerHighlight:Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->changeStateToEdit(Lde/telekom/epub/business/beans/BeanComment;)V

    return-void
.end method

.method public showMenu(ZZ)V
    .locals 1

    .line 230
    iput-boolean p2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->addNote:Z

    .line 231
    iget-object p2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->handleStatusbarIsShowing(Z)V

    .line 232
    invoke-direct {p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->initContent()V

    .line 233
    iget-object p2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->highlightView:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    if-nez p1, :cond_0

    .line 235
    invoke-direct {p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->clearHighlightArea()V

    .line 237
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->commentInput:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    .line 238
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->commentInput:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-interface {p2}, Landroid/text/Editable;->length()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setSelection(I)V

    .line 239
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->context:Landroid/content/Context;

    const-string p2, "input_method"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    .line 240
    iget-object p2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->commentInput:Landroid/widget/EditText;

    invoke-virtual {p1, p2, v0}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    return-void
.end method
