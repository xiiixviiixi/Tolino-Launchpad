.class Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity$4;
.super Ljava/lang/Object;
.source "SettingsReadingActivity.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;->initOnPageChanged()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;)V
    .locals 0

    .line 66
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity$4;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageScrollStateChanged(I)V
    .locals 0

    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 0

    return-void
.end method

.method public onPageSelected(I)V
    .locals 1

    .line 73
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity$4;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;->access$100(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;)Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->onVpPageSelected(I)V

    return-void
.end method
