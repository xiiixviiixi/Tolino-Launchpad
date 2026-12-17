.class public final synthetic Lde/telekom/epub/ui/handler/-$$Lambda$ContextMenuHandlerForSkotiLibrary$1ejHCC3hScnHZAnVs2Z42f-MFS0;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/ui/handler/-$$Lambda$ContextMenuHandlerForSkotiLibrary$1ejHCC3hScnHZAnVs2Z42f-MFS0;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/ui/handler/-$$Lambda$ContextMenuHandlerForSkotiLibrary$1ejHCC3hScnHZAnVs2Z42f-MFS0;

    invoke-direct {v0}, Lde/telekom/epub/ui/handler/-$$Lambda$ContextMenuHandlerForSkotiLibrary$1ejHCC3hScnHZAnVs2Z42f-MFS0;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/handler/-$$Lambda$ContextMenuHandlerForSkotiLibrary$1ejHCC3hScnHZAnVs2Z42f-MFS0;->INSTANCE:Lde/telekom/epub/ui/handler/-$$Lambda$ContextMenuHandlerForSkotiLibrary$1ejHCC3hScnHZAnVs2Z42f-MFS0;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Lde/telekom/epub/business/DeliverableTransferProgress;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->lambda$downloadProcess$1(Lde/telekom/epub/business/DeliverableTransferProgress;)V

    return-void
.end method
