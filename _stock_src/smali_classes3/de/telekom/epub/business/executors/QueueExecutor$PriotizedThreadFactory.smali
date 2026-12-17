.class Lde/telekom/epub/business/executors/QueueExecutor$PriotizedThreadFactory;
.super Ljava/lang/Object;
.source "QueueExecutor.java"

# interfaces
.implements Ljava/util/concurrent/ThreadFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/executors/QueueExecutor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PriotizedThreadFactory"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/business/executors/QueueExecutor;


# direct methods
.method private constructor <init>(Lde/telekom/epub/business/executors/QueueExecutor;)V
    .locals 0

    .line 98
    iput-object p1, p0, Lde/telekom/epub/business/executors/QueueExecutor$PriotizedThreadFactory;->this$0:Lde/telekom/epub/business/executors/QueueExecutor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/business/executors/QueueExecutor;Lde/telekom/epub/business/executors/QueueExecutor$1;)V
    .locals 0

    .line 98
    invoke-direct {p0, p1}, Lde/telekom/epub/business/executors/QueueExecutor$PriotizedThreadFactory;-><init>(Lde/telekom/epub/business/executors/QueueExecutor;)V

    return-void
.end method


# virtual methods
.method public newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 1

    .line 102
    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    const-string p1, "ThumbnailExecutorThread"

    .line 103
    invoke-virtual {v0, p1}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    return-object v0
.end method
