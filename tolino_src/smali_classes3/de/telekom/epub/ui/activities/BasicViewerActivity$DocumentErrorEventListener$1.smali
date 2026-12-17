.class Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;->onErrorOccured(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;)V
    .locals 0

    .line 369
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 373
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 374
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$400(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_EXPIRED_USAGE_RIGHT:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    if-ne v0, v1, :cond_0

    .line 375
    new-instance v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1$1;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1;)V

    .line 383
    new-instance v1, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1$2;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1;)V

    .line 394
    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    .line 395
    invoke-static {v3}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$400(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    move-result-object v3

    .line 394
    invoke-static {v2, v3, v0, v1}, Lde/telekom/epub/ui/dialog/DialogFactory;->createAcsmErrorDialog(Landroid/content/Context;Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    .line 396
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    goto :goto_0

    .line 398
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const v1, 0x300001

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->showDialog(I)V

    :cond_1
    :goto_0
    return-void
.end method
