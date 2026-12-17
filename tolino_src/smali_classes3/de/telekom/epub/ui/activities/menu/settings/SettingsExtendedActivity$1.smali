.class Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity$1;
.super Ljava/lang/Object;
.source "SettingsExtendedActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/views/SwipePagingLinearLayout$SwipeGestureDetectionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->initPagingView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNavigateToLeftSwipeDetected()V
    .locals 1

    .line 98
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;)Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->handlePreviousPageRequest()V

    return-void
.end method

.method public onNavigateToRightSwipeDetected()V
    .locals 1

    .line 93
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;)Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->handleNextPageRequest()V

    return-void
.end method
