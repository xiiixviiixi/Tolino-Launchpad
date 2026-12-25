.class Lde/telekom/epub/ui/manga/RakuBridge$5;
.super Ljava/lang/Object;
.source "RakuBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuBridge;->postReady(Lde/telekom/epub/ui/manga/RakuBridge$Callback;Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$apk:Ljava/io/File;

.field final synthetic val$cb:Lde/telekom/epub/ui/manga/RakuBridge$Callback;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuBridge$Callback;Ljava/io/File;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 708
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuBridge$5;->val$cb:Lde/telekom/epub/ui/manga/RakuBridge$Callback;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/RakuBridge$5;->val$apk:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 712
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuBridge$5;->val$cb:Lde/telekom/epub/ui/manga/RakuBridge$Callback;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuBridge$5;->val$apk:Ljava/io/File;

    invoke-interface {v0, v1}, Lde/telekom/epub/ui/manga/RakuBridge$Callback;->onApkReady(Ljava/io/File;)V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_8

    .line 714
    goto :goto_9

    .line 713
    :catchall_8
    move-exception v0

    .line 715
    :goto_9
    return-void
.end method
