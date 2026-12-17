.class Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter$1;
.super Ljava/lang/Object;
.source "SettingsPagingButtonsPresenter.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog$PageButtonLongClickFunctionSelectionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->handlePageButtonDropDown(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;

.field final synthetic val$upperButton:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;Z)V
    .locals 0

    .line 57
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;

    iput-boolean p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter$1;->val$upperButton:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFunctionSelected(Ljava/lang/String;I)V
    .locals 4

    .line 60
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter$1;->val$upperButton:Z

    if-eqz v0, :cond_0

    .line 61
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->access$200(Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;)Lde/telekom/epub/ui/activities/menu/settings/ISettingsPagingButtonView;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;

    const/4 v2, 0x1

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;)Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsInvertedPageButtonsEnabled()Z

    move-result v3

    invoke-static {v1, v2, v3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->access$100(Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;ZZ)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Lde/telekom/epub/ui/activities/menu/settings/ISettingsPagingButtonView;->initUpperPageButtonLongPressFunctionView(Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefUpperPagingButtonFunction(I)V

    goto :goto_0

    .line 64
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->access$200(Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;)Lde/telekom/epub/ui/activities/menu/settings/ISettingsPagingButtonView;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;

    const/4 v2, 0x0

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;)Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsInvertedPageButtonsEnabled()Z

    move-result v3

    invoke-static {v1, v2, v3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->access$100(Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;ZZ)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Lde/telekom/epub/ui/activities/menu/settings/ISettingsPagingButtonView;->initLowerPageButtonLongPressFunctionView(Ljava/lang/String;Ljava/lang/String;)V

    .line 65
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefLowerPagingButtonFunction(I)V

    :goto_0
    return-void
.end method
