.class Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$5$1;
.super Ljava/lang/Object;
.source "SettingsReadingActivityPresenter.java"

# interfaces
.implements Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$OnRefreshrateChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$5;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$5;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$5;)V
    .locals 0

    .line 142
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$5$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRefreshrateChanged(I)V
    .locals 3

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    .line 146
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$5$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$5;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$5;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;)Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefRefreshrate(I)V

    .line 147
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$5$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$5;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$5;->val$screenRefreshview:Lde/telekom/epub/ui/pageable/settings/DropDownBoxView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/pageable/settings/DropDownBoxView;->getView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f080297

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$5$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$5;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$5;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->access$300(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$5$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$5;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$5;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;

    invoke-static {v2, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->access$200(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
