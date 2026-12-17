.class Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener$2;
.super Ljava/lang/Object;
.source "OpenExternalFileActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;->onCallFinished(Lde/telekom/epub/business/beans/BeanDeliverable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;

.field final synthetic val$pkDeliverable:J


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;J)V
    .locals 0

    .line 521
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;

    iput-wide p2, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener$2;->val$pkDeliverable:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 525
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->hideProgressDialog()V

    .line 526
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    iget-wide v1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener$2;->val$pkDeliverable:J

    const/4 v3, 0x1

    invoke-static {v0, v1, v2, v3}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->access$1700(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;JZ)V

    return-void
.end method
