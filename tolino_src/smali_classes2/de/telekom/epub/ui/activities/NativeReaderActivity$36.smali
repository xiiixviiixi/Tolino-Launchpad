.class Lde/telekom/epub/ui/activities/NativeReaderActivity$36;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity;->showDownloadDictionariesPopup()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

.field final synthetic val$item:Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2442
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$36;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$36;->val$item:Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 2443
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$36;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$36;->val$item:Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->startDictionaryDownload(Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;)V
    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$7700(Lde/telekom/epub/ui/activities/NativeReaderActivity;Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;)V

    return-void
.end method
