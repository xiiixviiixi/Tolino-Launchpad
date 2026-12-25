.class Lde/telekom/epub/ui/zlib/ZlibActivity$1;
.super Ljava/lang/Object;
.source "ZlibActivity.java"

# interfaces
.implements Ljava/util/concurrent/ThreadFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/zlib/ZlibActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/zlib/ZlibActivity;)V
    .registers 2

    .line 45
    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$1;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 4

    .line 48
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "ZlibWorker"

    invoke-direct {v0, p1, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 49
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 50
    return-object v0
.end method
