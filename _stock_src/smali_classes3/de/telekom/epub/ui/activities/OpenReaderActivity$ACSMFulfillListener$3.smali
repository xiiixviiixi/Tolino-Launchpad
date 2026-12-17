.class Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$3;
.super Ljava/lang/Object;
.source "OpenReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->onProgressChanged()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;)V
    .locals 0

    .line 213
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$3;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 217
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$3;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->access$100(Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 218
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$3;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->access$100(Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$3;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->getTotalLength()J

    move-result-wide v1

    long-to-int v2, v1

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setMax(I)V

    .line 219
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$3;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->access$100(Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$3;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->getProgress()J

    move-result-wide v1

    long-to-int v2, v1

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setProgress(I)V

    goto :goto_0

    .line 221
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$3;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$3;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->getTotalLength()J

    move-result-wide v1

    iget-object v3, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$3;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    invoke-virtual {v3}, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->getProgress()J

    move-result-wide v3

    invoke-virtual {v0, v1, v2, v3, v4}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->updateProgressDialog(JJ)V

    :goto_0
    return-void
.end method
