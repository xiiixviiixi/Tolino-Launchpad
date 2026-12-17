.class Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask$2;
.super Ljava/lang/Object;
.source "DownloadDictionaryActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->onPreExecute()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;)V
    .locals 0

    .line 168
    iput-object p1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask$2;->this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 172
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask$2;->this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->hideProgressDialog()V

    .line 173
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask$2;->this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0e04ed

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 175
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask$2;->this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0e04ec

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 177
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask$2;->this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;

    iget-object v2, v0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v2 .. v7}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->showProgressDialog(ZZLde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;Ljava/lang/String;)V

    .line 178
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask$2;->this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    const-wide/16 v1, 0x0

    const-wide/16 v3, 0x64

    invoke-virtual {v0, v1, v2, v3, v4}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->updateProgressDialog(JJ)V

    return-void
.end method
