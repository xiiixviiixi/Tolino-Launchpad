.class Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;
.super Ljava/lang/Object;
.source "SettingsDictionaryActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->initDictionaryPagingViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)V
    .locals 0

    .line 265
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 269
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$800(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    move-result-object v0

    if-nez v0, :cond_0

    .line 270
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    new-instance v1, Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$802(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;Lde/telekom/epub/ui/menu/handler/DictionaryManager;)Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    .line 272
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$800(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->initDictionaries(Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryManagerInitializedListener;)V

    .line 300
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$1500(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Lde/telekom/epub/ui/views/PagingView;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$2;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 309
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$1400(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Lde/telekom/epub/ui/views/PagingView;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$3;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method
