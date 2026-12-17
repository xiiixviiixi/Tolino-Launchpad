.class final Lde/telekom/epub/business/BookFileTracker$executor$1;
.super Lkotlin/jvm/internal/Lambda;
.source "BookFileTracker.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/business/BookFileTracker;-><init>(Lde/telekom/epub/application/EPubApplication;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Lde/telekom/epub/business/CommandQueueExecutor;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "executor",
        "Lde/telekom/epub/business/CommandQueueExecutor;"
    }
    k = 0x3
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/business/BookFileTracker;


# direct methods
.method constructor <init>(Lde/telekom/epub/business/BookFileTracker;)V
    .locals 0

    iput-object p1, p0, Lde/telekom/epub/business/BookFileTracker$executor$1;->this$0:Lde/telekom/epub/business/BookFileTracker;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 137
    check-cast p1, Lde/telekom/epub/business/CommandQueueExecutor;

    invoke-virtual {p0, p1}, Lde/telekom/epub/business/BookFileTracker$executor$1;->invoke(Lde/telekom/epub/business/CommandQueueExecutor;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lde/telekom/epub/business/CommandQueueExecutor;)V
    .locals 1

    const-string v0, "executor"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 138
    invoke-virtual {p1}, Lde/telekom/epub/business/CommandQueueExecutor;->empty()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 139
    iget-object p1, p0, Lde/telekom/epub/business/BookFileTracker$executor$1;->this$0:Lde/telekom/epub/business/BookFileTracker;

    invoke-static {p1}, Lde/telekom/epub/business/BookFileTracker;->access$getApplication$p(Lde/telekom/epub/business/BookFileTracker;)Lde/telekom/epub/application/EPubApplication;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/EPubApplication;->bus()Lde/telekom/epub/utils/RxBus;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/utils/RxBus$BookImportFinished;

    invoke-direct {v0}, Lde/telekom/epub/utils/RxBus$BookImportFinished;-><init>()V

    invoke-virtual {p1, v0}, Lde/telekom/epub/utils/RxBus;->send(Ljava/lang/Object;)V

    goto :goto_0

    .line 141
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/business/BookFileTracker$executor$1;->this$0:Lde/telekom/epub/business/BookFileTracker;

    invoke-static {p1}, Lde/telekom/epub/business/BookFileTracker;->access$getApplication$p(Lde/telekom/epub/business/BookFileTracker;)Lde/telekom/epub/application/EPubApplication;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/EPubApplication;->bus()Lde/telekom/epub/utils/RxBus;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/utils/RxBus$BookImportProgressUpdate;

    invoke-direct {v0}, Lde/telekom/epub/utils/RxBus$BookImportProgressUpdate;-><init>()V

    invoke-virtual {p1, v0}, Lde/telekom/epub/utils/RxBus;->send(Ljava/lang/Object;)V

    :goto_0
    return-void
.end method
