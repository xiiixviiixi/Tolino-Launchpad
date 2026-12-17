.class Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener$3;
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


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;)V
    .locals 0

    .line 530
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener$3;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 534
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "bean deliverable result null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 535
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener$3;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->access$700(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;Ljava/lang/Throwable;)V

    return-void
.end method
