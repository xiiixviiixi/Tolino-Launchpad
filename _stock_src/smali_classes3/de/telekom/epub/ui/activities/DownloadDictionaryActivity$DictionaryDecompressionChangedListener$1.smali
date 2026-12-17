.class Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener$1;
.super Ljava/lang/Object;
.source "DownloadDictionaryActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener;->finalizing()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener;)V
    .locals 0

    .line 200
    iput-object p1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener$1;->this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 204
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener$1;->this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->hideProgressDialog()V

    .line 205
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener$1;->this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->showProgressDialog(ZZ)V

    return-void
.end method
