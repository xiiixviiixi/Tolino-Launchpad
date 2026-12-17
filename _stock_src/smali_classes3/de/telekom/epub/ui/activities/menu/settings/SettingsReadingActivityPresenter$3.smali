.class Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$3;
.super Ljava/lang/Object;
.source "SettingsReadingActivityPresenter.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->getTapToFlipView()Lde/telekom/epub/ui/pageable/EpdViewPagerView;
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

    .line 120
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$3;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 123
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$3;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;)Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIsTap2FlipEnabled(Z)V

    return-void
.end method
