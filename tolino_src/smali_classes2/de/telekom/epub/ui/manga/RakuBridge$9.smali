.class Lde/telekom/epub/ui/manga/RakuBridge$9;
.super Ljava/lang/Object;
.source "RakuBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuBridge;->postUpdateError(Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;

.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 756
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuBridge$9;->val$cb:Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/RakuBridge$9;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 760
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuBridge$9;->val$cb:Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuBridge$9;->val$msg:Ljava/lang/String;

    invoke-interface {v0, v1}, Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;->onError(Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_8

    .line 762
    goto :goto_9

    .line 761
    :catchall_8
    move-exception v0

    .line 763
    :goto_9
    return-void
.end method
