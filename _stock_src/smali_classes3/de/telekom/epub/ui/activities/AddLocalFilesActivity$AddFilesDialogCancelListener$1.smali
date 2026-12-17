.class Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddFilesDialogCancelListener$1;
.super Ljava/lang/Object;
.source "AddLocalFilesActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddFilesDialogCancelListener;->onCancel(Landroid/content/DialogInterface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddFilesDialogCancelListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddFilesDialogCancelListener;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddFilesDialogCancelListener$1;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddFilesDialogCancelListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 72
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddFilesDialogCancelListener$1;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddFilesDialogCancelListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddFilesDialogCancelListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$100(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)Lde/telekom/epub/business/CommandCallBean;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/business/ContentFacade;->killCall(Lde/telekom/epub/business/CommandCallBean;)V

    return-void
.end method
