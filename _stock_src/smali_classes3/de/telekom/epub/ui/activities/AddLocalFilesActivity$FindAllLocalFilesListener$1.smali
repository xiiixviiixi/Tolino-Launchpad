.class Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener$1;
.super Ljava/lang/Object;
.source "AddLocalFilesActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;->onCallFailed(Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;

.field final synthetic val$fail:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;Ljava/lang/Throwable;)V
    .locals 0

    .line 458
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener$1;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener$1;->val$fail:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 462
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener$1;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->hideProgressDialog()V

    .line 463
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener$1;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener$1;->val$fail:Ljava/lang/Throwable;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    .line 464
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener$1;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$200(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)V

    return-void
.end method
