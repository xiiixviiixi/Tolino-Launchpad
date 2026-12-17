.class Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$6;
.super Ljava/lang/Object;
.source "SettingsReadingActivityPresenter.java"

# interfaces
.implements Landroid/widget/RadioGroup$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->getHomeButtonArea()Lde/telekom/epub/ui/pageable/EpdViewPagerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;)V
    .locals 0

    .line 176
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$6;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/RadioGroup;I)V
    .locals 1

    const v0, 0x7f0804c0

    .line 179
    invoke-virtual {p1, v0}, Landroid/widget/RadioGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v0

    if-ne p2, v0, :cond_0

    .line 180
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$6;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;)Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefHomeButtonSettingReader(I)V

    goto :goto_0

    :cond_0
    const v0, 0x7f0804c1

    .line 181
    invoke-virtual {p1, v0}, Landroid/widget/RadioGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    if-ne p2, p1, :cond_1

    .line 182
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$6;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;)Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    const/4 p2, 0x2

    invoke-virtual {p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefHomeButtonSettingReader(I)V

    goto :goto_0

    .line 184
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$6;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;)Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    const/4 p2, 0x3

    invoke-virtual {p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefHomeButtonSettingReader(I)V

    :goto_0
    return-void
.end method
