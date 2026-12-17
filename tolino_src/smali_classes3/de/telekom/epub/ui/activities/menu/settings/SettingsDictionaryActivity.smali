.class public Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "SettingsDictionaryActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener;,
        Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryServiceListener;,
        Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryMenuButtonClickListener;
    }
.end annotation


# static fields
.field private static final REQUEST_DOWNLOAD_DICTIONARY:I = 0x1

.field private static numberOfListElements:I


# instance fields
.field private controllerAppSetupFromDictionary:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

.field private dictionaries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDictionaryInfo;",
            ">;"
        }
    .end annotation
.end field

.field private dictionariesPagingView:Lde/telekom/epub/ui/views/PagingView;

.field private dictionariesPagingViewArea:Landroid/widget/RelativeLayout;

.field private dictionaryEmtpyView:Landroid/widget/LinearLayout;

.field private dictionaryHandler:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

.field private dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

.field private isWordbookTabShown:Z

.field private menuButtonBack:Landroid/view/View;

.field private menuButtonDelete:Landroid/view/View;

.field private resumeDictionaryLookupAfterDownload:Z

.field private selectedDictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

.field private tabDictionaryTextView:Lde/telekom/epub/ui/views/TelekomTextView;

.field private tabWordbookTextView:Lde/telekom/epub/ui/views/TelekomTextView;

.field private titleTextView:Landroid/widget/TextView;

.field private translationDictionaryAdapter:Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

.field private wordbookDictionaryAdapter:Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

.field private wordbookEmtpyView:Landroid/widget/LinearLayout;

.field private wordbooks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDictionaryInfo;",
            ">;"
        }
    .end annotation
.end field

.field private wordbooksPagingView:Lde/telekom/epub/ui/views/PagingView;

.field private wordbooksPagingViewArea:Landroid/widget/RelativeLayout;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 135
    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->controllerAppSetupFromDictionary:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    const/4 v1, 0x1

    .line 148
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->isWordbookTabShown:Z

    const/4 v1, 0x0

    .line 150
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->resumeDictionaryLookupAfterDownload:Z

    .line 151
    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->selectedDictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    .line 155
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->wordbooks:Ljava/util/List;

    .line 156
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->dictionaries:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Landroid/view/View;
    .locals 0

    .line 47
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->menuButtonBack:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Z
    .locals 0

    .line 47
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->resumeDictionaryLookupAfterDownload:Z

    return p0
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Ljava/util/List;
    .locals 0

    .line 47
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->dictionaries:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$1002(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 47
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->dictionaries:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;
    .locals 0

    .line 47
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->wordbookDictionaryAdapter:Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

    return-object p0
.end method

.method static synthetic access$1102(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;)Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;
    .locals 0

    .line 47
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->wordbookDictionaryAdapter:Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

    return-object p1
.end method

.method static synthetic access$1200()I
    .locals 1

    .line 47
    sget v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->numberOfListElements:I

    return v0
.end method

.method static synthetic access$1300(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;
    .locals 0

    .line 47
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->translationDictionaryAdapter:Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

    return-object p0
.end method

.method static synthetic access$1302(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;)Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;
    .locals 0

    .line 47
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->translationDictionaryAdapter:Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

    return-object p1
.end method

.method static synthetic access$1400(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Lde/telekom/epub/ui/views/PagingView;
    .locals 0

    .line 47
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->wordbooksPagingView:Lde/telekom/epub/ui/views/PagingView;

    return-object p0
.end method

.method static synthetic access$1500(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Lde/telekom/epub/ui/views/PagingView;
    .locals 0

    .line 47
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->dictionariesPagingView:Lde/telekom/epub/ui/views/PagingView;

    return-object p0
.end method

.method static synthetic access$1600(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 47
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->wordbookEmtpyView:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$1700(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 47
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->dictionaryEmtpyView:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$1800(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)V
    .locals 0

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->initDeleteButton()V

    return-void
.end method

.method static synthetic access$1900(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;Lde/telekom/epub/business/beans/BeanDictionaryInfo;Z)V
    .locals 0

    .line 47
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->handleDictionaryClick(Lde/telekom/epub/business/beans/BeanDictionaryInfo;Z)V

    return-void
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Landroid/view/View;
    .locals 0

    .line 47
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->menuButtonDelete:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$2000(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Z
    .locals 0

    .line 47
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->isWordbookTabShown:Z

    return p0
.end method

.method static synthetic access$2002(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;Z)Z
    .locals 0

    .line 47
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->isWordbookTabShown:Z

    return p1
.end method

.method static synthetic access$2100(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;Z)V
    .locals 0

    .line 47
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->selectTab(Z)V

    return-void
.end method

.method static synthetic access$2400(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Lde/telekom/epub/business/beans/BeanDictionaryInfo;
    .locals 0

    .line 47
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->selectedDictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    return-object p0
.end method

.method static synthetic access$2500(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;Lde/telekom/epub/business/beans/BeanDictionaryInfo;)V
    .locals 0

    .line 47
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->downloadDictionary(Lde/telekom/epub/business/beans/BeanDictionaryInfo;)V

    return-void
.end method

.method static synthetic access$2600(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;Lde/telekom/epub/business/beans/BeanDictionaryInfo;Z)V
    .locals 0

    .line 47
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->showDictionary(Lde/telekom/epub/business/beans/BeanDictionaryInfo;Z)V

    return-void
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)V
    .locals 0

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->initCommonViews()V

    return-void
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)V
    .locals 0

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->syncDictionaries()V

    return-void
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Lde/telekom/epub/ui/controller/ControllerApplicationSetup;
    .locals 0

    .line 47
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->controllerAppSetupFromDictionary:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    return-object p0
.end method

.method static synthetic access$502(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;Lde/telekom/epub/ui/controller/ControllerApplicationSetup;)Lde/telekom/epub/ui/controller/ControllerApplicationSetup;
    .locals 0

    .line 47
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->controllerAppSetupFromDictionary:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    return-object p1
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;ZLde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;)Z
    .locals 0

    .line 47
    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->alertOptionalUpdateIfAvailable(ZLde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;Landroid/content/DialogInterface$OnClickListener;)V
    .locals 0

    .line 47
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->showNoResellerConfigurationLoadedDialog(Landroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Lde/telekom/epub/ui/menu/handler/DictionaryManager;
    .locals 0

    .line 47
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    return-object p0
.end method

.method static synthetic access$802(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;Lde/telekom/epub/ui/menu/handler/DictionaryManager;)Lde/telekom/epub/ui/menu/handler/DictionaryManager;
    .locals 0

    .line 47
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    return-object p1
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Ljava/util/List;
    .locals 0

    .line 47
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->wordbooks:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$902(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 47
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->wordbooks:Ljava/util/List;

    return-object p1
.end method

.method private alignTitle(Landroid/widget/TextView;Z)V
    .locals 0

    if-eqz p2, :cond_0

    const/16 p2, 0x11

    .line 242
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    goto :goto_0

    :cond_0
    const/16 p2, 0x13

    .line 244
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    :goto_0
    return-void
.end method

.method private downloadDictionary(Lde/telekom/epub/business/beans/BeanDictionaryInfo;)V
    .locals 2

    .line 162
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "de.telekom.epub.intent.EXTRA_DICTIONARY_THAT_SHOULD_BE_DOWNLOADED"

    .line 163
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    const/4 p1, 0x1

    .line 164
    invoke-virtual {p0, v0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private findDictionaryTabViews()V
    .locals 2

    const v0, 0x7f0805ac

    .line 178
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->tabWordbookTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    const v0, 0x7f0805ab

    .line 179
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->tabDictionaryTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    const v0, 0x7f0805a9

    .line 181
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->wordbooksPagingViewArea:Landroid/widget/RelativeLayout;

    const v1, 0x7f0800e6

    .line 182
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/PagingView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->wordbooksPagingView:Lde/telekom/epub/ui/views/PagingView;

    const v0, 0x7f0805a8

    .line 183
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->dictionariesPagingViewArea:Landroid/widget/RelativeLayout;

    .line 184
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/PagingView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->dictionariesPagingView:Lde/telekom/epub/ui/views/PagingView;

    return-void
.end method

.method private findMainMenuViews()V
    .locals 1

    const v0, 0x7f0805a5

    .line 190
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->menuButtonBack:Landroid/view/View;

    const v0, 0x7f0805a7

    .line 191
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->titleTextView:Landroid/widget/TextView;

    const v0, 0x7f0805a6

    .line 192
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->menuButtonDelete:Landroid/view/View;

    return-void
.end method

.method private findViews()V
    .locals 0

    .line 197
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->findMainMenuViews()V

    .line 198
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->findDictionaryTabViews()V

    return-void
.end method

.method private handleDictionaryClick(Lde/telekom/epub/business/beans/BeanDictionaryInfo;Z)V
    .locals 1

    .line 212
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isLocal()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 213
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isUpdateAvailable()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 214
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->selectedDictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    const/high16 p1, 0x8000000

    .line 215
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->showDialog(I)V

    goto :goto_0

    .line 217
    :cond_0
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->showDictionary(Lde/telekom/epub/business/beans/BeanDictionaryInfo;Z)V

    goto :goto_0

    .line 220
    :cond_1
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->downloadDictionary(Lde/telekom/epub/business/beans/BeanDictionaryInfo;)V

    :goto_0
    return-void
.end method

.method private handleIntent(Landroid/content/Intent;)V
    .locals 2

    .line 226
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ACTION_DOWNLOAD_MISSING_DICTIONARY"

    .line 227
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 228
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->resumeDictionaryLookupAfterDownload:Z

    :cond_0
    const-string v0, "de.telekom.epub.intent.EXTRA_SHOW_WORDBOOK_DICTIONARIES"

    .line 230
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->isWordbookTabShown:Z

    return-void
.end method

.method private initCommonViews()V
    .locals 0

    .line 235
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->initMainMenuViews()V

    .line 236
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->initDictionaryTabs()V

    return-void
.end method

.method private initDeleteButton()V
    .locals 2

    .line 250
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    invoke-virtual {v0}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getAllOfflineDictionaries()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 251
    invoke-static {v0}, Lde/telekom/epub/application/Globals;->isHotelMode(Z)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 255
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->menuButtonDelete:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 256
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->titleTextView:Landroid/widget/TextView;

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->alignTitle(Landroid/widget/TextView;Z)V

    goto :goto_1

    .line 252
    :cond_1
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->menuButtonDelete:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 253
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->titleTextView:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->alignTitle(Landroid/widget/TextView;Z)V

    :goto_1
    return-void
.end method

.method private initDictionaryPagingViews()V
    .locals 2

    .line 262
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 263
    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->showProgressDialog(ZZ)V

    .line 265
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 319
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private initDictionaryTabs()V
    .locals 3

    .line 327
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->initDictionaryPagingViews()V

    .line 330
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isMagnModeEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    const v0, 0x7f0e04f5

    .line 331
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f0e04f4

    .line 332
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 333
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->tabWordbookTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 334
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->tabDictionaryTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 336
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->tabWordbookTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$2;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 344
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->tabDictionaryTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$3;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 352
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->isWordbookTabShown:Z

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->selectTab(Z)V

    return-void
.end method

.method private initEmptyViews()V
    .locals 7

    .line 357
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b011f

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->wordbookEmtpyView:Landroid/widget/LinearLayout;

    .line 360
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object v0

    const v3, 0x7f0e0501

    .line 361
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "${PRODUCT_NAME}"

    invoke-virtual {v3, v4, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 363
    iget-object v3, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->wordbookEmtpyView:Landroid/widget/LinearLayout;

    const v4, 0x7f0805b0

    .line 364
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 365
    invoke-virtual {v3, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 367
    iget-object v3, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->wordbookEmtpyView:Landroid/widget/LinearLayout;

    const v5, 0x7f0805af

    .line 368
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    .line 369
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v6

    invoke-virtual {v6, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->dictionaryEmtpyView:Landroid/widget/LinearLayout;

    .line 372
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 373
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 374
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->dictionaryEmtpyView:Landroid/widget/LinearLayout;

    .line 375
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    const/4 v1, 0x0

    .line 376
    invoke-static {v1}, Lde/telekom/epub/application/Globals;->isHotelMode(Z)Z

    move-result v1

    if-nez v1, :cond_0

    .line 377
    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener;

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;)V

    .line 378
    invoke-virtual {v3, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 379
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    .line 381
    invoke-virtual {v3, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 382
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method private initMainMenuViews()V
    .locals 3

    .line 388
    new-instance v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryMenuButtonClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryMenuButtonClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;)V

    .line 389
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->menuButtonBack:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 390
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->menuButtonBack:Landroid/view/View;

    const v2, 0x7f060108

    invoke-static {p0, v1, v2}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    .line 391
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->menuButtonDelete:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private selectTab(Z)V
    .locals 3

    const/16 v0, 0x8

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    .line 537
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->tabDictionaryTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {p1, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setSelected(Z)V

    .line 538
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->tabWordbookTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setSelected(Z)V

    .line 539
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->dictionariesPagingViewArea:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 540
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->wordbooksPagingViewArea:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    goto :goto_0

    .line 542
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->tabDictionaryTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setSelected(Z)V

    .line 543
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->tabWordbookTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {p1, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setSelected(Z)V

    .line 544
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->dictionariesPagingViewArea:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 545
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->wordbooksPagingViewArea:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method private showDictionary(Lde/telekom/epub/business/beans/BeanDictionaryInfo;Z)V
    .locals 2

    .line 551
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->dictionaryHandler:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    if-nez v0, :cond_0

    .line 552
    new-instance v0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    .line 553
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->getRootViewId()I

    move-result v1

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;-><init>(Landroid/app/Activity;Landroid/view/View;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->dictionaryHandler:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    .line 555
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->dictionaryHandler:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    invoke-virtual {v0, p1, v1, p2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->openDictionary(Lde/telekom/epub/business/beans/BeanDictionaryInfo;Lde/telekom/epub/ui/menu/handler/DictionaryManager;Z)V

    return-void
.end method

.method private syncDictionaries()V
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 560
    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->showProgressDialog(ZZ)V

    .line 561
    new-instance v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryServiceListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$DictionaryServiceListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;)V

    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->getDictionaryList(Lde/telekom/epub/business/listener/BusinessServiceListener;)V

    return-void
.end method


# virtual methods
.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f0805aa

    return v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    .line 170
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/BaseActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    .line 172
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->rootView:Landroid/view/View;

    invoke-static {p1, p2}, Lde/telekom/epub/utils/ScreenHelper;->fullRefreshPartial(Landroid/view/View;Z)V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 400
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 401
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f09002b

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    sput p1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->numberOfListElements:I

    .line 402
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->showStatusBarNonFullscreen()V

    const p1, 0x7f0b011c

    .line 403
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->setContentView(I)V

    .line 404
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->handleIntent(Landroid/content/Intent;)V

    .line 405
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->findViews()V

    .line 406
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->initEmptyViews()V

    return-void
.end method

.method protected onCreateDialog(I)Landroid/app/Dialog;
    .locals 14

    const/high16 v0, 0x8000000

    if-ne p1, v0, :cond_0

    .line 416
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0e04fa

    .line 417
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v0, 0x7f0e04f9

    .line 419
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    const v0, 0x7f0e0184

    .line 420
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    const v0, 0x7f0e0183

    .line 421
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 422
    new-instance v8, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$4;

    invoke-direct {v8, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$4;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)V

    .line 432
    new-instance v9, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$5;

    invoke-direct {v9, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$5;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x1

    const/4 v12, 0x1

    const/4 v13, 0x0

    move-object v1, p0

    .line 444
    invoke-static/range {v1 .. v13}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    return-object p1

    .line 448
    :cond_0
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreateDialog(I)Landroid/app/Dialog;

    move-result-object p1

    return-object p1
.end method

.method protected onDestroy()V
    .locals 1

    .line 457
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onDestroy()V

    .line 458
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->dictionaryHandler:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    if-eqz v0, :cond_0

    .line 459
    invoke-virtual {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->cleanup()V

    :cond_0
    return-void
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/16 v0, 0x42

    if-eq p1, v0, :cond_0

    const/16 v0, 0x54

    if-ne p1, v0, :cond_1

    .line 470
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->dictionaryHandler:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    if-eqz v0, :cond_1

    .line 471
    invoke-virtual {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->startSearch()V

    const/4 p1, 0x1

    return p1

    .line 475
    :cond_1
    invoke-super {p0, p1, p2}, Lde/telekom/epub/ui/activities/BaseActivity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method protected onPause()V
    .locals 2

    .line 499
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onPause()V

    .line 500
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->progressDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 501
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->progressDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 503
    :cond_0
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 492
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->dictionariesPagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/PagingView;->getPageButtonViewListener()Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    .line 493
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onResume()V

    .line 494
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->initCommonViews()V

    return-void
.end method

.method protected onWifiRequestCanceled()V
    .locals 1

    .line 512
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->controllerAppSetupFromDictionary:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    if-eqz v0, :cond_0

    .line 513
    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->resetWifiProcessStateForAppSetup()V

    const/4 v0, 0x0

    .line 514
    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->controllerAppSetupFromDictionary:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    :cond_0
    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 1

    .line 524
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->wordbookDictionaryAdapter:Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->translationDictionaryAdapter:Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

    if-eqz v0, :cond_2

    .line 525
    invoke-virtual {v0}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 526
    :cond_1
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->syncDictionaries()V

    .line 528
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->controllerAppSetupFromDictionary:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->isWifiStartedForAppSetup()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 529
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->controllerAppSetupFromDictionary:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->startAppSetupWithEstablishedConnection()V

    .line 530
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->controllerAppSetupFromDictionary:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->resetWifiProcessStateForAppSetup()V

    :cond_3
    return-void
.end method
