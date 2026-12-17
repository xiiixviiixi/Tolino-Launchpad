.class final Lde/telekom/epub/business/FontImporter$runner$1;
.super Lkotlin/jvm/internal/Lambda;
.source "BookFileTracker.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/business/FontImporter;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0006\n\u0000\n\u0002\u0010\u0002\u0010\u0000\u001a\u00020\u0001H\n"
    }
    d2 = {
        "<anonymous>",
        ""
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
.field final synthetic this$0:Lde/telekom/epub/business/FontImporter;


# direct methods
.method constructor <init>(Lde/telekom/epub/business/FontImporter;)V
    .locals 0

    iput-object p1, p0, Lde/telekom/epub/business/FontImporter$runner$1;->this$0:Lde/telekom/epub/business/FontImporter;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 100
    invoke-virtual {p0}, Lde/telekom/epub/business/FontImporter$runner$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 2

    .line 102
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/business/FontImporter$runner$1;->this$0:Lde/telekom/epub/business/FontImporter;

    invoke-static {v0}, Lde/telekom/epub/business/FontImporter;->access$getEvents$p(Lde/telekom/epub/business/FontImporter;)Ljava/util/concurrent/ArrayBlockingQueue;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->take()Ljava/lang/Object;

    const/4 v0, 0x0

    .line 103
    new-instance v1, Lde/telekom/epub/business/beans/BeanResultDataImport;

    invoke-direct {v1}, Lde/telekom/epub/business/beans/BeanResultDataImport;-><init>()V

    invoke-static {v0, v1}, Lde/telekom/epub/ui/types/FontType;->importFonts(ZLde/telekom/epub/business/beans/BeanResultDataImport;)V

    goto :goto_0
.end method
