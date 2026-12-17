.class Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$2;
.super Ljava/lang/Object;
.source "OpenReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->onDownloadAcsmProgress(Ljava/lang/String;DD)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

.field final synthetic val$progress:D

.field final synthetic val$progressMax:D

.field final synthetic val$workflow:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;DDLjava/lang/String;)V
    .locals 0

    .line 179
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    iput-wide p2, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$2;->val$progressMax:D

    iput-wide p4, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$2;->val$progress:D

    iput-object p6, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$2;->val$workflow:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 183
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->access$100(Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 184
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->access$100(Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    move-result-object v0

    iget-wide v1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$2;->val$progressMax:D

    double-to-int v1, v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setMax(I)V

    .line 185
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->access$100(Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    move-result-object v0

    iget-wide v1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$2;->val$progress:D

    double-to-int v1, v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setProgress(I)V

    .line 187
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->access$400(Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->access$400(Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$2;->val$workflow:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 188
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$2;->val$workflow:Ljava/lang/String;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->access$402(Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;Ljava/lang/String;)Ljava/lang/String;

    .line 191
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->access$400(Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "DWS_WRITE_WITH_LICENSE"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 192
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    const v1, 0x7f0e0363

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 193
    iget-object v1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    const v2, 0x7f0e0364

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 194
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->access$400(Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "DWS_DOWNLOAD"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    .line 195
    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->access$400(Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "DW_DOWNLOAD"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 199
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    const v1, 0x7f0e0367

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 200
    iget-object v1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    const v2, 0x7f0e0368

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 196
    :cond_3
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    const v1, 0x7f0e0365

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 197
    iget-object v1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    const v2, 0x7f0e0366

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 202
    :goto_1
    iget-object v2, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->access$100(Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    move-result-object v2

    invoke-virtual {v2, v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 203
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;->access$100(Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    move-result-object v0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setDeterminateMessage(Ljava/lang/String;)V

    :cond_4
    return-void
.end method
