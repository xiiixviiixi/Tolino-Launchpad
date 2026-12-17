.class Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$1;
.super Ljava/lang/Object;
.source "AddLocalFilesActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->onCallCanceled()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;)V
    .locals 0

    .line 87
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$1;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 91
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$1;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$000(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)V

    .line 92
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$1;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->hideProgressDialog()V

    .line 93
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$1;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$200(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)V

    return-void
.end method
