.class public Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;
.super Lde/telekom/epub/ui/dialog/TelekomReaderDialog;
.source "DictionaryUpdatesAvailableDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$OnResumeIfCanceledListener;,
        Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$OkButtonCLickListener;,
        Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$CloseDialogButtonClickListener;
    }
.end annotation


# instance fields
.field private cbDontBotherMeAgain:Landroid/widget/CheckBox;

.field private final dictionariesThatCouldUpdated:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDictionaryInfo;",
            ">;"
        }
    .end annotation
.end field

.field private laterButton:Landroid/widget/Button;

.field private final onResumeIfCanceledListener:Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$OnResumeIfCanceledListener;

.field private final parentActivity:Landroid/app/Activity;

.field private shouldOpenWiktionaries:Z

.field private final startFromSoftwareUpdateCheck:Z


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDictionaryInfo;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 101
    invoke-direct {p0, p1, p2, v0}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;-><init>(Landroid/app/Activity;Ljava/util/List;Z)V

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Ljava/util/List;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDictionaryInfo;",
            ">;Z)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 118
    invoke-direct {p0, p1, p2, p3, v0}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;-><init>(Landroid/app/Activity;Ljava/util/List;ZLde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$OnResumeIfCanceledListener;)V

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Ljava/util/List;ZLde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$OnResumeIfCanceledListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDictionaryInfo;",
            ">;Z",
            "Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$OnResumeIfCanceledListener;",
            ")V"
        }
    .end annotation

    const v0, 0x7f0f01a0

    .line 138
    invoke-direct {p0, p1, v0}, Lde/telekom/epub/ui/dialog/TelekomReaderDialog;-><init>(Landroid/content/Context;I)V

    const/4 v0, 0x0

    .line 88
    iput-boolean v0, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->shouldOpenWiktionaries:Z

    .line 139
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->parentActivity:Landroid/app/Activity;

    .line 140
    iput-object p2, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->dictionariesThatCouldUpdated:Ljava/util/List;

    .line 141
    iput-boolean p3, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->startFromSoftwareUpdateCheck:Z

    .line 142
    iput-object p4, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->onResumeIfCanceledListener:Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$OnResumeIfCanceledListener;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;)Landroid/widget/Button;
    .locals 0

    .line 30
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->laterButton:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->writeDontBotherMeAgain()V

    return-void
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;)Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$OnResumeIfCanceledListener;
    .locals 0

    .line 30
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->onResumeIfCanceledListener:Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$OnResumeIfCanceledListener;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;)Ljava/util/List;
    .locals 0

    .line 30
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->dictionariesThatCouldUpdated:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;)Landroid/app/Activity;
    .locals 0

    .line 30
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->parentActivity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;)Z
    .locals 0

    .line 30
    iget-boolean p0, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->shouldOpenWiktionaries:Z

    return p0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;)Landroid/widget/CheckBox;
    .locals 0

    .line 30
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->cbDontBotherMeAgain:Landroid/widget/CheckBox;

    return-object p0
.end method

.method private getMessageFormatString()Ljava/lang/String;
    .locals 2

    .line 148
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->dictionariesThatCouldUpdated:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 149
    iget-boolean v0, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->startFromSoftwareUpdateCheck:Z

    if-eqz v0, :cond_0

    .line 150
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->parentActivity:Landroid/app/Activity;

    const v1, 0x7f0e0197

    .line 151
    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 154
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->parentActivity:Landroid/app/Activity;

    const v1, 0x7f0e0196

    .line 155
    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 158
    :cond_1
    iget-boolean v0, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->startFromSoftwareUpdateCheck:Z

    if-eqz v0, :cond_2

    .line 159
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->parentActivity:Landroid/app/Activity;

    const v1, 0x7f0e0195

    .line 160
    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 162
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->parentActivity:Landroid/app/Activity;

    const v1, 0x7f0e0194

    .line 163
    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getOkButtonText()Ljava/lang/String;
    .locals 2

    .line 170
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->dictionariesThatCouldUpdated:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 171
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->parentActivity:Landroid/app/Activity;

    const v1, 0x7f0e0198

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 173
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->parentActivity:Landroid/app/Activity;

    const v1, 0x7f0e008f

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getTitle()Ljava/lang/String;
    .locals 2

    .line 179
    iget-boolean v0, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->startFromSoftwareUpdateCheck:Z

    if-eqz v0, :cond_0

    .line 180
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->parentActivity:Landroid/app/Activity;

    const v1, 0x7f0e0496

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 182
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->dictionariesThatCouldUpdated:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 183
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->parentActivity:Landroid/app/Activity;

    const v1, 0x7f0e019a

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 185
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->parentActivity:Landroid/app/Activity;

    const v1, 0x7f0e0199

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private writeDontBotherMeAgain()V
    .locals 3

    .line 267
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->cbDontBotherMeAgain:Landroid/widget/CheckBox;

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 268
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->dictionariesThatCouldUpdated:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    const/4 v2, 0x0

    .line 269
    invoke-virtual {v1, v2}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setShouldShowUpdateDialog(Z)V

    const/4 v2, 0x1

    .line 270
    invoke-static {v1, v2}, Lde/telekom/epub/business/DataFacade;->updateInfoForDownloadedDictionary(Lde/telekom/epub/business/beans/BeanDictionaryInfo;Z)V

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 11

    .line 195
    invoke-super {p0, p1}, Lde/telekom/epub/ui/dialog/TelekomReaderDialog;->onCreate(Landroid/os/Bundle;)V

    .line 197
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->dictionariesThatCouldUpdated:Ljava/util/List;

    if-eqz p1, :cond_0

    .line 198
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    :goto_0
    if-gtz p1, :cond_2

    .line 201
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->dismiss()V

    .line 202
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->onResumeIfCanceledListener:Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$OnResumeIfCanceledListener;

    if-eqz p1, :cond_1

    .line 203
    invoke-interface {p1}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$OnResumeIfCanceledListener;->dialogIsDismissedByCanceled()V

    :cond_1
    return-void

    :cond_2
    const/4 v0, 0x1

    .line 207
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->requestWindowFeature(I)Z

    const v1, 0x7f0b007e

    .line 208
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->setContentView(I)V

    const v1, 0x7f080271

    .line 210
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const v2, 0x7f08026f

    .line 211
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const v3, 0x7f08026e

    .line 212
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    const v4, 0x7f08026a

    .line 213
    invoke-virtual {p0, v4}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    iput-object v4, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->laterButton:Landroid/widget/Button;

    const v4, 0x7f08026b

    .line 214
    invoke-virtual {p0, v4}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    const v5, 0x7f08026c

    .line 215
    invoke-virtual {p0, v5}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/CheckBox;

    iput-object v5, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->cbDontBotherMeAgain:Landroid/widget/CheckBox;

    const v5, 0x7f08026d

    .line 216
    invoke-virtual {p0, v5}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->findViewById(I)Landroid/view/View;

    move-result-object v5

    new-instance v6, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$1;

    invoke-direct {v6, p0}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$1;-><init>(Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;)V

    invoke-virtual {v5, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v5, 0x7f080270

    .line 223
    invoke-virtual {p0, v5}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->findViewById(I)Landroid/view/View;

    move-result-object v5

    iget-boolean v6, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->startFromSoftwareUpdateCheck:Z

    const/4 v7, 0x0

    if-eqz v6, :cond_3

    const/4 v6, 0x0

    goto :goto_1

    :cond_3
    const/16 v6, 0x8

    .line 224
    :goto_1
    invoke-virtual {v5, v6}, Landroid/view/View;->setVisibility(I)V

    .line 226
    new-instance v5, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$CloseDialogButtonClickListener;

    const/4 v6, 0x0

    invoke-direct {v5, p0, v6}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$CloseDialogButtonClickListener;-><init>(Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$1;)V

    .line 227
    iget-object v8, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->laterButton:Landroid/widget/Button;

    invoke-virtual {v8, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 228
    invoke-virtual {v3, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 230
    new-instance v3, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$OkButtonCLickListener;

    invoke-direct {v3, p0, v6}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$OkButtonCLickListener;-><init>(Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$1;)V

    invoke-virtual {v4, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 232
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->getTitle()Ljava/lang/String;

    move-result-object v3

    .line 233
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 235
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->getMessageFormatString()Ljava/lang/String;

    move-result-object v1

    .line 239
    iget-object v3, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->dictionariesThatCouldUpdated:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const-string v5, ""

    const/4 v6, 0x0

    :cond_4
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    add-int/2addr v6, v0

    .line 241
    iget-object v9, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->parentActivity:Landroid/app/Activity;

    invoke-virtual {v8}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLanguageOne()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getLanguageName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 242
    invoke-virtual {v8}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLanguageTwo()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_5

    invoke-virtual {v8}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLanguageTwo()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-lez v10, :cond_5

    .line 244
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " - "

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->parentActivity:Landroid/app/Activity;

    .line 245
    invoke-virtual {v8}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLanguageTwo()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getLanguageName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_3

    .line 247
    :cond_5
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 248
    iput-boolean v0, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->shouldOpenWiktionaries:Z

    :goto_3
    if-ge v6, p1, :cond_4

    .line 251
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", "

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_2

    :cond_6
    new-array p1, v0, [Ljava/lang/Object;

    aput-object v5, p1, v7

    .line 255
    invoke-static {v1, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 256
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 258
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->parentActivity:Landroid/app/Activity;

    const v0, 0x7f0e0192

    invoke-virtual {p1, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 259
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->laterButton:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 261
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->getOkButtonText()Ljava/lang/String;

    move-result-object p1

    .line 262
    invoke-virtual {v4, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
