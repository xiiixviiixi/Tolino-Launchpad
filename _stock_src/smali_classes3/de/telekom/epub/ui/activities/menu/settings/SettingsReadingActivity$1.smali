.class Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity$1;
.super Ljava/lang/Object;
.source "SettingsReadingActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;

.field final synthetic val$navBarHeight:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;I)V
    .locals 0

    .line 34
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;

    iput p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity$1;->val$navBarHeight:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 37
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;)Landroidx/viewpager/widget/ViewPager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getHeight()I

    move-result v0

    iget v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity$1;->val$navBarHeight:I

    sub-int/2addr v0, v1

    .line 38
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;

    new-instance v2, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;

    invoke-direct {v2, v1, v1, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;-><init>(Lde/telekom/epub/ui/activities/menu/settings/ISettingsReadingActivity;Landroid/content/Context;I)V

    invoke-static {v1, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;->access$102(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;)Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;

    .line 39
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;->access$100(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;)Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->handleReadingSettingsInit()V

    return-void
.end method
