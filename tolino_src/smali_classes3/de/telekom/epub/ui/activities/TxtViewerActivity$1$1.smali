.class Lde/telekom/epub/ui/activities/TxtViewerActivity$1$1;
.super Ljava/lang/Object;
.source "TxtViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/TxtViewerActivity$1;->onOutOfMemoryErrorOccurred()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/TxtViewerActivity$1;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/TxtViewerActivity$1;)V
    .locals 0

    .line 449
    iput-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/TxtViewerActivity$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 453
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/TxtViewerActivity$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/TxtViewerActivity$1;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/TxtViewerActivity$1;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/TxtViewerActivity$1;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    const v2, 0x7f0e01b6

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/TxtViewerActivity$1;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/TxtViewerActivity$1;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    const v3, 0x7f0e05cb

    .line 454
    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    .line 453
    invoke-virtual {v0, v1, v2, v3, v3}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->showErrorDialog(Ljava/lang/String;Ljava/lang/String;ZZ)V

    return-void
.end method
