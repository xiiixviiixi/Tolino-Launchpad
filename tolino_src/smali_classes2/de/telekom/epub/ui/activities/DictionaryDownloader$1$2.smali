.class Lde/telekom/epub/ui/activities/DictionaryDownloader$1$2;
.super Ljava/lang/Object;
.source "DictionaryDownloader.java"

# interfaces
.implements Ljava/lang/Runnable;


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

.field final synthetic val$fmsg:Ljava/lang/String;

.field final synthetic val$fok:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/DictionaryDownloader$1;ZLjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 120
    iput-object p1, p0, Lde/telekom/epub/ui/activities/DictionaryDownloader$1$2;->this$0:Lde/telekom/epub/ui/activities/DictionaryDownloader$1;

    iput-boolean p2, p0, Lde/telekom/epub/ui/activities/DictionaryDownloader$1$2;->val$fok:Z

    iput-object p3, p0, Lde/telekom/epub/ui/activities/DictionaryDownloader$1$2;->val$fmsg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 121
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DictionaryDownloader$1$2;->this$0:Lde/telekom/epub/ui/activities/DictionaryDownloader$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/DictionaryDownloader$1;->val$listener:Lde/telekom/epub/ui/activities/DictionaryDownloader$Listener;

    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/DictionaryDownloader$1$2;->val$fok:Z

    iget-object v2, p0, Lde/telekom/epub/ui/activities/DictionaryDownloader$1$2;->val$fmsg:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lde/telekom/epub/ui/activities/DictionaryDownloader$Listener;->onDone(ZLjava/lang/String;)V

    return-void
.end method
