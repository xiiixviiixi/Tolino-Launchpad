.class Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$1;
.super Ljava/lang/Object;
.source "ContextMenuHandlerDictionary.java"

# interfaces
.implements Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->continueDictionarySearchInvokedFromBook(Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)V
    .locals 0

    .line 725
    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$1;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNextView()V
    .locals 1

    .line 728
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$1;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$1400(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)V

    return-void
.end method

.method public onPreviousView()V
    .locals 1

    .line 733
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$1;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$1500(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)V

    return-void
.end method
