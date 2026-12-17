.class Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1$1;
.super Ljava/lang/Object;
.source "SettingsDictionaryActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;->onDictionaryInitialized()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;)V
    .locals 0

    .line 279
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1$1;->this$2:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 283
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1$1;->this$2:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    new-instance v7, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1$1;->this$2:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;

    iget-object v2, v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1$1;->this$2:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    .line 284
    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$900(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Ljava/util/List;

    move-result-object v3

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1$1;->this$2:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    .line 285
    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$800(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    move-result-object v5

    invoke-static {}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$1200()I

    move-result v6

    const/4 v4, 0x0

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;-><init>(Landroid/app/Activity;Ljava/util/List;ZLde/telekom/epub/ui/menu/handler/DictionaryManager;I)V

    .line 283
    invoke-static {v0, v7}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$1102(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;)Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

    .line 286
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1$1;->this$2:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    new-instance v7, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1$1;->this$2:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;

    iget-object v2, v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1$1;->this$2:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    .line 287
    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$1000(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Ljava/util/List;

    move-result-object v3

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1$1;->this$2:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    .line 288
    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$800(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    move-result-object v5

    invoke-static {}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$1200()I

    move-result v6

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;-><init>(Landroid/app/Activity;Ljava/util/List;ZLde/telekom/epub/ui/menu/handler/DictionaryManager;I)V

    .line 286
    invoke-static {v0, v7}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$1302(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;)Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

    .line 289
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1$1;->this$2:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$1400(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Lde/telekom/epub/ui/views/PagingView;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1$1;->this$2:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$1100(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

    move-result-object v1

    .line 290
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$1200()I

    move-result v2

    .line 289
    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/views/PagingView;->setListAdapter(Landroid/widget/ListAdapter;I)V

    .line 291
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1$1;->this$2:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$1500(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Lde/telekom/epub/ui/views/PagingView;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1$1;->this$2:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$1300(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

    move-result-object v1

    .line 292
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$1200()I

    move-result v2

    .line 291
    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/views/PagingView;->setListAdapter(Landroid/widget/ListAdapter;I)V

    .line 293
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1$1;->this$2:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$1400(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Lde/telekom/epub/ui/views/PagingView;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1$1;->this$2:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$1600(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setEmptyView(Landroid/widget/LinearLayout;)V

    .line 294
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1$1;->this$2:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$1500(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Lde/telekom/epub/ui/views/PagingView;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1$1;->this$2:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$1700(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setEmptyView(Landroid/widget/LinearLayout;)V

    .line 295
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1$1;->this$2:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$1800(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)V

    return-void
.end method
