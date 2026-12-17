.class Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity$2;
.super Ljava/lang/Object;
.source "SettingsReadingActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;->updatePagingBar(ZZIZ)V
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

    .line 49
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 52
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;)Landroidx/viewpager/widget/ViewPager;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;)Landroidx/viewpager/widget/ViewPager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    return-void
.end method
