.class Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6$1;
.super Ljava/lang/Object;
.source "AddLocalFilesActivity.java"

# interfaces
.implements Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6;)V
    .locals 0

    .line 267
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6$1;->this$2:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Ljava/lang/Boolean;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    .line 272
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 273
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6$1;->this$2:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6$1;->this$2:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6;->val$lastReadBook:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->openReader(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    goto :goto_0

    .line 275
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6$1;->this$2:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6$1;->this$2:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6;->val$lastReadBook:Lde/telekom/epub/business/beans/BeanDeliverable;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {p1, v0, v1, v2}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->startOpenReaderActivity(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;ZZ)V

    :goto_0
    return-void
.end method

.method public done(Ljava/lang/Boolean;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 2

    .line 281
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6$1;->this$2:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p1, p2, v0, v1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->startOpenReaderActivity(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;ZZ)V

    return-void
.end method

.method public failed(Ljava/lang/Exception;)V
    .locals 3

    .line 286
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6$1;->this$2:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6$1;->this$2:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6;->val$lastReadBook:Lde/telekom/epub/business/beans/BeanDeliverable;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {p1, v0, v1, v2}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->startOpenReaderActivity(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;ZZ)V

    return-void
.end method
