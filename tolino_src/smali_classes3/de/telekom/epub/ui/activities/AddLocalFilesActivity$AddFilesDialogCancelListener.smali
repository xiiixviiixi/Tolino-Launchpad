.class Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddFilesDialogCancelListener;
.super Ljava/lang/Object;
.source "AddLocalFilesActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/AddLocalFilesActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AddFilesDialogCancelListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddFilesDialogCancelListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;Lde/telekom/epub/ui/activities/AddLocalFilesActivity$1;)V
    .locals 0

    .line 59
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddFilesDialogCancelListener;-><init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 6

    .line 63
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddFilesDialogCancelListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$000(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)V

    .line 64
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddFilesDialogCancelListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->hideProgressDialog()V

    .line 65
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddFilesDialogCancelListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$100(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)Lde/telekom/epub/business/CommandCallBean;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 66
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddFilesDialogCancelListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const p1, 0x7f0e007b

    .line 67
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 66
    invoke-virtual/range {v0 .. v5}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->showProgressDialog(ZZLde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddFilesDialogCancelListener$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddFilesDialogCancelListener$1;-><init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddFilesDialogCancelListener;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 74
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    goto :goto_0

    .line 77
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddFilesDialogCancelListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$200(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)V

    :goto_0
    return-void
.end method
