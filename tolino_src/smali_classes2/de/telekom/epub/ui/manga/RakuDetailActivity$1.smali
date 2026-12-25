.class Lde/telekom/epub/ui/manga/RakuDetailActivity$1;
.super Ljava/lang/Object;
.source "RakuDetailActivity.java"

# interfaces
.implements Ljava/util/concurrent/ThreadFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/manga/RakuDetailActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V
    .registers 2

    .line 92
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$1;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 4

    .line 95
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "RakuDetailIO"

    invoke-direct {v0, p1, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 96
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 97
    return-object v0
.end method
