.class Lde/telekom/epub/ui/activities/BasicViewerActivity$29$1;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$29;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$29;)V
    .locals 0

    .line 3641
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$29;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 3645
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 3647
    invoke-static {}, Lde/telekom/epub/business/http/MergeConflictManager;->isConflictValid()Z

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_0

    .line 3648
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$29;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->updateDeliverableMetadata()V

    .line 3649
    invoke-static {p2}, Lde/telekom/epub/business/http/MergeConflictManager;->setSyncAgain(Z)V

    .line 3650
    invoke-static {p2}, Lde/telekom/epub/business/http/MergeConflictManager;->setConflictValid(Z)V

    .line 3651
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$29;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$6800(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    goto :goto_0

    .line 3654
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$29;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->updateDeliverableMetadata()V

    .line 3656
    invoke-static {}, Lde/telekom/epub/business/http/MergeConflictManager;->getSyncAgain()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 3657
    invoke-static {p2}, Lde/telekom/epub/business/http/MergeConflictManager;->setSyncAgain(Z)V

    .line 3658
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$29;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$6800(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    :cond_1
    :goto_0
    return-void
.end method
