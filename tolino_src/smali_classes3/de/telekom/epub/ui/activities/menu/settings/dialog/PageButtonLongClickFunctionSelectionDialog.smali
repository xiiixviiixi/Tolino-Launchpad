.class public Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;
.super Landroid/app/Dialog;
.source "PageButtonLongClickFunctionSelectionDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog$PageButtonLongClickFunctionSelectionListener;
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private functions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private isUpperButton:Z

.field private listener:Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog$PageButtonLongClickFunctionSelectionListener;

.field private sortedFunctionNames:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog$PageButtonLongClickFunctionSelectionListener;Ljava/util/Map;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog$PageButtonLongClickFunctionSelectionListener;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;Z)V"
        }
    .end annotation

    const v0, 0x7f0f01a0

    .line 39
    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 40
    iput-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->listener:Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog$PageButtonLongClickFunctionSelectionListener;

    .line 41
    iput-object p3, p0, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->functions:Ljava/util/Map;

    .line 42
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->context:Landroid/content/Context;

    .line 43
    iput-boolean p4, p0, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->isUpperButton:Z

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;)Landroid/content/Context;
    .locals 0

    .line 26
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;)Ljava/util/Map;
    .locals 0

    .line 26
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->functions:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;)Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog$PageButtonLongClickFunctionSelectionListener;
    .locals 0

    .line 26
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->listener:Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog$PageButtonLongClickFunctionSelectionListener;

    return-object p0
.end method

.method private initSelectionView()V
    .locals 9

    const v0, 0x7f080422

    .line 84
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioGroup;

    const v1, 0x7f0805c1

    .line 87
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomRadioButton;

    const v2, 0x7f0805c2

    .line 88
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/views/TelekomRadioButton;

    const v3, 0x7f0805c3

    .line 89
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/views/TelekomRadioButton;

    const v4, 0x7f0805c4

    .line 90
    invoke-virtual {p0, v4}, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/ui/views/TelekomRadioButton;

    .line 91
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->getSortedFunctionNames()Ljava/util/List;

    move-result-object v5

    const/4 v6, 0x0

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v1, v5}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setText(Ljava/lang/CharSequence;)V

    .line 92
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->getSortedFunctionNames()Ljava/util/List;

    move-result-object v5

    const/4 v6, 0x1

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v2, v5}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setText(Ljava/lang/CharSequence;)V

    .line 93
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->getSortedFunctionNames()Ljava/util/List;

    move-result-object v5

    const/4 v7, 0x2

    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v3, v5}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setText(Ljava/lang/CharSequence;)V

    .line 94
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->getSortedFunctionNames()Ljava/util/List;

    move-result-object v5

    const/4 v7, 0x3

    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v4, v5}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setText(Ljava/lang/CharSequence;)V

    .line 96
    iget-boolean v5, p0, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->isUpperButton:Z

    if-eqz v5, :cond_0

    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v5

    invoke-virtual {v5}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefUpperPagingButtonFunction()I

    move-result v5

    goto :goto_0

    :cond_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v5

    invoke-virtual {v5}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefLowerPagingButtonFunction()I

    move-result v5

    .line 97
    :goto_0
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v7

    iget-object v8, p0, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->context:Landroid/content/Context;

    invoke-virtual {v7, v5, v8}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getHotKeyFunctionNameById(ILandroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    .line 98
    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->getText()Ljava/lang/CharSequence;

    move-result-object v7

    if-ne v5, v7, :cond_1

    .line 99
    invoke-virtual {v1, v6}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setChecked(Z)V

    goto :goto_1

    .line 100
    :cond_1
    invoke-virtual {v2}, Lde/telekom/epub/ui/views/TelekomRadioButton;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    if-ne v5, v1, :cond_2

    .line 101
    invoke-virtual {v2, v6}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setChecked(Z)V

    goto :goto_1

    .line 102
    :cond_2
    invoke-virtual {v3}, Lde/telekom/epub/ui/views/TelekomRadioButton;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    if-ne v5, v1, :cond_3

    .line 103
    invoke-virtual {v3, v6}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setChecked(Z)V

    goto :goto_1

    .line 104
    :cond_3
    invoke-virtual {v4}, Lde/telekom/epub/ui/views/TelekomRadioButton;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    if-ne v5, v1, :cond_4

    .line 105
    invoke-virtual {v4, v6}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setChecked(Z)V

    :cond_4
    :goto_1
    const v1, 0x7f0805c5

    .line 108
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog$2;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog$2;-><init>(Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;Landroid/widget/RadioGroup;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 118
    new-instance v0, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog$3;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog$3;-><init>(Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;)V

    const v1, 0x7f0805c6

    .line 124
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0805c7

    .line 125
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initTitle()V
    .locals 4

    .line 58
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsInvertedPageButtonsEnabled()Z

    move-result v0

    const v1, 0x7f0e0549

    const v2, 0x7f0e054a

    const v3, 0x7f080286

    if-eqz v0, :cond_1

    .line 59
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    iget-boolean v3, p0, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->isUpperButton:Z

    if-eqz v3, :cond_0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->context:Landroid/content/Context;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->context:Landroid/content/Context;

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 61
    :cond_1
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    iget-boolean v3, p0, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->isUpperButton:Z

    if-eqz v3, :cond_2

    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->context:Landroid/content/Context;

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_2
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->context:Landroid/content/Context;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    :goto_1
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    :goto_2
    return-void
.end method


# virtual methods
.method public getSortedFunctionNames()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 66
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->sortedFunctionNames:Ljava/util/List;

    if-nez v0, :cond_0

    .line 67
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->functions:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->sortedFunctionNames:Ljava/util/List;

    .line 68
    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog$1;-><init>(Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 80
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->sortedFunctionNames:Ljava/util/List;

    return-object v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 51
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b008a

    .line 52
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->setContentView(I)V

    .line 53
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->initTitle()V

    .line 54
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->initSelectionView()V

    return-void
.end method
