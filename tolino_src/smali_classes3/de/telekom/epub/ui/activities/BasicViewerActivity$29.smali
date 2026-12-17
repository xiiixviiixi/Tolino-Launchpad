.class Lde/telekom/epub/ui/activities/BasicViewerActivity$29;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;->showSyncAndNavigationDialog(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

.field final synthetic val$bookmarkPosition:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Ljava/lang/String;)V
    .locals 0

    .line 3629
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->val$bookmarkPosition:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 18

    move-object/from16 v0, p0

    .line 3633
    iget-object v1, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/utils/ScreenHelper;->stopSuspendLeavePreloading(Landroid/app/Activity;)V

    const/4 v1, 0x1

    .line 3634
    invoke-static {v1}, Lde/telekom/epub/utils/ScreenHelper;->setEpubDialogOpened(Z)V

    .line 3636
    iget-object v2, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->val$bookmarkPosition:Ljava/lang/String;

    invoke-static {v2}, Lde/telekom/epub/dom/LocationFactory;->getPageNumberFromBookmark(Ljava/lang/String;)D

    move-result-wide v2

    double-to-int v2, v2

    add-int/2addr v2, v1

    .line 3637
    iget-object v3, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const v4, 0x7f0e05fb

    invoke-virtual {v3, v4}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 3638
    iget-object v3, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {v3}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getCurrentPageNumber()I

    move-result v5

    add-int/2addr v5, v1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v7, 0x0

    aput-object v5, v4, v7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v1

    const v5, 0x7f0e05fa

    invoke-virtual {v3, v5, v4}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 3639
    iget-object v4, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const v5, 0x7f0e05f9

    invoke-virtual {v4, v5}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v10

    .line 3640
    iget-object v4, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v7

    const v2, 0x7f0e05f8

    invoke-virtual {v4, v2, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    .line 3641
    new-instance v12, Lde/telekom/epub/ui/activities/BasicViewerActivity$29$1;

    invoke-direct {v12, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$29$1;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$29;)V

    .line 3663
    new-instance v13, Lde/telekom/epub/ui/activities/BasicViewerActivity$29$2;

    invoke-direct {v13, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$29$2;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$29;)V

    .line 3709
    iget-object v1, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$8200(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/app/Dialog;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$8200(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/app/Dialog;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 3710
    iget-object v1, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$8200(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/app/Dialog;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V

    .line 3712
    :cond_0
    iget-object v1, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v14, 0x1

    const/4 v15, 0x1

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object v5, v1

    move-object v7, v3

    invoke-static/range {v5 .. v17}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v2

    invoke-static {v1, v2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$8202(Lde/telekom/epub/ui/activities/BasicViewerActivity;Landroid/app/Dialog;)Landroid/app/Dialog;

    .line 3714
    iget-object v1, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_1

    .line 3715
    iget-object v1, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$8200(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/app/Dialog;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    :cond_1
    return-void
.end method
