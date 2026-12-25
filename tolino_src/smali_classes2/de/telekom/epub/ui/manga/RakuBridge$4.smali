.class Lde/telekom/epub/ui/manga/RakuBridge$4;
.super Ljava/lang/Object;
.source "RakuBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuBridge;->postStatus(Lde/telekom/epub/ui/manga/RakuBridge$Callback;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Lde/telekom/epub/ui/manga/RakuBridge$Callback;

.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuBridge$Callback;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 696
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuBridge$4;->val$cb:Lde/telekom/epub/ui/manga/RakuBridge$Callback;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/RakuBridge$4;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 700
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuBridge$4;->val$cb:Lde/telekom/epub/ui/manga/RakuBridge$Callback;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuBridge$4;->val$msg:Ljava/lang/String;

    invoke-interface {v0, v1}, Lde/telekom/epub/ui/manga/RakuBridge$Callback;->onStatus(Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_8

    .line 702
    goto :goto_9

    .line 701
    :catchall_8
    move-exception v0

    .line 703
    :goto_9
    return-void
.end method
