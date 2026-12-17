.class Lde/telekom/epub/ui/activities/BasicViewerActivity$29$2;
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

    .line 3663
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29$2;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$29;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 3667
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 3668
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29$2;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$29;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29$2;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$29;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->val$bookmarkPosition:Ljava/lang/String;

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigateToLocation(Ljava/lang/String;Z)V

    .line 3671
    invoke-static {}, Lde/telekom/epub/business/http/MergeConflictManager;->isConflictValid()Z

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_1

    .line 3672
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29$2;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$29;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p1, v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->setDirty(Z)V

    .line 3673
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29$2;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$29;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {}, Lde/telekom/epub/business/http/MergeConflictManager;->getRevision()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->setRevision(Ljava/lang/String;)V

    .line 3674
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29$2;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$29;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {}, Lde/telekom/epub/business/http/MergeConflictManager;->getId()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setBookmarkId(J)V

    .line 3675
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29$2;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$29;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {}, Lde/telekom/epub/business/http/MergeConflictManager;->getPosition()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->setBookmarkPosition(Ljava/lang/String;)V

    .line 3676
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29$2;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$29;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {}, Lde/telekom/epub/business/http/MergeConflictManager;->getProgress()F

    move-result v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->setProgress(F)V

    .line 3679
    invoke-static {}, Lde/telekom/epub/business/http/MergeConflictManager;->getCurrentPage()I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    .line 3680
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29$2;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$29;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {}, Lde/telekom/epub/business/http/MergeConflictManager;->getCurrentPage()I

    move-result v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->setCurrentDisplayedPageNumber(I)V

    .line 3682
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29$2;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$29;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {}, Lde/telekom/epub/business/http/MergeConflictManager;->getModified()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setLastReadDate(J)V

    .line 3685
    new-instance p1, Landroid/content/ContentValues;

    invoke-direct {p1}, Landroid/content/ContentValues;-><init>()V

    .line 3686
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29$2;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$29;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getBookmarkRevision()Ljava/lang/String;

    move-result-object v0

    const-string v1, "bookmarkRevision"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 3687
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29$2;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$29;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getBookmarkId()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "bookmarkId"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 3688
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29$2;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$29;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getBookmarkPosition()Ljava/lang/String;

    move-result-object v0

    const-string v1, "bookmarkPosition"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 3689
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29$2;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$29;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getProgress()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    const-string v1, "progress"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 3690
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29$2;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$29;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getCurrentDisplayedPageNumber()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "currentPage"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 3691
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29$2;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$29;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPageCount()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "pageCount"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 3692
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29$2;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$29;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getLastReadDate()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "lastReadingDate"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 3693
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29$2;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$29;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isDirty()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "bookmark_dirty"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 3694
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    .line 3695
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29$2;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$29;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lde/telekom/epub/persistence/db/DbHelper;->updateDeliverable(Landroid/content/ContentValues;J)I

    .line 3696
    invoke-static {p2}, Lde/telekom/epub/business/http/MergeConflictManager;->setSyncAgain(Z)V

    .line 3697
    invoke-static {p2}, Lde/telekom/epub/business/http/MergeConflictManager;->setConflictValid(Z)V

    .line 3698
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29$2;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$29;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$6800(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    goto :goto_0

    .line 3702
    :cond_1
    invoke-static {}, Lde/telekom/epub/business/http/MergeConflictManager;->getSyncAgain()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 3703
    invoke-static {p2}, Lde/telekom/epub/business/http/MergeConflictManager;->setSyncAgain(Z)V

    .line 3704
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29$2;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$29;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$6800(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    :cond_2
    :goto_0
    return-void
.end method
