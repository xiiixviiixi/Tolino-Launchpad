.class public Lde/telekom/epub/business/CommandCallBean;
.super Ljava/lang/Object;
.source "CommandCallBean.java"


# instance fields
.field private executor:Lde/telekom/epub/business/executors/CommandExecutor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lde/telekom/epub/business/executors/CommandExecutor<",
            "+",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private throwable:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lde/telekom/epub/business/executors/CommandExecutor;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/executors/CommandExecutor<",
            "+",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 15
    iput-object v0, p0, Lde/telekom/epub/business/CommandCallBean;->throwable:Ljava/lang/Throwable;

    .line 16
    iput-object v0, p0, Lde/telekom/epub/business/CommandCallBean;->executor:Lde/telekom/epub/business/executors/CommandExecutor;

    .line 27
    iput-object p1, p0, Lde/telekom/epub/business/CommandCallBean;->executor:Lde/telekom/epub/business/executors/CommandExecutor;

    return-void
.end method


# virtual methods
.method getCommandExecutor()Lde/telekom/epub/business/executors/CommandExecutor;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lde/telekom/epub/business/executors/CommandExecutor<",
            "+",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 39
    iget-object v0, p0, Lde/telekom/epub/business/CommandCallBean;->executor:Lde/telekom/epub/business/executors/CommandExecutor;

    return-object v0
.end method

.method public getThrowable()Ljava/lang/Throwable;
    .locals 1

    .line 50
    iget-object v0, p0, Lde/telekom/epub/business/CommandCallBean;->throwable:Ljava/lang/Throwable;

    return-object v0
.end method

.method setThrowable(Ljava/lang/Throwable;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lde/telekom/epub/business/CommandCallBean;->throwable:Ljava/lang/Throwable;

    return-void
.end method
