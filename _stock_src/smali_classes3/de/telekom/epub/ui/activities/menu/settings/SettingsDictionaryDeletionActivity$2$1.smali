.class Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2$1;
.super Ljava/lang/Object;
.source "SettingsDictionaryDeletionActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2;->onDictionaryInitialized()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2;

.field final synthetic val$pagingView:Lde/telekom/epub/ui/views/PagingView;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2;Lde/telekom/epub/ui/views/PagingView;)V
    .locals 0

    .line 166
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2$1;->val$pagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 170
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2$1;->val$pagingView:Lde/telekom/epub/ui/views/PagingView;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;)Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

    move-result-object v1

    .line 171
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->access$900()I

    move-result v2

    .line 170
    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/views/PagingView;->setListAdapter(Landroid/widget/ListAdapter;I)V

    .line 172
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    const v1, 0x7f0e04ff

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 173
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2$1;->val$pagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/PagingView;->setEmptyViewText(Ljava/lang/String;)V

    .line 174
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->access$300(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;)Landroid/widget/CheckBox;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$SelectAllCheckedChangeListener;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$SelectAllCheckedChangeListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$1;)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 175
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;)Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->setOnCheckboxesChangeListener(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$CheckboxesChangeListener;)V

    .line 176
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->access$400(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;)V

    return-void
.end method
