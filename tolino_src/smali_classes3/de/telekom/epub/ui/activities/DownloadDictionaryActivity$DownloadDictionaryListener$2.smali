.class Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener$2;
.super Ljava/lang/Object;
.source "DownloadDictionaryActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;->onProgressChanged()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;)V
    .locals 0

    .line 321
    iput-object p1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener$2;->this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 325
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener$2;->this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener$2;->this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;->getTotalLength()J

    move-result-wide v1

    iget-object v3, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener$2;->this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;

    invoke-virtual {v3}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;->getProgress()J

    move-result-wide v3

    invoke-virtual {v0, v1, v2, v3, v4}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->updateProgressDialog(JJ)V

    return-void
.end method
