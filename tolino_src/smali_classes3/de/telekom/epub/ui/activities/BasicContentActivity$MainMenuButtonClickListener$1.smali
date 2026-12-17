.class Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener$1;
.super Ljava/lang/Object;
.source "BasicContentActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/dialog/ContentViewModeDialog$ChangeContentViewModeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->onViewModeButtonPressed()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;

.field final synthetic val$isContentActivity:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;Z)V
    .locals 0

    .line 433
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;

    iput-boolean p2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener$1;->val$isContentActivity:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public changeContentViewMode(Lde/telekom/epub/utils/OrderBy;IZ)V
    .locals 2

    .line 438
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    .line 439
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget v1, v1, Lde/telekom/epub/ui/activities/BasicContentActivity;->currentViewMode:I

    if-eq p2, v1, :cond_0

    .line 440
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {v1, p2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onViewModeChanged(I)V

    :cond_0
    if-eqz p1, :cond_1

    .line 442
    iget-object p2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/BasicContentActivity;->currentOrderBy:Lde/telekom/epub/utils/OrderBy;

    if-eqz p2, :cond_1

    iget-object p2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/BasicContentActivity;->currentOrderBy:Lde/telekom/epub/utils/OrderBy;

    if-eq p2, p1, :cond_1

    .line 444
    iget-object p2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onSortationChanged(Lde/telekom/epub/utils/OrderBy;)V

    .line 446
    :cond_1
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener$1;->val$isContentActivity:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-boolean p1, p1, Lde/telekom/epub/ui/activities/BasicContentActivity;->currentShowFinishedReadings:Z

    if-eq p1, p3, :cond_2

    .line 447
    invoke-virtual {v0, p3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefLibraryShowFinishedReadings(Z)V

    .line 448
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {p1, p3}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onShowFinishedReadingsChanged(Z)V

    :cond_2
    return-void
.end method
