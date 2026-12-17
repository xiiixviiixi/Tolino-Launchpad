.class Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$2;
.super Ljava/lang/Object;
.source "AddLocalFilesActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->onCallFailed(Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

.field final synthetic val$fail:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;Ljava/lang/Throwable;)V
    .locals 0

    .line 103
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$2;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$2;->val$fail:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 107
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$2;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$000(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)V

    .line 108
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$2;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->hideProgressDialog()V

    .line 109
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$2;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$2;->val$fail:Ljava/lang/Throwable;

    new-instance v2, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$2$1;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$2$1;-><init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$2;)V

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->showExceptionDialog(Ljava/lang/Throwable;Landroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method
