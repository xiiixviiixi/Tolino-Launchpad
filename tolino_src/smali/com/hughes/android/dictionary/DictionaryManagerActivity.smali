.class public Lcom/hughes/android/dictionary/DictionaryManagerActivity;
.super Landroid/app/ListActivity;
.source "DictionaryManagerActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter;
    }
.end annotation


# static fields
.field static final LOG:Ljava/lang/String; = "QuickDic"

.field static blockAutoLaunch:Z = false


# instance fields
.field adapter:Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter;

.field application:Lcom/hughes/android/dictionary/DictionaryApplication;

.field filterText:Landroid/widget/EditText;

.field showLocal:Landroid/widget/CheckBox;

.field uiHandler:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Landroid/app/ListActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/hughes/android/dictionary/DictionaryManagerActivity;I)V
    .locals 0

    .line 43
    invoke-direct {p0, p1}, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->onClick(I)V

    return-void
.end method

.method static synthetic access$100(Lcom/hughes/android/dictionary/DictionaryManagerActivity;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->onFilterTextChanged()V

    return-void
.end method

.method public static getLaunchIntent()Landroid/content/Intent;
    .locals 3

    .line 160
    const-class v0, Lcom/hughes/android/dictionary/DictionaryManagerActivity;

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 161
    invoke-virtual {v0}, Ljava/lang/Class;->getPackage()Ljava/lang/Package;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Package;->getName()Ljava/lang/String;

    move-result-object v2

    .line 162
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 161
    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "canAutoLaunch"

    const/4 v2, 0x0

    .line 163
    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    return-object v1
.end method

.method private onClick(I)V
    .locals 2

    .line 178
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->adapter:Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter;

    invoke-virtual {v0, p1}, Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter;->getItem(I)Lcom/hughes/android/dictionary/DictionaryInfo;

    move-result-object p1

    .line 179
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->application:Lcom/hughes/android/dictionary/DictionaryApplication;

    iget-object p1, p1, Lcom/hughes/android/dictionary/DictionaryInfo;->uncompressedFilename:Ljava/lang/String;

    .line 180
    invoke-virtual {v0, p1}, Lcom/hughes/android/dictionary/DictionaryApplication;->getPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    const/4 v0, 0x0

    const-string v1, ""

    .line 179
    invoke-static {p1, v0, v1}, Lcom/hughes/android/dictionary/DictionaryActivity;->getLaunchIntent(Ljava/io/File;ILjava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 181
    invoke-virtual {p0, p1}, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private onFilterTextChanged()V
    .locals 1

    .line 234
    new-instance v0, Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter;

    invoke-direct {v0, p0}, Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter;-><init>(Lcom/hughes/android/dictionary/DictionaryManagerActivity;)V

    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->adapter:Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter;

    invoke-virtual {p0, v0}, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->setListAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 187
    invoke-super {p0, p1}, Landroid/app/ListActivity;->onCreate(Landroid/os/Bundle;)V

    .line 188
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onCreate:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "QuickDic"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 190
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->getApplication()Landroid/app/Application;

    move-result-object p1

    check-cast p1, Lcom/hughes/android/dictionary/DictionaryApplication;

    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->application:Lcom/hughes/android/dictionary/DictionaryApplication;

    .line 193
    sget p1, Lcom/hughes/android/dictionary/R$layout;->dictionary_manager_activity:I

    invoke-virtual {p0, p1}, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->setContentView(I)V

    .line 195
    sget p1, Lcom/hughes/android/dictionary/R$id;->filterText:I

    invoke-virtual {p0, p1}, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->filterText:Landroid/widget/EditText;

    .line 196
    sget p1, Lcom/hughes/android/dictionary/R$id;->showLocal:I

    invoke-virtual {p0, p1}, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->showLocal:Landroid/widget/CheckBox;

    .line 198
    iget-object p1, p0, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->filterText:Landroid/widget/EditText;

    new-instance v0, Lcom/hughes/android/dictionary/DictionaryManagerActivity$1;

    invoke-direct {v0, p0}, Lcom/hughes/android/dictionary/DictionaryManagerActivity$1;-><init>(Lcom/hughes/android/dictionary/DictionaryManagerActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 216
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->getListView()Landroid/widget/ListView;

    move-result-object p1

    new-instance v0, Lcom/hughes/android/dictionary/DictionaryManagerActivity$2;

    invoke-direct {v0, p0}, Lcom/hughes/android/dictionary/DictionaryManagerActivity$2;-><init>(Lcom/hughes/android/dictionary/DictionaryManagerActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 224
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->getListView()Landroid/widget/ListView;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setClickable(Z)V

    .line 227
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->getListView()Landroid/widget/ListView;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->registerForContextMenu(Landroid/view/View;)V

    const/4 p1, 0x0

    .line 229
    sput-boolean p1, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->blockAutoLaunch:Z

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 240
    invoke-super {p0}, Landroid/app/ListActivity;->onResume()V

    .line 241
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->application:Lcom/hughes/android/dictionary/DictionaryApplication;

    new-instance v1, Lcom/hughes/android/dictionary/DictionaryManagerActivity$3;

    invoke-direct {v1, p0}, Lcom/hughes/android/dictionary/DictionaryManagerActivity$3;-><init>(Lcom/hughes/android/dictionary/DictionaryManagerActivity;)V

    invoke-virtual {v0, v1}, Lcom/hughes/android/dictionary/DictionaryApplication;->backgroundUpdateDictionaries(Ljava/lang/Runnable;)V

    .line 258
    new-instance v0, Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter;

    invoke-direct {v0, p0}, Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter;-><init>(Lcom/hughes/android/dictionary/DictionaryManagerActivity;)V

    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->adapter:Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter;

    invoke-virtual {p0, v0}, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->setListAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method

.method protected onStart()V
    .locals 1

    .line 264
    invoke-super {p0}, Landroid/app/ListActivity;->onStart()V

    .line 265
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->uiHandler:Landroid/os/Handler;

    return-void
.end method

.method protected onStop()V
    .locals 1

    .line 271
    invoke-super {p0}, Landroid/app/ListActivity;->onStop()V

    const/4 v0, 0x0

    .line 272
    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->uiHandler:Landroid/os/Handler;

    return-void
.end method
