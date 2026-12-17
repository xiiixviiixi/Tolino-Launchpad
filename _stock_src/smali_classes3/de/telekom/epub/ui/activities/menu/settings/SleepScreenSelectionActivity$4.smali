.class Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity$4;
.super Ljava/lang/Object;
.source "SleepScreenSelectionActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->initSleepScreenView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;

.field final synthetic val$rv:Landroidx/recyclerview/widget/RecyclerView;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    .line 117
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity$4;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity$4;->val$rv:Landroidx/recyclerview/widget/RecyclerView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 120
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity$4;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->access$100(Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;)Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;->getImageList()Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity$4;->val$rv:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, p1}, Landroidx/recyclerview/widget/RecyclerView;->getChildLayoutPosition(Landroid/view/View;)I

    move-result p1

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 121
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefSleepScreenSettingCustomPicPath(Ljava/lang/String;)V

    .line 122
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity$4;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/utils/SleepscreenUtil;->onSleepScreenChanged(Landroid/content/Context;)V

    .line 123
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity$4;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->access$202(Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;Z)Z

    .line 124
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity$4;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->finish()V

    return-void
.end method
