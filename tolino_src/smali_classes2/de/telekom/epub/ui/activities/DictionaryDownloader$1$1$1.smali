.class Lde/telekom/epub/ui/activities/DictionaryDownloader$1$1$1;
.super Ljava/lang/Object;
.source "DictionaryDownloader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/DictionaryDownloader$1$1;->onProgress(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/DictionaryDownloader$1$1;

.field final synthetic val$p:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/DictionaryDownloader$1$1;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 96
    iput-object p1, p0, Lde/telekom/epub/ui/activities/DictionaryDownloader$1$1$1;->this$1:Lde/telekom/epub/ui/activities/DictionaryDownloader$1$1;

    iput p2, p0, Lde/telekom/epub/ui/activities/DictionaryDownloader$1$1$1;->val$p:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 97
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DictionaryDownloader$1$1$1;->this$1:Lde/telekom/epub/ui/activities/DictionaryDownloader$1$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/DictionaryDownloader$1$1;->this$0:Lde/telekom/epub/ui/activities/DictionaryDownloader$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/DictionaryDownloader$1;->val$listener:Lde/telekom/epub/ui/activities/DictionaryDownloader$Listener;

    iget v1, p0, Lde/telekom/epub/ui/activities/DictionaryDownloader$1$1$1;->val$p:I

    invoke-interface {v0, v1}, Lde/telekom/epub/ui/activities/DictionaryDownloader$Listener;->onProgress(I)V

    return-void
.end method
