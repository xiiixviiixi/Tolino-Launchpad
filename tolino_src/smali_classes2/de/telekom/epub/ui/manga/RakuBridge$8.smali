.class Lde/telekom/epub/ui/manga/RakuBridge$8;
.super Ljava/lang/Object;
.source "RakuBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuBridge;->postUpToDate(Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;)V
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

    .line 744
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuBridge$8;->val$cb:Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 748
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuBridge$8;->val$cb:Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;

    invoke-interface {v0}, Lde/telekom/epub/ui/manga/RakuBridge$UpdateCallback;->onUpToDate()V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    .line 750
    goto :goto_7

    .line 749
    :catchall_6
    move-exception v0

    .line 751
    :goto_7
    return-void
.end method
