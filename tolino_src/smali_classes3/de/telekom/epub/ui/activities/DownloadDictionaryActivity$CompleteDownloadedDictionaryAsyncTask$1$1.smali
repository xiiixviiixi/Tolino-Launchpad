.class Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask$1$1;
.super Ljava/lang/Object;
.source "DownloadDictionaryActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask$1;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask$1;)V
    .locals 0

    .line 147
    iput-object p1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask$1$1;->this$2:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 151
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 152
    iget-object p1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask$1$1;->this$2:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask$1;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask$1;->this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->finish()V

    return-void
.end method
