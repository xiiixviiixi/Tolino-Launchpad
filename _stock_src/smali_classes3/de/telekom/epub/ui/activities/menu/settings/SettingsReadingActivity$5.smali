.class Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity$5;
.super Ljava/lang/Object;
.source "SettingsReadingActivity.java"

# interfaces
.implements Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;->onResume()V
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

    .line 91
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity$5;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNextView()V
    .locals 2

    .line 94
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity$5;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;)Landroidx/viewpager/widget/ViewPager;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity$5;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;)Landroidx/viewpager/widget/ViewPager;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    return-void
.end method

.method public onPreviousView()V
    .locals 2

    .line 99
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity$5;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;)Landroidx/viewpager/widget/ViewPager;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity$5;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;)Landroidx/viewpager/widget/ViewPager;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    return-void
.end method
