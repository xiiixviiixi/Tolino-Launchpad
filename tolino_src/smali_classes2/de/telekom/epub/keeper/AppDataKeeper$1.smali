.class Lde/telekom/epub/keeper/AppDataKeeper$1;
.super Ljava/lang/Object;
.source "AppDataKeeper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/keeper/AppDataKeeper;->start(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$workerCtx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 86
    iput-object p1, p0, Lde/telekom/epub/keeper/AppDataKeeper$1;->val$workerCtx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 89
    iget-object v0, p0, Lde/telekom/epub/keeper/AppDataKeeper$1;->val$workerCtx:Landroid/content/Context;

    # invokes: Lde/telekom/epub/keeper/AppDataKeeper;->workerLoop(Landroid/content/Context;)V
    invoke-static {v0}, Lde/telekom/epub/keeper/AppDataKeeper;->access$100(Landroid/content/Context;)V

    .line 90
    return-void
.end method
