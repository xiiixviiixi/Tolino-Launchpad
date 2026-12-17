.class Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2;
.super Ljava/lang/Object;
.source "SettingsDictionaryDeletionActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryManagerInitializedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->initCommonViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;)V
    .locals 0

    .line 158
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDictionaryInitialized()V
    .locals 8

    .line 162
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->access$200(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;)Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getAllOfflineDictionaries()Ljava/util/List;

    move-result-object v3

    .line 163
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    new-instance v7, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    .line 164
    invoke-static {v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->access$200(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;)Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    move-result-object v5

    invoke-static {}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->access$900()I

    move-result v6

    const/4 v4, 0x1

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;-><init>(Landroid/app/Activity;Ljava/util/List;ZLde/telekom/epub/ui/menu/handler/DictionaryManager;I)V

    .line 163
    invoke-static {v0, v7}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->access$002(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;)Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

    .line 165
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    const v1, 0x7f0800e6

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/PagingView;

    .line 166
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    new-instance v2, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2$1;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2$1;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2;Lde/telekom/epub/ui/views/PagingView;)V

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
