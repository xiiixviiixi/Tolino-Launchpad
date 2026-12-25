.class Lde/telekom/epub/ui/activities/NativeReaderActivity$37;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/DictionaryDownloader$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity;->startDictionaryDownload(Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

.field final synthetic val$gen:I

.field final synthetic val$item:Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;

.field final synthetic val$lastPct:[I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;I[ILde/telekom/epub/ui/activities/DictionaryDownloader$Item;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2516
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$37;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iput p2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$37;->val$gen:I

    iput-object p3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$37;->val$lastPct:[I

    iput-object p4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$37;->val$item:Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDone(ZLjava/lang/String;)V
    .registers 5

    .line 2526
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$37;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->dictDownloadBusy:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$7902(Lde/telekom/epub/ui/activities/NativeReaderActivity;Z)Z

    .line 2527
    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$37;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$37;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupSession:I
    invoke-static {v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$4600(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v1

    if-eq v0, v1, :cond_11

    return-void

    .line 2528
    :cond_11
    if-eqz p1, :cond_19

    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$37;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->showDictionariesPopup()V
    invoke-static {p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$7100(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    goto :goto_31

    .line 2529
    :cond_19
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$37;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Download failed.\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->setPopupBody(Ljava/lang/String;)V
    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$4800(Lde/telekom/epub/ui/activities/NativeReaderActivity;Ljava/lang/String;)V

    .line 2530
    :goto_31
    return-void
.end method

.method public onProgress(I)V
    .registers 5

    .line 2518
    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$37;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$37;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupSession:I
    invoke-static {v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$4600(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v1

    if-eq v0, v1, :cond_b

    return-void

    .line 2519
    :cond_b
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$37;->val$lastPct:[I

    const/4 v1, 0x0

    aget v2, v0, v1

    if-ne p1, v2, :cond_13

    return-void

    .line 2520
    :cond_13
    aput p1, v0, v1

    .line 2521
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Downloading "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$37;->val$item:Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "..."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2522
    if-ltz p1, :cond_51

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "%"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2523
    :cond_51
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$37;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->setPopupBody(Ljava/lang/String;)V
    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$4800(Lde/telekom/epub/ui/activities/NativeReaderActivity;Ljava/lang/String;)V

    .line 2524
    return-void
.end method
