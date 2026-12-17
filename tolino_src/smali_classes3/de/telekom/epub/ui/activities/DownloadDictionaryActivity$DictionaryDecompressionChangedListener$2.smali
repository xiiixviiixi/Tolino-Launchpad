.class Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener$2;
.super Ljava/lang/Object;
.source "DownloadDictionaryActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener;->onDecompressionChanged(JJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener;

.field final synthetic val$progress:J

.field final synthetic val$totalSize:J


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener;JJ)V
    .locals 0

    .line 214
    iput-object p1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener$2;->this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener;

    iput-wide p2, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener$2;->val$totalSize:J

    iput-wide p4, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener$2;->val$progress:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 218
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener$2;->this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    iget-wide v1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener$2;->val$totalSize:J

    iget-wide v3, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener$2;->val$progress:J

    invoke-virtual {v0, v1, v2, v3, v4}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->updateProgressDialog(JJ)V

    return-void
.end method
