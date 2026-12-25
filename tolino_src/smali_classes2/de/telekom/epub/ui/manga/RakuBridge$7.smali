.class Lde/telekom/epub/ui/manga/RakuBridge$7;
.super Ljava/lang/Object;
.source "RakuBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuBridge;->postUpdateAvailable(Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 732
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuBridge$7;->val$cb:Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 736
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuBridge$7;->val$cb:Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;

    invoke-interface {v0}, Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;->onUpdateAvailable()V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    .line 738
    goto :goto_7

    .line 737
    :catchall_6
    move-exception v0

    .line 739
    :goto_7
    return-void
.end method
