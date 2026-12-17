.class public final synthetic Lde/telekom/epub/ui/handler/-$$Lambda$ContextMenuHandlerForSkotiLibrary$Wa9GeeLCHoyr8WoVZuMCF3yhf54;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;

.field public final synthetic f$1:Lde/telekom/epub/business/TransferHandle;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;Lde/telekom/epub/business/TransferHandle;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/handler/-$$Lambda$ContextMenuHandlerForSkotiLibrary$Wa9GeeLCHoyr8WoVZuMCF3yhf54;->f$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;

    iput-object p2, p0, Lde/telekom/epub/ui/handler/-$$Lambda$ContextMenuHandlerForSkotiLibrary$Wa9GeeLCHoyr8WoVZuMCF3yhf54;->f$1:Lde/telekom/epub/business/TransferHandle;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/ui/handler/-$$Lambda$ContextMenuHandlerForSkotiLibrary$Wa9GeeLCHoyr8WoVZuMCF3yhf54;->f$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;

    iget-object v1, p0, Lde/telekom/epub/ui/handler/-$$Lambda$ContextMenuHandlerForSkotiLibrary$Wa9GeeLCHoyr8WoVZuMCF3yhf54;->f$1:Lde/telekom/epub/business/TransferHandle;

    check-cast p1, Ljava/lang/Throwable;

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->lambda$downloadProcess$2$ContextMenuHandlerForSkotiLibrary(Lde/telekom/epub/business/TransferHandle;Ljava/lang/Throwable;)V

    return-void
.end method
