.class Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationKeyBoardListener;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/views/KeyboardView$PagingKeyboardEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "NavigationKeyBoardListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 0

    .line 779
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/activities/BasicViewerActivity$1;)V
    .locals 0

    .line 779
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationKeyBoardListener;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    return-void
.end method


# virtual methods
.method public onPagingKeyboardCanceled()V
    .locals 2

    .line 783
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$2900(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/ui/views/KeyboardView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/KeyboardView;->setVisibility(I)V

    .line 784
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$3000(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method public onPagingKeyboardInputEntered(I)V
    .locals 7

    if-lez p1, :cond_0

    add-int/lit8 p1, p1, -0x1

    :cond_0
    const v0, 0x46e0c

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p1, v0, :cond_2

    .line 794
    invoke-static {v1}, Lde/telekom/epub/application/Globals;->isHotelMode(Z)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/utils/UsbUtils;->isConnected(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 795
    invoke-static {}, Lde/telekom/epub/application/Globals;->unlockFileSystemEvents()V

    .line 796
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 797
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const-string v0, "Please re-plug USB cable, change hotelMode directory and reboot."

    invoke-static {p1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 799
    :cond_1
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.UMS_CONNECTED"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 800
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->sendBroadcast(Landroid/content/Intent;)V

    goto :goto_0

    :cond_2
    int-to-double v3, p1

    .line 803
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getPageCount()D

    move-result-wide v5

    cmpl-double v0, v3, v5

    if-ltz v0, :cond_3

    .line 804
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getPageCount()D

    move-result-wide v3

    double-to-int p1, v3

    sub-int/2addr p1, v2

    .line 806
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    int-to-double v2, p1

    invoke-virtual {v0, v2, v3}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigateToPage(D)V

    .line 808
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$2900(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/ui/views/KeyboardView;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/KeyboardView;->setVisibility(I)V

    .line 809
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$3000(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method
