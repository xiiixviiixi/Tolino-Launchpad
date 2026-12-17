.class Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;
.super Ljava/lang/Object;
.source "SettingsDictionaryActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryManagerInitializedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;)V
    .locals 0

    .line 272
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDictionaryInitialized()V
    .locals 2

    .line 276
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->hideProgressDialog()V

    .line 277
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$800(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getAllWordbooks()Ljava/util/List;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$902(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;Ljava/util/List;)Ljava/util/List;

    .line 278
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$800(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getAllTranslationDictionaries()Ljava/util/List;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$1002(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;Ljava/util/List;)Ljava/util/List;

    .line 279
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1$1;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$1;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
