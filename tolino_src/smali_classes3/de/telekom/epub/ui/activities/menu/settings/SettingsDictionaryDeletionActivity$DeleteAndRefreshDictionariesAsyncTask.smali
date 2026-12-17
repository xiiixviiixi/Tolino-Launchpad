.class Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$DeleteAndRefreshDictionariesAsyncTask;
.super Landroid/os/AsyncTask;
.source "SettingsDictionaryDeletionActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DeleteAndRefreshDictionariesAsyncTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/util/List<",
        "Lde/telekom/epub/business/beans/BeanDictionaryInfo;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$DeleteAndRefreshDictionariesAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$1;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$DeleteAndRefreshDictionariesAsyncTask;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 35
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$DeleteAndRefreshDictionariesAsyncTask;->doInBackground([Ljava/lang/Void;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Void;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDictionaryInfo;",
            ">;"
        }
    .end annotation

    .line 39
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 40
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$DeleteAndRefreshDictionariesAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;)Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->getDictionariesToDelete()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/business/DataFacade;->deleteDictionaries(Ljava/util/List;)V

    .line 41
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$DeleteAndRefreshDictionariesAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->access$102(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;Z)Z

    .line 42
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$DeleteAndRefreshDictionariesAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    new-instance v0, Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->access$202(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;Lde/telekom/epub/ui/menu/handler/DictionaryManager;)Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    .line 43
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$DeleteAndRefreshDictionariesAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->access$200(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;)Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    move-result-object p1

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->initDictionaries(Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryManagerInitializedListener;)V

    .line 44
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$DeleteAndRefreshDictionariesAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->access$200(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;)Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getAllOfflineDictionaries()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 35
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$DeleteAndRefreshDictionariesAsyncTask;->onPostExecute(Ljava/util/List;)V

    return-void
.end method

.method protected onPostExecute(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDictionaryInfo;",
            ">;)V"
        }
    .end annotation

    .line 50
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$DeleteAndRefreshDictionariesAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->hideProgressDialog()V

    .line 51
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 52
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$DeleteAndRefreshDictionariesAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->finish()V

    goto :goto_0

    .line 54
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$DeleteAndRefreshDictionariesAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->access$300(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;)Landroid/widget/CheckBox;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 55
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$DeleteAndRefreshDictionariesAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;)Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->deselectAllItems()V

    .line 56
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$DeleteAndRefreshDictionariesAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->access$400(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;)V

    .line 57
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$DeleteAndRefreshDictionariesAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;)Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->updateContentList(Ljava/util/List;)V

    .line 59
    :goto_0
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 3

    .line 65
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    .line 66
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$DeleteAndRefreshDictionariesAsyncTask;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->showProgressDialog(ZZ)V

    return-void
.end method
