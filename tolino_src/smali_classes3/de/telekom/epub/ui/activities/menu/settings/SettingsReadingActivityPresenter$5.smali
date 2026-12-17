.class Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$5;
.super Ljava/lang/Object;
.source "SettingsReadingActivityPresenter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->getScreenRefreshView()Lde/telekom/epub/ui/pageable/EpdViewPagerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;

.field final synthetic val$screenRefreshview:Lde/telekom/epub/ui/pageable/settings/DropDownBoxView;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;Lde/telekom/epub/ui/pageable/settings/DropDownBoxView;)V
    .locals 0

    .line 139
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$5;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$5;->val$screenRefreshview:Lde/telekom/epub/ui/pageable/settings/DropDownBoxView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 142
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$5;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->access$400(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;)Lde/telekom/epub/ui/activities/menu/settings/ISettingsReadingActivity;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$5$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$5$1;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$5;)V

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$5;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;

    .line 150
    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;)Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefsRefreshrate()I

    move-result v1

    .line 142
    invoke-interface {p1, v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/ISettingsReadingActivity;->showScreenRefreshSettingsDialog(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$OnRefreshrateChangedListener;I)V

    return-void
.end method
