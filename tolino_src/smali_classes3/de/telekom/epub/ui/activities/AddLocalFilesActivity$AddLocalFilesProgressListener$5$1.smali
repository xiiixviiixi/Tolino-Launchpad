.class Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5$1;
.super Ljava/lang/Object;
.source "AddLocalFilesActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;)V
    .locals 0

    .line 236
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5$1;->this$2:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p1, 0x4

    if-ne p2, p1, :cond_0

    .line 240
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    .line 241
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5$1;->this$2:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->finish()V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
