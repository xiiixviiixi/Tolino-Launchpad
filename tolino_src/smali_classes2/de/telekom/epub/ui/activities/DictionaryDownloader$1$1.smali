.class Lde/telekom/epub/ui/activities/DictionaryDownloader$1$1;
.super Ljava/lang/Object;
.source "DictionaryDownloader.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/DictionaryDownloader$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/DictionaryDownloader$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/DictionaryDownloader$1;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/DictionaryDownloader$1;)V
    .registers 2

    .line 93
    iput-object p1, p0, Lde/telekom/epub/ui/activities/DictionaryDownloader$1$1;->this$0:Lde/telekom/epub/ui/activities/DictionaryDownloader$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDone(ZLjava/lang/String;)V
    .registers 3

    .line 100
    return-void
.end method

.method public onProgress(I)V
    .registers 4

    .line 95
    nop

    .line 96
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DictionaryDownloader$1$1;->this$0:Lde/telekom/epub/ui/activities/DictionaryDownloader$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/DictionaryDownloader$1;->val$h:Landroid/os/Handler;

    new-instance v1, Lde/telekom/epub/ui/activities/DictionaryDownloader$1$1$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/DictionaryDownloader$1$1$1;-><init>(Lde/telekom/epub/ui/activities/DictionaryDownloader$1$1;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 99
    return-void
.end method
